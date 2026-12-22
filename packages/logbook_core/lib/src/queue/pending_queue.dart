import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:logbook_core/src/db/database.dart';
import 'package:logbook_core/src/ledger/entry.dart';
import 'package:logbook_core/src/ledger/ledger_writer.dart';
import 'package:logbook_core/src/queue/time_flags.dart';

const undoWindowMs = 10000;
const positionWaitMs = 20000;
const noPosition = 'no_position';

enum PositionSlot {
  set('set_lat_e6', 'set_lon_e6', 'set_position_source'),
  haulEnd('haul_end_lat_e6', 'haul_end_lon_e6', 'haul_end_position_source'),
  point('lat_e6', 'lon_e6', null);

  const PositionSlot(this.latColumn, this.lonColumn, this.sourceColumn);

  final String latColumn;
  final String lonColumn;
  final String? sourceColumn;
}

class Fix {
  const Fix({
    required this.latE6,
    required this.lonE6,
    this.accuracyMm,
    this.gpsTimeMs,
  });

  final int latE6;
  final int lonE6;
  final int? accuracyMm;
  final int? gpsTimeMs;
}

/// Hàng đợi ghi đĩa trước, nối vào chuỗi sau, để còn hoàn tác được.
class PendingQueue {
  PendingQueue(this._db, this._writer, this._nowMs);

  final LogbookDatabase _db;
  final LedgerWriter _writer;
  final int Function() _nowMs;

  Future<int> enqueue(Change change, Meta meta, {PositionSlot? slot}) =>
      enqueueBatch([change], meta, slot: slot);

  /// Các thay đổi nối và hoàn tác cùng nhau. [slot] thuộc về thay đổi đầu tiên;
  /// trả id của dòng đó.
  Future<int> enqueueBatch(
    List<Change> changes,
    Meta meta, {
    PositionSlot? slot,
  }) => _db.transaction(() async {
    // Kiểm ở đây: dòng sai mà tới lúc nối mới ném thì người dùng tưởng đã lưu.
    for (final change in changes) {
      await _writer.validate(change);
    }
    final createdAt = _nowMs();
    int? first;
    for (final change in changes) {
      final id = await _db
          .into(_db.pendingWrite)
          .insert(
            PendingWriteCompanion.insert(
              batchId: first ?? 0,
              tripId: change.tripId,
              changeJson: jsonEncode(change.toJson()),
              metaJson: jsonEncode(meta.toJson()),
              positionSlot: Value(first == null ? slot?.name : null),
              createdAtMs: createdAt,
            ),
          );
      if (first == null) {
        first = id;
        await _update(id, PendingWriteCompanion(batchId: Value(id)));
      }
    }
    return first ?? 0;
  });

  /// [fix] null nghĩa là GPS đã bỏ cuộc. Trả false khi dòng đã nối hoặc đã hủy.
  Future<bool> setPosition(int pendingId, Fix? fix) =>
      _db.transaction(() async {
        final row =
            await (_db.select(_db.pendingWrite)
                  ..where((w) => w.id.equals(pendingId) & w.error.isNull()))
                .getSingleOrNull();
        final slot = row?.positionSlot;
        if (row == null || slot == null) return false;

        final column = PositionSlot.values.byName(slot);
        final change = (jsonDecode(row.changeJson) as Map)
            .cast<String, Object?>();
        final meta = (jsonDecode(row.metaJson) as Map).cast<String, Object?>();
        if (fix == null) {
          meta['flags'] = [...meta['flags']! as List, noPosition];
        } else {
          change['patch'] = {
            ...change['patch']! as Map,
            column.latColumn: fix.latE6,
            column.lonColumn: fix.lonE6,
            ?column.sourceColumn: 'gps',
          };
          meta['recorded_at_gps_ms'] = fix.gpsTimeMs;
          meta['location_accuracy_mm'] = fix.accuracyMm;
        }
        await _update(
          pendingId,
          PendingWriteCompanion(
            changeJson: Value(jsonEncode(change)),
            metaJson: Value(jsonEncode(meta)),
            positionSlot: const Value(null),
          ),
        );
        return true;
      });

  Future<bool> undoLast() => _db.transaction(() async {
    final last =
        await (_db.select(_db.pendingWrite)
              ..where((w) => w.error.isNull())
              ..orderBy([(w) => OrderingTerm.desc(w.batchId)])
              ..limit(1))
            .getSingleOrNull();
    if (last == null) return false;
    await (_db.delete(
      _db.pendingWrite,
    )..where((w) => w.batchId.equals(last.batchId) & w.error.isNull())).go();
    return true;
  });

  /// Nối các nhóm đã tới hạn, dừng ở nhóm đầu tiên chưa tới hạn.
  Future<int> drain() => _commit(force: false);

  /// Nối hết ngay; gọi khi mở app và trước khi xuất, cập bến, nộp.
  Future<int> flushAll() => _commit(force: true);

  Future<List<Change>> pendingChanges() async => [
    for (final row
        in await (_db.select(_db.pendingWrite)
              ..where((w) => w.error.isNull())
              ..orderBy([(w) => OrderingTerm.asc(w.id)]))
            .get())
      if (_decode(row) case final decoded?) decoded.$1,
  ];

  Future<int> failedCount() async => (await (_db.select(
    _db.pendingWrite,
  )..where((w) => w.error.isNotNull())).get()).length;

