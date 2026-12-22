import 'dart:async';
import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:logbook_core/src/db/database.dart';
import 'package:logbook_core/src/ledger/entry.dart';
import 'package:logbook_core/src/ledger/file_store.dart';
import 'package:logbook_core/src/logbook/registration.dart';
import 'package:logbook_core/src/queue/pending_queue.dart';

/// Những gì lõi cần biết về máy đang ghi.
abstract interface class RecordContext {
  int nowMs();
  int get tzOffsetMin;
  ClockMark? clockMark();
  String get deviceId;
  String get authorId;
}

sealed class WriteResult {
  const WriteResult();
}

class Queued extends WriteResult {
  const Queued(this.pendingId, this.entityId);

  /// Dùng cho `PendingQueue.setPosition`; 0 khi không có gì để ghi.
  final int pendingId;
  final String entityId;
}

class Rejected extends WriteResult {
  const Rejected(this.reason);

  final RejectReason reason;
}

enum RejectReason {
  tripSubmitted,
  tripNotAtSea,
  tripNotReturned,
  tripAlreadyAtSea,
  haulAlreadyOpen,
  noOpenHaul,
  unknownRecord,
  hasFailedRecords,
}

class CatchLine {
  const CatchLine({
    required this.speciesCode,
    required this.nameEntered,
    required this.listVersion,
    required this.weightG,
    required this.isEstimate,
    this.discarded = false,
  });

  final String speciesCode;
  final String nameEntered;
  final String listVersion;
  final int weightG;
  final bool isEstimate;
  final bool discarded;

  String get fate => discarded ? 'discarded' : 'retained';
}

typedef LogRecord = Map<String, Object?>;

class LogbookService {
  LogbookService(
    this._db,
    this._queue,
    this._context,
    this._files,
    this._newId,
  );

  final LogbookDatabase _db;
  final PendingQueue _queue;
  final RecordContext _context;
  final FileStore _files;
  final String Function() _newId;
  Future<void> _last = Future.value();

  Future<WriteResult> depart({
    required String vesselId,
    required String masterId,
    required String port,
    required int crewCount,
    String? gearCode,
    int? tripNo,
  }) => _write(() async {
    final vessel = await _profile('vessel', vesselId);
    final master = await _profile('person', masterId);
    if (vessel == null || master == null) {
      return const Rejected(RejectReason.unknownRecord);
    }
    final trips = (await _overlay(
      EntityType.trip,
      await _query('SELECT * FROM trip'),
    )).values.where((t) => t['vessel_id'] == vesselId).toList();
    if (trips.any((t) => t['status'] == 'at_sea')) {
      return const Rejected(RejectReason.tripAlreadyAtSea);
    }

    final now = _context.nowMs();
    final year = localYear(now, _context.tzOffsetMin);
    final number =
        tripNo ??
        nextTripNo([
          for (final trip in trips)
            if (trip['departure_time_ms'] case final int at
                when localYear(at, _context.tzOffsetMin) == year)
              trip['trip_no_in_year'] as int? ?? 0,
        ]);
    final registration = parseRegistration(
      vessel['registration_number'] as String? ?? '',
    );
    final owner = await _profile('person', vessel['owner_id'] as String?);
    final gears = await _query(
      'SELECT * FROM gear_spec WHERE vessel_id = ? ORDER BY id',
      vesselId,
    );

    final tripId = _newId();
    Change snapshot(EntityType type, LogRecord row) => Change(
      type: type,
      entityId: row['id']! as String,
      tripId: tripId,
      patch: {...row}..remove('id'),
    );
    final pendingId = await _queue.enqueueBatch([
      Change(
        type: EntityType.trip,
        entityId: tripId,
        tripId: tripId,
        patch: {
          'vessel_id': vesselId,
          'master_id': masterId,
          'trip_no_in_year': number,
          'logbook_code': registration == null
              ? null
              : logbookCode(
                  province: registration.province,
                  number: registration.number,
                  kind: LogbookKind.kt,
                  tripNo: number,
                  year: year,
                ),
          'main_gear_code': gearCode ?? vessel['main_gear_code'],
          'crew_count': crewCount,
          'departure_port': port,
          'departure_time_ms': now,
          'status': 'at_sea',
        },
      ),
      snapshot(EntityType.vesselSnapshot, vessel),
      if (owner != null && owner['id'] != masterId)
        snapshot(EntityType.personSnapshot, owner),
      snapshot(EntityType.personSnapshot, master),
      for (final gear in gears) snapshot(EntityType.gearSpecSnapshot, gear),
    ], _meta());
    return Queued(pendingId, tripId);
  });

