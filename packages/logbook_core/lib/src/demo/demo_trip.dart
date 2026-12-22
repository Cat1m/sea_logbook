import 'dart:convert';
import 'dart:math';

import 'package:drift/drift.dart';

import 'package:logbook_core/src/db/database.dart';
import 'package:logbook_core/src/ledger/chain_key_store.dart';
import 'package:logbook_core/src/ledger/entry.dart';
import 'package:logbook_core/src/ledger/file_store.dart';
import 'package:logbook_core/src/ledger/ledger_writer.dart';
import 'package:logbook_core/src/logbook/logbook_service.dart';
import 'package:logbook_core/src/queue/pending_queue.dart';

const _vesselId = 'demo-vessel';
const _hour = Duration.millisecondsPerHour;
const _species = [
  'vn:ca_thu',
  'vn:ca_ngu_bo',
  'vn:ca_ngu_chu',
  'vn:ca_nuc',
  'vn:ca_bac_ma',
  'vn:ca_co',
  'vn:ca_chim',
  'vn:muc_ong',
];

/// Ảnh PNG 1×1 làm chữ ký giả.
final _signature = base64Decode(
  'iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mNkYPhfDwAChwGA'
  '60e6kgAAAABJRU5ErkJggg==',
);

class _DemoContext implements RecordContext {
  _DemoContext(this._startMs) : trueMs = _startMs;

  final int _startMs;

  /// Giờ đúng; máy có thể lệch [skewMs] so với nó.
  int trueMs;
  int skewMs = 0;

  @override
  int nowMs() => trueMs + skewMs;
  @override
  int get tzOffsetMin => 420;
  @override
  ClockMark? clockMark() =>
      ClockMark(wallMs: nowMs(), elapsedMs: trueMs - _startMs, bootId: 'demo');
  @override
  String get deviceId => 'demo-device';
  @override
  String get authorId => 'demo-master';
}

/// Sinh một chuyến biển giả, ghi qua đúng đường người dùng ghi. Cùng [seed] và
/// [startMs] cho cùng một chuỗi hash. Trả tripId.
///
/// [db] phải trống: bộ sinh nối hàng đợi ngay, nên chung database với dữ liệu
/// thật sẽ nối luôn mẻ thật đang chờ GPS, không gỡ lại được.
Future<String> generateDemoTrip(
  LogbookDatabase db, {
  required ChainKeyStore keys,
  required FileStore files,
  int seed = 42,
  int days = 15,
  int skewMinutes = 0,
  required int startMs,
}) async {
  await _requireEmpty(db);
  final random = Random(seed);
  final context = _DemoContext(startMs);
  var ids = 0;
  String newId() => 'demo-$seed-$startMs-${++ids}';
  final queue = PendingQueue(db, LedgerWriter(db, keys, newId), context.nowMs);
  final service = LogbookService(db, queue, context, files, newId);
  await _seedProfile(db);

  var lat = 13700000;
  var lon = 110500000;
  Fix fix() {
    lat = (lat + random.nextInt(200001) - 100000).clamp(12500000, 15000000);
    lon = (lon + random.nextInt(200001) - 100000).clamp(110300000, 111500000);
    return Fix(
      latE6: lat,
      lonE6: lon,
      accuracyMm: 3000 + random.nextInt(12000),
      gpsTimeMs: context.trueMs,
    );
  }

  Future<String> press(Future<WriteResult> Function() action) async {
    switch (await action()) {
      case Queued(:final pendingId, :final entityId):
        await queue.setPosition(pendingId, fix());
        await queue.flushAll();
        return entityId;
      case Rejected(:final reason):
        throw StateError('demo bị từ chối: ${reason.name}');
    }
  }

  final tripId = await press(
    () => service.depart(
      vesselId: _vesselId,
      masterId: 'demo-master',
      port: 'Quy Nhơn',
      crewCount: 4,
    ),
  );

  var haulNo = 0;
  // 16 giờ địa phương hôm xuất bến nếu rời cảng lúc 4 giờ: chủ yếu thả ban đêm.
  final firstDayMs = startMs + 12 * _hour;
  for (var d = 0; d < days; d++) {
    final count = 2 + random.nextInt(3);
    final slot = 16 * _hour ~/ count;
    for (var i = 0; i < count; i++) {
      haulNo++;
      final skewed = skewMinutes != 0 && haulNo % 10 == 4;
      context.skewMs = skewed ? skewMinutes * 60000 : 0;

      context.trueMs = firstDayMs + d * 24 * _hour + i * slot;
      context.trueMs += random.nextInt(_hour ~/ 4);
      final haulId = await press(() => service.startHaul(tripId));
      final longest = min(8 * _hour, slot - _hour ~/ 2);
      context.trueMs += 3 * _hour + random.nextInt(longest - 3 * _hour);
      await press(() => service.endHaul(tripId));
      context.skewMs = 0;

      context.trueMs += _hour ~/ 12;
      final lines = _catch(random);
      await press(() => service.saveCatch(haulId, lines));

      if (haulNo == 3 || haulNo == 11 || haulNo == 19) {
        context.trueMs += _hour ~/ 12;
        await press(() => service.saveCatch(haulId, _reweigh(lines)));
      }
      if (haulNo == 7) {
        await press(
          () => service.recordProtected(tripId, {
            'operation_id': haulId,
            'species_code': 'vn:vich',
            'lat_e6': lat,
            'lon_e6': lon,
            'count_est': 1,
            'weight_per_ind_g': 40000,
            'size_est_mm': 700,
            'encounter_type': 'during_haul',
            'condition': 'alive',
          }),
        );
      }
      if (haulNo == 15) {
        await press(
          () => service.recordTransshipment(
            tripId,
            {'receiver_registration': 'BTh-88888-TS'},
            [
              (speciesCode: _species[0], weightG: 350000),
              (speciesCode: _species[1], weightG: 500000),
            ],
          ),
        );
      }
    }
  }

  context.trueMs = firstDayMs + days * 24 * _hour;
  await press(
    () => service.arrive(tripId, port: 'Quy Nhơn', signaturePng: _signature),
  );
  return tripId;
}