  Future<int> _commit({required bool force}) async {
    if (await _oldest() == null) return 0;
    // Lấy khóa ngoài transaction để kho khóa chậm không chặn lệnh Lưu.
    final key = await _writer.loadKey();
    var total = 0;
    while (true) {
      final committed = await _db.transaction(
        () => _commitOldest(key, force: force),
      );
      if (committed == null) return total;
      total += committed;
    }
  }

  Future<PendingWriteData?> _oldest() =>
      (_db.select(_db.pendingWrite)
            ..where((w) => w.error.isNull())
            ..orderBy([(w) => OrderingTerm.asc(w.id)])
            ..limit(1))
          .getSingleOrNull();

  /// Null khi không còn gì để nối lúc này.
  Future<int?> _commitOldest(List<int>? key, {required bool force}) async {
    final oldest = await _oldest();
    if (oldest == null) return null;
    final batch =
        await (_db.select(_db.pendingWrite)
              ..where(
                (w) => w.batchId.equals(oldest.batchId) & w.error.isNull(),
              )
              ..orderBy([(w) => OrderingTerm.asc(w.id)]))
            .get();
    if (!force && !batch.every(_ready)) return null;

    try {
      // Transaction lồng: nhóm hỏng giữa chừng thì không nối nửa nhóm.
      await _db.transaction(() async {
        for (final row in batch) {
          final (change, meta) =
              _decode(row) ?? (throw const FormatException('dòng chờ hỏng'));
          await _writer.appendWithKey(
            change,
            await _flagged(change, meta, awaiting: row.positionSlot != null),
            key,
          );
          await (_db.delete(
            _db.pendingWrite,
          )..where((w) => w.id.equals(row.id))).go();
        }
      });
      return batch.length;
    } on ArgumentError catch (e) {
      await _park(batch, e);
    } on FormatException catch (e) {
      await _park(batch, e);
    }
    return 0;
  }

  /// Giữ lại dòng không nối được thay vì xóa hoặc để nó chặn cả hàng.
  Future<void> _park(List<PendingWriteData> batch, Object error) async {
    for (final row in batch) {
      await _update(row.id, PendingWriteCompanion(error: Value('$error')));
    }
  }

  Future<void> _update(int id, PendingWriteCompanion values) => (_db.update(
    _db.pendingWrite,
  )..where((w) => w.id.equals(id))).write(values);

  bool _ready(PendingWriteData row) {
    final age = _nowMs() - row.createdAtMs;
    // Đồng hồ bị vặn lùi xa thì chờ tiếp sẽ kẹt tới "tương lai"; lùi vài giây
    // do tự đồng bộ giờ thì vẫn giữ cửa sổ hoàn tác.
    if (age < -undoWindowMs) return true;
    return age >= undoWindowMs &&
        (row.positionSlot == null || age >= positionWaitMs);
  }

  (Change, Meta)? _decode(PendingWriteData row) {
    try {
      return (
        Change.fromJson(
          (jsonDecode(row.changeJson) as Map).cast<String, Object?>(),
        ),
        Meta.fromJson(
          (jsonDecode(row.metaJson) as Map).cast<String, Object?>(),
        ),
      );
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  Future<Meta> _flagged(
    Change change,
    Meta meta, {
    required bool awaiting,
  }) async {
    final flags = {
      ...meta.flags,
      ...clockFlags(meta: meta, previous: await _previousClock(change.tripId)),
      if (awaiting) noPosition,
      if (await _timeOrderBroken(change)) 'time_order',
    };
    return Meta.fromJson({...meta.toJson(), 'flags': flags.toList()});
  }

  Future<ClockMark?> _previousClock(String tripId) async {
    final last =
        await (_db.select(_db.ledger)
              ..where((l) => l.tripId.equals(tripId))
              ..orderBy([(l) => OrderingTerm.desc(l.seq)])
              ..limit(1))
            .getSingleOrNull();
    if (last == null) return null;
    try {
      final meta = (jsonDecode(last.body) as Map)['meta'] as Map;
      final clock = meta['clock'] as Map?;
      return clock == null
          ? null
          : ClockMark.fromJson(clock.cast<String, Object?>());
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  Future<bool> _timeOrderBroken(Change change) async {
    if (change.type != EntityType.fishingOperation ||
        !(change.patch.containsKey('set_time_ms') ||
            change.patch.containsKey('haul_end_time_ms'))) {
      return false;
    }
    final hauls = await (_db.select(
      _db.fishingOperation,
    )..where((h) => h.tripId.equals(change.tripId))).get();
    final mine = hauls.where((h) => h.id == change.entityId).firstOrNull;
    final sequence = change.patch['sequence_no'] as int? ?? mine?.sequenceNo;
    int? previousSet;
    if (change.patch.containsKey('set_time_ms') && sequence != null) {
      final before =
          hauls.where((h) => (h.sequenceNo ?? sequence) < sequence).toList()
            ..sort((a, b) => a.sequenceNo!.compareTo(b.sequenceNo!));
      previousSet = before.lastOrNull?.setTimeMs;
    }
    return outOfOrder(
      setMs: change.patch['set_time_ms'] as int? ?? mine?.setTimeMs,
      haulEndMs:
          change.patch['haul_end_time_ms'] as int? ?? mine?.haulEndTimeMs,
      previousSetMs: previousSet,
    );
  }
}
