import 'dart:convert';
import 'dart:io';

import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

import '../helpers/fakes.dart';

class FakeContext implements RecordContext {
  int now = DateTime.utc(2026, 3, 1).millisecondsSinceEpoch;

  @override
  int nowMs() => now;
  @override
  int get tzOffsetMin => 420;
  @override
  ClockMark? clockMark() => null;
  @override
  String get deviceId => 'dev-1';
  @override
  String get authorId => 'p1';
}

CatchLine line(String species, int grams, {bool discarded = false}) =>
    CatchLine(
      speciesCode: species,
      nameEntered: species,
      listVersion: '1',
      weightG: grams,
      isEstimate: true,
      discarded: discarded,
    );

void main() {
  late LogbookDatabase db;
  late FakeContext context;
  late PendingQueue queue;
  late LogbookService service;
  late Directory dir;

  setUp(() async {
    db = LogbookDatabase.memory();
    context = FakeContext();
    dir = await Directory.systemTemp.createTemp('logbook_service');
    final ids = IdSequence();
    queue = PendingQueue(
      db,
      LedgerWriter(db, FakeKeyStore(), ids.call),
      context.nowMs,
    );
    var next = 0;
    service = LogbookService(
      db,
      queue,
      context,
      DirectoryFileStore(dir),
      () => 'r${++next}',
    );
    await db.customStatement(
      'INSERT INTO person (id, role, full_name) '
      "VALUES ('p1', 'master', 'A'), ('p2', 'owner', 'B')",
    );
    await db.customStatement(
      'INSERT INTO vessel (id, registration_number, vessel_name, owner_id, '
      "main_gear_code) VALUES ('v1', 'QNg-90345-TS', 'X', 'p2', 'g')",
    );
    await db.customStatement(
      "INSERT INTO gear_spec (id, vessel_id, gear_code) VALUES ('s1','v1','g')",
    );
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  Future<List<Map<String, Object?>>> rows(String sql) async => [
    for (final row in await db.customSelect(sql).get()) row.data,
  ];

  String idOf(WriteResult result) => (result as Queued).entityId;
  Matcher rejected(RejectReason reason) =>
      isA<Rejected>().having((r) => r.reason, 'reason', reason);

  Future<WriteResult> depart() => service.depart(
    vesselId: 'v1',
    masterId: 'p1',
    port: 'Quy Nhơn',
    crewCount: 4,
  );
  Future<String> departed() async => idOf(await depart());

  Future<String> haulOnce(String trip) async {
    final id = idOf(await service.startHaul(trip));
    context.now += 3600000;
    await service.endHaul(trip);
    context.now += 3600000;
    return id;
  }

  Future<Map<String, Object?>?> haulRecord(String id) =>
      service.effectiveRecord(EntityType.fishingOperation, id);

  test('xuất bến: số chuyến, mã nhật ký và bản chụp hồ sơ vào chuỗi', () async {
    final trip = await departed();
    await queue.flushAll();

    final row = (await rows('SELECT * FROM trip')).single;
    expect(row['id'], trip);
    expect(row['status'], 'at_sea');
    expect(row['trip_no_in_year'], 1);
    expect(row['logbook_code'], 'QNg-90345-TS-KT-01-26');
    expect(row['main_gear_code'], 'g');
    expect(
      (await rows('SELECT entity_type FROM ledger ORDER BY seq'))
          .map((r) => r['entity_type']),
      [
        'trip',
        'vessel_snapshot',
        'person_snapshot',
        'person_snapshot',
        'gear_spec_snapshot',
      ],
    );
  });

  test('đang có chuyến trên biển thì không xuất bến thêm', () async {
    await departed();

    expect(await depart(), rejected(RejectReason.tripAlreadyAtSea));
  });

  test('tàu hoặc thuyền trưởng không có → unknownRecord', () async {
    expect(
      await service.depart(
        vesselId: 'khong',
        masterId: 'p1',
        port: 'x',
        crewCount: 1,
      ),
      rejected(RejectReason.unknownRecord),
    );
  });

  test(
    'số chuyến tăng trong năm, về 1 khi sang năm mới theo giờ địa phương',
    () async {
      Future<int?> numberOfNext() async {
        final trip = await departed();
        final record = await service.effectiveRecord(EntityType.trip, trip);
        await service.arrive(trip, port: 'x', signaturePng: [1]);
        return record!['trip_no_in_year'] as int?;
      }

      expect(await numberOfNext(), 1);
      expect(await numberOfNext(), 2);
      context.now = DateTime.utc(2026, 12, 31, 18).millisecondsSinceEpoch;
      expect(await numberOfNext(), 1);
    },
  );

  test(
    'Thả hai lần → haulAlreadyOpen, Thu khi chưa Thả → noOpenHaul',
    () async {
      final trip = await departed();

      expect(await service.endHaul(trip), rejected(RejectReason.noOpenHaul));
      expect(await service.startHaul(trip), isA<Queued>());
      expect(
        await service.startHaul(trip),
        rejected(RejectReason.haulAlreadyOpen),
      );
    },
  );

  test('bấm Thả hai lần cùng lúc chỉ sinh một mẻ', () async {
    final trip = await departed();

    final results = await Future.wait([
      service.startHaul(trip),
      service.startHaul(trip),
    ]);

    expect(results.whereType<Queued>(), hasLength(1));
  });

  test('nối hàng đợi chen giữa không làm mất dòng đang chờ', () async {
    final trip = await departed();

    Future<void> flushAfter(int turns) async {
      for (var i = 0; i < turns; i++) {
        await null;
      }
      await queue.flushAll();
    }

    for (var turns = 0; turns < 60; turns++) {
      await queue.flushAll();
      await service.startHaul(trip);
      final (_, again) = await (
        flushAfter(turns),
        service.startHaul(trip),
      ).wait;
      expect(
        again,
        rejected(RejectReason.haulAlreadyOpen),
        reason: 'thả, lệch $turns',
      );

      final (_, end) = await (flushAfter(turns), service.endHaul(trip)).wait;
      expect(end, isA<Queued>(), reason: 'thu, lệch $turns');
    }
  });

  test('ảnh chưa có trong kho file thì không cho ghi', () async {
    final trip = await departed();
    final missing = 'a' * 64;

    for (final write in [
      () => service.recordNote(trip, {
        'photo_sha256s': jsonEncode([missing]),
      }),
      () => service.recordProtected(trip, {'photo_sha256s': 'xx{'}),
      () => service.recordTransshipment(trip, {
        'receiver_signature_sha256': missing,
      }, []),
    ]) {
      await expectLater(write(), throwsArgumentError);
    }
    await queue.flushAll();
    expect(await rows('SELECT * FROM note'), isEmpty);
  });

  test('mẻ số tăng 1, 2, 3; hoàn tác mẻ 2 rồi thả lại vẫn là mẻ 2', () async {
    final trip = await departed();
    await haulOnce(trip);
    final started = await service.startHaul(trip) as Queued;
    expect((await haulRecord(started.entityId))!['sequence_no'], 2);

    await queue.undo(started.pendingId);
    final again = await haulOnce(trip);
    expect((await haulRecord(again))!['sequence_no'], 2);
    final third = await haulOnce(trip);
    expect((await haulRecord(third))!['sequence_no'], 3);
  });

  test('còn dòng không lưu được → cập bến và nộp phải xác nhận', () async {
    final trip = await departed();
    await queue.flushAll();
    await service.startHaul(trip);
    await db.customStatement("UPDATE pending_write SET meta_json = 'xx{'");

    Future<WriteResult> arrive({bool ignoreFailed = false}) => service.arrive(
      trip,
      port: 'x',
      signaturePng: [1],
      ignoreFailed: ignoreFailed,
    );

    expect(await arrive(), rejected(RejectReason.hasFailedRecords));
    expect(await arrive(ignoreFailed: true), isA<Queued>());
    await queue.flushAll();
    expect(await service.submit(trip), rejected(RejectReason.hasFailedRecords));
    expect(await service.submit(trip, ignoreFailed: true), isA<Queued>());
  });

  test('saveCatch lần hai: 1 phiên bản sửa và 1 phiên bản xóa', () async {
    final trip = await departed();
    final haul = await haulOnce(trip);
    await service.saveCatch(haul, [
      line('a', 1000),
      line('b', 2000),
      line('c', 3000),
    ]);
    await queue.flushAll();
    final before = (await rows('SELECT * FROM ledger')).length;

    await service.saveCatch(haul, [line('a', 1500), line('b', 2000)]);
    await queue.flushAll();

    final added = await rows(
      'SELECT version, is_deleted FROM ledger WHERE seq > $before ORDER BY seq',
    );
    expect(added, [
      {'version': 2, 'is_deleted': 0},
      {'version': 2, 'is_deleted': 1},
    ]);
    expect(
      (await rows('SELECT weight_g FROM catch_item ORDER BY weight_g'))
          .map((r) => r['weight_g']),
      [1500, 2000],
    );
  });

  test('cùng loài giữ và thải là hai dòng; trùng dòng thì ném', () async {
    final trip = await departed();
    final haul = await haulOnce(trip);

    await service.saveCatch(haul, [
      line('a', 10),
      line('a', 5, discarded: true),
    ]);
    await queue.flushAll();
    expect(await rows('SELECT * FROM catch_item'), hasLength(2));

    await expectLater(
      service.saveCatch(haul, [line('a', 1), line('a', 2)]),
      throwsArgumentError,
    );
    await expectLater(
      service.saveCatch(haul, [line('a', 0)]),
      throwsArgumentError,
    );
  });

  test('hoàn tác saveCatch 3 loài → mất cả 3', () async {
    final trip = await departed();
    final haul = await haulOnce(trip);
    await queue.flushAll();
    final saved = await service.saveCatch(haul, [
      line('a', 1),
      line('b', 1),
      line('c', 1),
    ]);

    await queue.undo((saved as Queued).pendingId);
    await queue.flushAll();

    expect(await rows('SELECT * FROM catch_item'), isEmpty);
  });

  test(
    'sự kiện và chuyển tải: gắn đúng chuyến, mẻ của chuyến khác bị từ chối',
    () async {
      final trip = await departed();
      final haul = await haulOnce(trip);

      expect(
        await service.recordProtected(trip, {'operation_id': 'khong'}),
        rejected(RejectReason.unknownRecord),
      );
      await service.recordProtected(trip, {
        'operation_id': haul,
        'species_code': 'rua',
      });
      await service.recordNote(trip, {
        'text': 'ghi chú',
        'photo_sha256s': jsonEncode(<String>[]),
      });
      await service.recordTransshipment(
        trip,
        {'receiver_registration': 'BTh-12345-TS'},
        [(speciesCode: 'a', weightG: 100), (speciesCode: 'b', weightG: 200)],
      );
      await queue.flushAll();

      final turtle = (await rows('SELECT * FROM protected_species_event'))
          .single;
      expect(turtle['operation_id'], haul);
      expect(turtle['observed_at_ms'], context.now);
      final transshipment = (await rows('SELECT * FROM transshipment')).single;
      expect(
        (await rows('SELECT transshipment_id FROM transshipment_item'))
            .map((r) => r['transshipment_id'])
            .toSet(),
        {transshipment['id']},
      );
      expect(await rows('SELECT * FROM note'), hasLength(1));
    },
  );

  test('cập bến khi còn mẻ đang thả → từ chối', () async {
    final trip = await departed();
    await service.startHaul(trip);

    expect(
      await service.arrive(trip, port: 'x', signaturePng: [1]),
      rejected(RejectReason.haulAlreadyOpen),
    );
  });

  test('cập bến: nối hàng đợi trước, lưu chữ ký, chuyến returned', () async {
    final trip = await departed();
    await haulOnce(trip);

    await service.arrive(trip, port: 'Quy Nhơn', signaturePng: [1, 2]);

    expect(await rows('SELECT * FROM fishing_operation'), hasLength(1));
    final record = await service.effectiveRecord(EntityType.trip, trip);
    expect(record!['status'], 'returned');
    expect(record['master_signature_sha256'], hasLength(64));
    expect(await service.startHaul(trip), rejected(RejectReason.tripNotAtSea));
  });

  test('chưa cập bến thì chưa nộp được', () async {
    final trip = await departed();

    expect(await service.submit(trip), rejected(RejectReason.tripNotReturned));
  });

  test('chuyến đã submitted → mọi hàm ghi trả tripSubmitted', () async {
    final trip = await departed();
    final haul = await haulOnce(trip);
    await service.arrive(trip, port: 'x', signaturePng: [1]);
    expect(await service.submit(trip), isA<Queued>());
    expect(await rows('SELECT * FROM pending_write'), hasLength(1));

    for (final write in [
      () => service.startHaul(trip),
      () => service.endHaul(trip),
      () => service.saveCatch(haul, [line('a', 1)]),
      () => service.recordProtected(trip, {}),
      () => service.recordNote(trip, {}),
      () => service.recordTransshipment(trip, {}, []),
      () => service.arrive(trip, port: 'x', signaturePng: [1]),
      () => service.submit(trip),
    ]) {
      expect(await write(), rejected(RejectReason.tripSubmitted));
    }
  });
}
