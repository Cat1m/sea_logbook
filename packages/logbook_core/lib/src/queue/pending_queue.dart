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

  /// Chỉ hủy khi [pendingId] vẫn là nhóm mới nhất: bấm đúp hay nút cũ còn trên
  /// màn hình không được xóa bản ghi khác.
  Future<bool> undo(int pendingId) => _db.transaction(() async {
    final last =
        await (_db.select(_db.pendingWrite)
              ..where((w) => w.error.isNull())
              ..orderBy([(w) => OrderingTerm.desc(w.batchId)])
              ..limit(1))
            .getSingleOrNull();
    if (last == null || last.batchId != pendingId) return false;
    await (_db.delete(
      _db.pendingWrite,
    )..where((w) => w.batchId.equals(last.batchId) & w.error.isNull())).go();
    return true;
  });

  /// Nối các nhóm đã tới hạn, dừng ở nhóm đầu tiên chưa tới hạn.
  Future<int> drain() => _commit(forceUpTo: 0);

  /// Nối ngay mọi dòng đã có lúc gọi; gọi khi mở app và trước khi xuất, cập
  /// bến, nộp. Dòng bấm sau đó vẫn giữ cửa sổ hoàn tác và chờ GPS.
  Future<int> flushAll() async {
    final newest =
        await (_db.select(_db.pendingWrite)
              ..where((w) => w.error.isNull())
              ..orderBy([(w) => OrderingTerm.desc(w.id)])
              ..limit(1))
            .getSingleOrNull();
    return newest == null ? 0 : _commit(forceUpTo: newest.id);
  }

  Future<List<Change>> pendingChanges() async => [
    for (final row
        in await (_db.select(_db.pendingWrite)
              ..where((w) => w.error.isNull())
              ..orderBy([(w) => OrderingTerm.asc(w.id)]))
            .get())
      if (_decode(row) case final decoded?) decoded.$1,
  ];

  Future<int> failedCount([String? tripId]) async =>
      (await (_db.select(
            _db.pendingWrite,
          )..where((w) => w.error.isNotNull())).get())
          .where((w) => tripId == null || w.tripId == tripId)
          .length;

  Future<int> _commit({required int forceUpTo}) async {
    if (await _oldest() == null) return 0;
    // Lấy khóa ngoài transaction để kho khóa chậm không chặn lệnh Lưu.
    final key = await _writer.loadKey();
    var total = 0;
    while (true) {
      final committed = await _db.transaction(
        () => _commitOldest(key, forceUpTo: forceUpTo),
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
  Future<int?> _commitOldest(List<int>? key, {required int forceUpTo}) async {
    final oldest = await _oldest();
    if (oldest == null) return null;
    final batch =
        await (_db.select(_db.pendingWrite)
              ..where(
                (w) => w.batchId.equals(oldest.batchId) & w.error.isNull(),
              )
              ..orderBy([(w) => OrderingTerm.asc(w.id)]))
            .get();
    if (oldest.batchId > forceUpTo && !batch.every(_ready)) return null;
    if (await _continuesParked(batch)) {
      await _park(batch, 'phần đầu của bản ghi đã bị giữ lại');
      return 0;
    }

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

  /// Bản ghi chưa từng vào chuỗi mà dòng tạo nó đã bị giữ: nối phần sau sẽ ra
  /// một mảnh, vd mẻ chỉ có lần Thu.
  Future<bool> _continuesParked(List<PendingWriteData> batch) async {
    final parked = {
      for (final row in await (_db.select(
        _db.pendingWrite,
      )..where((w) => w.error.isNotNull())).get())
        if (_changeOf(row) case final change?) (change.tripId, change.entityId),
    };
    if (parked.isEmpty) return false;
    for (final row in batch) {
      final change = _changeOf(row);
      if (change == null) continue;
      for (final id in [change.entityId, change.patch['operation_id']]) {
        if (id is! String || !parked.contains((change.tripId, id))) continue;
        final saved = await _db
            .customSelect(
              'SELECT 1 FROM ledger WHERE trip_id = ? AND entity_id = ? LIMIT 1',
              variables: [Variable(change.tripId), Variable(id)],
            )
            .get();
        if (saved.isEmpty) return true;
      }
    }
    return false;
  }

  Change? _changeOf(PendingWriteData row) {
    try {
      return Change.fromJson(
        (jsonDecode(row.changeJson) as Map).cast<String, Object?>(),
      );
    } on FormatException {
      return null;
    } on TypeError {
      return null;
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
    // Đọc thô cả ở đây và dưới kia: tính cờ không bao giờ được chặn việc lưu.
    final last = await _db
        .customSelect(
          'SELECT body FROM ledger WHERE trip_id = ? ORDER BY seq DESC LIMIT 1',
          variables: [Variable(tripId)],
        )
        .getSingleOrNull();
    final body = last?.data['body'];
    if (body is! String) return null;
    try {
      final meta = (jsonDecode(body) as Map)['meta'] as Map;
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
    int? number(Object? value) => value is int ? value : null;
    final hauls = [
      for (final row
          in await _db
              .customSelect(
                'SELECT * FROM fishing_operation WHERE trip_id = ?',
                variables: [Variable(change.tripId)],
              )
              .get())
        row.data,
    ];
    final mine = hauls.where((h) => h['id'] == change.entityId).firstOrNull;
    final sequence =
        number(change.patch['sequence_no']) ?? number(mine?['sequence_no']);
    int? previousSet;
    if (change.patch.containsKey('set_time_ms') && sequence != null) {
      int? closest;
      for (final haul in hauls) {
        final other = number(haul['sequence_no']);
        if (other == null || other >= sequence) continue;
        if (closest != null && other <= closest) continue;
        closest = other;
        previousSet = number(haul['set_time_ms']);
      }
    }
    return outOfOrder(
      setMs:
          number(change.patch['set_time_ms']) ?? number(mine?['set_time_ms']),
      haulEndMs:
          number(change.patch['haul_end_time_ms']) ??
          number(mine?['haul_end_time_ms']),
      previousSetMs: previousSet,
    );
  }
}
