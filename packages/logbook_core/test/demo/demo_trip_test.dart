import 'dart:convert';
import 'dart:io';

import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

import '../helpers/fakes.dart';

final start = DateTime.utc(2026, 3, 1, 21).millisecondsSinceEpoch;
const day = Duration.millisecondsPerDay;

void main() {
  late Directory dir;
  final keys = FakeKeyStore();

  setUp(() async {
    dir = await Directory.systemTemp.createTemp('logbook_demo');
  });
  tearDown(() => dir.delete(recursive: true));

  Future<(LogbookDatabase, String)> generate({
    int seed = 42,
    int skewMinutes = 0,
  }) async {
    final db = LogbookDatabase.memory();
    addTearDown(db.close);
    final trip = await generateDemoTrip(
      db,
      keys: keys,
      files: DirectoryFileStore(dir),
      seed: seed,
      skewMinutes: skewMinutes,
      startMs: start,
    );
    return (db, trip);
  }

  Future<List<Map<String, Object?>>> rows(
    LogbookDatabase db,
    String sql,
  ) async => [for (final row in await db.customSelect(sql).get()) row.data];

  Future<Object?> lastHash(LogbookDatabase db) async => (await rows(
    db,
    'SELECT record_hash FROM ledger ORDER BY seq DESC LIMIT 1',
  )).single['record_hash'];

  Future<ChainStatus> verify(LogbookDatabase db, String trip) =>
      ChainVerifier(db, keys, DirectoryFileStore(dir)).verify(trip);

  test('cùng seed và startMs → cùng hash cuối, khác seed → khác', () async {
    final (a, _) = await generate();
    final (b, _) = await generate();
    final (c, _) = await generate(seed: 7);

    expect(await lastHash(a), await lastHash(b));
    expect(await lastHash(a), isNot(await lastHash(c)));
  });

  test(
    '15 ngày, mỗi ngày 2–4 mẻ không chồng nhau, sản lượng và vị trí đúng',
    () async {
      final (db, _) = await generate();
      final hauls = await rows(
        db,
        'SELECT h.*, (SELECT SUM(weight_g) FROM catch_item c '
        'WHERE c.operation_id = h.id) AS total '
        'FROM fishing_operation h ORDER BY set_time_ms',
      );
      final departure =
          (await rows(db, 'SELECT * FROM trip')).single['departure_time_ms']!
              as int;

      final perDay = <int, int>{};
      var atNight = 0;
      var previousEnd = departure;
      for (final haul in hauls) {
        final set = haul['set_time_ms']! as int;
        final end = haul['haul_end_time_ms']! as int;
        perDay.update(
          (set - departure - 11 * 3600000) ~/ day,
          (n) => n + 1,
          ifAbsent: () => 1,
        );
        final local = DateTime.fromMillisecondsSinceEpoch(
          set + 7 * 3600000,
          isUtc: true,
        );
        if (local.hour >= 16 || local.hour < 6) atNight++;
        expect(set, greaterThan(previousEnd));
        expect((end - set) / 3600000, inInclusiveRange(3, 8));
        previousEnd = end;
        expect(haul['total'], inInclusiveRange(50000, 600000));
        for (final side in ['set', 'haul_end']) {
          expect(haul['${side}_lat_e6'], inInclusiveRange(12500000, 15000000));
          expect(
            haul['${side}_lon_e6'],
            inInclusiveRange(110300000, 111500000),
          );
        }
      }
      expect(perDay.keys, List.generate(15, (i) => i));
      expect(atNight / hauls.length, greaterThan(0.7), reason: 'thả đêm');
      expect(perDay.values, everyElement(inInclusiveRange(2, 4)));
      expect(
        (await rows(db, 'SELECT DISTINCT species_code FROM catch_item')).length,
        inInclusiveRange(6, 10),
      );
    },
  );

  test(
    '1 sự kiện nguy cấp, 1 chuyển tải, 3 mẻ có bản sửa, đã cập bến',
    () async {
      final (db, _) = await generate();

      expect(
        await rows(db, 'SELECT * FROM protected_species_event'),
        hasLength(1),
      );
      expect(await rows(db, 'SELECT * FROM transshipment'), hasLength(1));
      final edited = await rows(
        db,
        'SELECT DISTINCT c.operation_id FROM ledger l '
        'JOIN catch_item c ON c.id = l.entity_id WHERE l.version > 1',
      );
      expect(edited, hasLength(3));
      final trip = (await rows(db, 'SELECT * FROM trip')).single;
      expect(trip['status'], 'returned');
      expect(trip['logbook_code'], 'QNg-99999-TS-KT-01-26');
      expect(
        (await rows(
          db,
          'SELECT vessel_name FROM vessel',
        )).single['vessel_name'],
        startsWith('DEMO-'),
      );
    },
  );

  test('verify → ChainOk, hàng đợi rỗng, không có cờ nào', () async {
    final (db, trip) = await generate();

    expect(await verify(db, trip), isA<ChainOk>());
    expect(await rows(db, 'SELECT * FROM pending_write'), isEmpty);
    for (final entry in await rows(db, 'SELECT body FROM ledger')) {
      final meta = (jsonDecode(entry['body']! as String) as Map)['meta'];
      expect((meta as Map)['flags'], isEmpty);
    }
  });

  test(
    'tamperDemo → ChainBroken đúng mục trả về, trigger còn nguyên',
    () async {
      final (db, trip) = await generate();

      final seq = await tamperDemo(db, trip);

      expect(
        await verify(db, trip),
        isA<ChainBroken>().having((b) => b.seq, 'seq', seq),
      );
      await expectLater(
        db.customStatement("UPDATE ledger SET body = 'x' WHERE seq = 1"),
        throwsA(anything),
      );
    },
  );

  test('tamperDemo từ chối chuyến không phải demo', () async {
    final (db, trip) = await generate();
    await db.customStatement("UPDATE trip SET vessel_id = 'that'");

    await expectLater(tamperDemo(db, trip), throwsStateError);
  });

  test('skewMinutes 30 → có mục mang cờ clock_skew', () async {
    final (db, trip) = await generate(skewMinutes: 30);

    expect(
      await rows(db, "SELECT * FROM ledger WHERE body LIKE '%clock_skew%'"),
      isNotEmpty,
    );
    expect(await verify(db, trip), isA<ChainOk>());
  });

  test('database đã có dữ liệu thì từ chối, không đụng gì', () async {
    for (final sql in [
      "INSERT INTO trip (id, trip_id) VALUES ('t1', 't1')",
      'INSERT INTO pending_write (batch_id, trip_id, change_json, meta_json, '
          "created_at_ms) VALUES (1, 't1', '{}', '{}', 0)",
      "INSERT INTO vessel (id) VALUES ('that')",
      "INSERT INTO person (id) VALUES ('that')",
    ]) {
      final db = LogbookDatabase.memory();
      addTearDown(db.close);
      await db.customStatement(sql);

      await expectLater(
        generateDemoTrip(
          db,
          keys: keys,
          files: DirectoryFileStore(dir),
          startMs: start,
        ),
        throwsStateError,
        reason: sql,
      );
      expect(await rows(db, 'SELECT * FROM ledger'), isEmpty, reason: sql);
    }
  });

  test(
    'sinh lại vào chính database demo → từ chối, chuỗi cũ còn nguyên',
    () async {
      final (db, trip) = await generate();

      await expectLater(
        generateDemoTrip(
          db,
          keys: keys,
          files: DirectoryFileStore(dir),
          startMs: start + 30 * day,
        ),
        throwsStateError,
      );
      expect(await rows(db, 'SELECT * FROM pending_write'), isEmpty);
      expect(await verify(db, trip), isA<ChainOk>());
    },
  );

  test('tamperDemo từ chối chuyến thật đi trên tàu demo', () async {
    final (db, _) = await generate();
    await db.customStatement(
      'INSERT INTO trip (id, trip_id, vessel_id) '
      "VALUES ('0192-that', '0192-that', 'demo-vessel')",
    );

    await expectLater(
      tamperDemo(db, '0192-that'),
      throwsA(
        isA<StateError>().having((e) => e.message, 'message', contains('demo')),
      ),
    );
  });
}