  Future<WriteResult> startHaul(String tripId) => _write(() async {
    final (trip, reason) = await _openTrip(tripId, atSea: true);
    if (reason != null) return Rejected(reason);
    final hauls = (await _ofTrip(EntityType.fishingOperation, tripId)).values;
    if (hauls.any((h) => h['haul_end_time_ms'] == null)) {
      return const Rejected(RejectReason.haulAlreadyOpen);
    }
    final id = _newId();
    final pendingId = await _queue.enqueue(
      _change(EntityType.fishingOperation, id, tripId, {
        'sequence_no': nextTripNo([
          for (final haul in hauls) haul['sequence_no'] as int? ?? 0,
        ]),
        'gear_code': trip!['main_gear_code'],
        'set_time_ms': _context.nowMs(),
      }),
      _meta(),
      slot: PositionSlot.set,
    );
    return Queued(pendingId, id);
  });

  Future<WriteResult> endHaul(String tripId) => _write(() async {
    final (_, reason) = await _openTrip(tripId, atSea: true);
    if (reason != null) return Rejected(reason);
    final open = (await _ofTrip(
      EntityType.fishingOperation,
      tripId,
    )).values.where((h) => h['haul_end_time_ms'] == null).firstOrNull;
    if (open == null) return const Rejected(RejectReason.noOpenHaul);
    final id = open['id']! as String;
    final pendingId = await _queue.enqueue(
      _change(EntityType.fishingOperation, id, tripId, {
        'haul_end_time_ms': _context.nowMs(),
      }),
      _meta(),
      slot: PositionSlot.haulEnd,
    );
    return Queued(pendingId, id);
  });

  Future<WriteResult> saveCatch(String operationId, List<CatchLine> lines) =>
      _write(() async {
        final haul = await effectiveRecord(
          EntityType.fishingOperation,
          operationId,
        );
        if (haul == null) return const Rejected(RejectReason.unknownRecord);
        final tripId = haul['trip_id']! as String;
        final (_, reason) = await _openTrip(tripId);
        if (reason != null) return Rejected(reason);

        final wanted = <(String, String), CatchLine>{};
        for (final line in lines) {
          final key = (line.speciesCode, line.fate);
          if (line.weightG <= 0 || wanted.containsKey(key)) {
            throw ArgumentError.value(line.speciesCode, 'lines');
          }
          wanted[key] = line;
        }
        final existing = {
          for (final item in (await _ofTrip(
            EntityType.catchItem,
            tripId,
          )).values)
            if (item['operation_id'] == operationId)
              (item['species_code'] as String, item['fate'] as String): item,
        };

        final changes = <Change>[];
        for (final MapEntry(:key, value: line) in wanted.entries) {
          final patch = <String, Object?>{
            'operation_id': operationId,
            'species_code': line.speciesCode,
            'species_name_entered': line.nameEntered,
            'species_list_version': line.listVersion,
            'weight_g': line.weightG,
            'is_estimate': line.isEstimate ? 1 : 0,
            'fate': line.fate,
          };
          final old = existing[key];
          if (old != null && patch.keys.every((c) => old[c] == patch[c])) {
            continue;
          }
          final id = old?['id'] as String? ?? _newId();
          changes.add(_change(EntityType.catchItem, id, tripId, patch));
        }
        for (final MapEntry(:key, value: old) in existing.entries) {
          if (wanted.containsKey(key)) continue;
          changes.add(
            Change(
              type: EntityType.catchItem,
              entityId: old['id']! as String,
              tripId: tripId,
              patch: const {},
              delete: true,
            ),
          );
        }
        if (changes.isEmpty) return Queued(0, operationId);
        final pendingId = await _queue.enqueueBatch(changes, _meta());
        return Queued(pendingId, operationId);
      });

  Future<WriteResult> recordProtected(String tripId, LogRecord fields) =>
      _recordEvent(
        EntityType.protectedSpeciesEvent,
        tripId,
        fields,
        timeColumn: 'observed_at_ms',
      );