/// Sửa thẳng một mục sản lượng trong sổ cái, bỏ qua repository, để trình diễn
/// cảnh báo. Trả `seq` bị sửa. Chỉ chạy trên chuyến demo.
Future<int> tamperDemo(LogbookDatabase db, String tripId) async {
  final trip = await (db.select(
    db.trip,
  )..where((t) => t.id.equals(tripId))).getSingleOrNull();
  // ID thật là UUID, còn hồ sơ tàu demo thì người dùng có thể đổi và dùng thật.
  if (trip?.vesselId != _vesselId || !tripId.startsWith('demo-')) {
    throw StateError('chỉ sửa ngầm được chuyến demo');
  }
  final entries =
      await (db.select(db.ledger)
            ..where(
              (l) =>
                  l.tripId.equals(tripId) &
                  l.entityType.equals(EntityType.catchItem.wire),
            )
            ..orderBy([(l) => OrderingTerm.asc(l.seq)]))
          .get();
  final target = entries[entries.length ~/ 2];
  final body = target.body.replaceFirstMapped(
    RegExp(r'"weight_g":(\d+)'),
    (m) => '"weight_g":${int.parse(m[1]!) + 100000}',
  );

  await db.transaction(() async {
    final trigger = await db
        .customSelect(
          "SELECT sql FROM sqlite_master WHERE name = 'ledger_no_update'",
        )
        .getSingle();
    await db.customStatement('DROP TRIGGER ledger_no_update');
    await (db.update(db.ledger)..where((l) => l.entryId.equals(target.entryId)))
        .write(LedgerCompanion(body: Value(body)));
    await db.customStatement(trigger.read<String>('sql'));
  });
  return target.seq;
}

Future<void> _requireEmpty(LogbookDatabase db) async {
  for (final table in const [
    'ledger',
    'pending_write',
    'trip',
    'vessel',
    'person',
  ]) {
    final row = await db
        .customSelect('SELECT EXISTS (SELECT 1 FROM $table) AS used')
        .getSingle();
    if (row.read<int>('used') == 1) {
      throw StateError('demo cần database riêng, bảng $table đã có dữ liệu');
    }
  }
}

Future<void> _seedProfile(LogbookDatabase db) => db.transaction(() async {
  for (final (id, role, name) in [
    ('demo-owner', 'owner', 'DEMO Chủ tàu'),
    ('demo-master', 'master', 'DEMO Thuyền trưởng'),
  ]) {
    await db
        .into(db.person)
        .insertOnConflictUpdate(
          PersonCompanion.insert(
            id: id,
            role: Value(role),
            fullName: Value(name),
          ),
        );
  }
  await db
      .into(db.vessel)
      .insertOnConflictUpdate(
        VesselCompanion.insert(
          id: _vesselId,
          registrationNumber: const Value('QNg-99999-TS'),
          vesselName: const Value('DEMO-Biển Xanh'),
          flagCountry: const Value('VN'),
          lengthOverallMm: const Value(16000),
          enginePowerW: const Value(250000),
          ownerId: const Value('demo-owner'),
          licenseNumber: const Value('DEMO-GP-001'),
          licenseExpiry: const Value('2027-12-31'),
          mainGearCode: const Value('vn:luoi_re'),
          homePort: const Value('Quy Nhơn'),
          hasGps: const Value(1),
        ),
      );
  await db
      .into(db.gearSpec)
      .insertOnConflictUpdate(
        GearSpecCompanion.insert(
          id: 'demo-gear',
          vesselId: const Value(_vesselId),
          gearCode: const Value('vn:luoi_re'),
          netLengthMm: const Value(3000000),
          netHeightMm: const Value(12000),
          meshSizeUm: const Value(100000),
        ),
      );
});

/// 50–600 kg một mẻ, lệch về phía mẻ nhỏ, chia cho 3–6 loài.
List<CatchLine> _catch(Random random) {
  final r = random.nextDouble();
  final total = 50000 + (550000 * r * r).floor();
  final species = [..._species]..shuffle(random);
  final chosen = species.take(3 + random.nextInt(4)).toList();
  final shares = [for (final _ in chosen) 1 + random.nextInt(9)];
  final sum = shares.fold(0, (a, b) => a + b);
  var left = total;
  return [
    for (var i = 0; i < chosen.length; i++)
      _line(chosen[i], () {
        final grams = i == chosen.length - 1 ? left : total * shares[i] ~/ sum;
        left -= grams;
        return grams;
      }()),
  ];
}

/// Cân lại: chuyển 2 kg giữa hai loài, tổng mẻ không đổi.
List<CatchLine> _reweigh(List<CatchLine> lines) => [
  _line(lines[0].speciesCode, lines[0].weightG - 2000),
  _line(lines[1].speciesCode, lines[1].weightG + 2000),
  ...lines.skip(2),
];

CatchLine _line(String species, int grams) => CatchLine(
  speciesCode: species,
  nameEntered: species,
  listVersion: 'demo',
  weightG: grams,
  isEstimate: true,
);