  Future<WriteResult> recordNote(String tripId, LogRecord fields) =>
      _recordEvent(
        EntityType.note,
        tripId,
        fields,
        timeColumn: 'occurred_at_ms',
      );

  Future<WriteResult> recordTransshipment(
    String tripId,
    LogRecord fields,
    List<({String speciesCode, int weightG})> items,
  ) async {
    if (fields['receiver_signature_sha256'] case final signature?) {
      await _checkFile(signature, 'receiver_signature_sha256');
    }
    return _write(() async {
      final (_, reason) = await _openTrip(tripId);
      if (reason != null) return Rejected(reason);
      final id = _newId();
      final pendingId = await _queue.enqueueBatch(
        [
          _change(EntityType.transshipment, id, tripId, {
            'occurred_at_ms': _context.nowMs(),
            ...fields,
          }),
          for (final item in items)
            _change(EntityType.transshipmentItem, _newId(), tripId, {
              'transshipment_id': id,
              'species_code': item.speciesCode,
              'weight_g': item.weightG,
            }),
        ],
        _meta(),
        slot: fields['lat_e6'] == null ? PositionSlot.point : null,
      );
      return Queued(pendingId, id);
    });
  }

  Future<WriteResult> arrive(
    String tripId, {
    required String port,
    required List<int> signaturePng,
    bool ignoreFailed = false,
  }) => _serial(() async {
    Future<RejectReason?> check() async {
      final (_, reason) = await _openTrip(tripId, atSea: true);
      if (reason != null) return reason;
      final hauls = await _ofTrip(EntityType.fishingOperation, tripId);
      return hauls.values.any((h) => h['haul_end_time_ms'] == null)
          ? RejectReason.haulAlreadyOpen
          : null;
    }

    final refused = await _db.transaction(check);
    if (refused != null) return Rejected(refused);
    // Ngoài transaction: nối chuỗi cần kho khóa và ghi file có thể chậm.
    await _queue.flushAll();
    if (!ignoreFailed && await _queue.failedCount(tripId) > 0) {
      return const Rejected(RejectReason.hasFailedRecords);
    }
    final signature = await _files.put(signaturePng);
    return _db.transaction(() async {
      final changed = await check();
      if (changed != null) return Rejected(changed);
      final pendingId = await _queue.enqueue(
        _change(EntityType.trip, tripId, tripId, {
          'arrival_port': port,
          'arrival_time_ms': _context.nowMs(),
          'status': 'returned',
          'master_signature_sha256': signature,
        }),
        _meta(),
      );
      return Queued(pendingId, tripId);
    });
  });

  Future<WriteResult> submit(String tripId, {bool ignoreFailed = false}) =>
      _serial(() async {
        Future<RejectReason?> check() async {
          final (trip, reason) = await _openTrip(tripId);
          if (reason != null) return reason;
          return trip!['status'] == 'returned'
              ? null
              : RejectReason.tripNotReturned;
        }

        final refused = await _db.transaction(check);
        if (refused != null) return Rejected(refused);
        await _queue.flushAll();
        if (!ignoreFailed && await _queue.failedCount(tripId) > 0) {
          return const Rejected(RejectReason.hasFailedRecords);
        }
        return _db.transaction(() async {
          final changed = await check();
          if (changed != null) return Rejected(changed);
          final pendingId = await _queue.enqueue(
            _change(EntityType.trip, tripId, tripId, {
              'status': 'submitted',
              'submitted_at_ms': _context.nowMs(),
            }),
            _meta(),
          );
          return Queued(pendingId, tripId);
        });
      });

  /// Bản ghi như người dùng đang thấy: bảng hiện tại cộng các dòng còn chờ.
  Future<LogRecord?> effectiveRecord(EntityType type, String id) =>
      _db.transaction(() async {
        final rows = await _query(
          'SELECT * FROM "${type.table}" WHERE id = ?',
          id,
        );
        return (await _overlay(type, rows))[id];
      });

  Future<Map<String, LogRecord>> _ofTrip(EntityType type, String tripId) async {
    final rows = await _query(
      'SELECT * FROM "${type.table}" WHERE trip_id = ?',
      tripId,
    );
    final all = await _overlay(type, rows);
    return all..removeWhere((_, record) => record['trip_id'] != tripId);
  }

  Future<Map<String, LogRecord>> _overlay(
    EntityType type,
    List<LogRecord> rows,
  ) async {
    final records = {for (final row in rows) row['id']! as String: row};
    for (final change in await _queue.pendingChanges()) {
      if (change.type != type) continue;
      if (change.delete) {
        records.remove(change.entityId);
      } else {
        records[change.entityId] = {
          ...?records[change.entityId],
          ...change.patch,
          'id': change.entityId,
          'trip_id': change.tripId,
        };
      }
    }
    return records;
  }

  Future<List<LogRecord>> _query(String sql, [String? argument]) async => [
    for (final row
        in await _db
            .customSelect(
              sql,
              variables: [if (argument != null) Variable<String>(argument)],
            )
            .get())
      {...row.data},
  ];

  Future<LogRecord?> _profile(String table, String? id) async => id == null
      ? null
      : (await _query('SELECT * FROM $table WHERE id = ?', id)).firstOrNull;

  Future<(LogRecord?, RejectReason?)> _openTrip(
    String tripId, {
    bool atSea = false,
  }) async {
    final trip = await effectiveRecord(EntityType.trip, tripId);
    if (trip == null) return (null, RejectReason.unknownRecord);
    if (trip['status'] == 'submitted') {
      return (trip, RejectReason.tripSubmitted);
    }
    if (atSea && trip['status'] != 'at_sea') {
      return (trip, RejectReason.tripNotAtSea);
    }
    return (trip, null);
  }

  Future<WriteResult> _recordEvent(
    EntityType type,
    String tripId,
    LogRecord fields, {
    required String timeColumn,
  }) async {
    await _checkPhotos(fields['photo_sha256s']);
    return _write(() async {
      final (_, reason) = await _openTrip(tripId);
      if (reason != null) return Rejected(reason);
      // Bộ kiểm chuỗi giả định liên kết luôn nằm trong cùng chuyến.
      if (fields['operation_id'] case final Object haul) {
        final hauls = await _ofTrip(EntityType.fishingOperation, tripId);
        if (!hauls.containsKey(haul)) {
          return const Rejected(RejectReason.unknownRecord);
        }
      }
      final id = _newId();
      final pendingId = await _queue.enqueue(
        _change(type, id, tripId, {timeColumn: _context.nowMs(), ...fields}),
        _meta(),
        slot: fields['lat_e6'] == null ? PositionSlot.point : null,
      );
      return Queued(pendingId, id);
    });
  }

  /// Ảnh thiếu file sẽ khiến chuỗi bị báo can thiệp oan về sau.
  Future<void> _checkPhotos(Object? list) async {
    if (list == null) return;
    Object? decoded;
    try {
      decoded = list is String ? jsonDecode(list) : null;
    } on FormatException {
      decoded = null;
    }
    if (decoded is! List) throw ArgumentError.value(list, 'photo_sha256s');
    for (final sha in decoded) {
      await _checkFile(sha, 'photo_sha256s');
    }
  }

  Future<void> _checkFile(Object? sha, String column) async {
    if (sha is! String || await _files.read(sha) == null) {
      throw ArgumentError.value(sha, column, 'chưa có file');
    }
  }

  Change _change(EntityType type, String id, String tripId, LogRecord patch) =>
      Change(type: type, entityId: id, tripId: tripId, patch: patch);

  Meta _meta() => Meta(
    recordedAtDeviceMs: _context.nowMs(),
    tzOffsetMin: _context.tzOffsetMin,
    deviceId: _context.deviceId,
    authorId: _context.authorId,
    clock: _context.clockMark(),
  );

  /// Đọc, kiểm và đưa vào hàng đợi trong một transaction: nếu việc nối chuỗi
  /// chen vào giữa, dòng đang chờ sẽ không thấy ở cả hai bảng.
  Future<T> _write<T>(Future<T> Function() task) =>
      _serial(() => _db.transaction(task));

  /// Xếp hàng các lệnh ghi: bấm hai lần liền phải thấy kết quả của lần trước.
  Future<T> _serial<T>(Future<T> Function() task) async {
    final previous = _last;
    final done = Completer<void>();
    _last = done.future;
    await previous;
    try {
      return await task();
    } finally {
      done.complete();
    }
  }
}
