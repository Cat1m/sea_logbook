import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:logbook_core/logbook_core.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../helpers/fakes.dart';

void main() {
  late LogbookDatabase db;
  late FakeKeyStore keys;
  late PendingQueue queue;
  late Directory dir;
  var now = 0;

  PendingQueue build(LogbookDatabase db) =>
      PendingQueue(db, LedgerWriter(db, keys, IdSequence().call), () => now);

  setUp(() async {
    now = 100000;
    keys = FakeKeyStore();
    db = LogbookDatabase.memory();
    queue = build(db);
    dir = await Directory.systemTemp.createTemp('logbook_queue');
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  Future<List<Map<String, Object?>>> rows(String sql) async => [
    for (final row in await db.customSelect(sql).get()) row.data,
  ];
  Future<List<Map<String, Object?>>> ledger() =>
      rows('SELECT * FROM ledger ORDER BY seq');
  Map<String, Object?> meta(Map<String, Object?> entry) =>
      (jsonDecode(entry['body']! as String) as Map)['meta']
          as Map<String, Object?>;

  test('chưa đủ 10 giây thì chưa nối', () async {
    await queue.enqueue(haul({'sequence_no': 1}), testMeta());

    now += 9999;
    expect(await queue.drain(), 0);
    now += 1;
    expect(await queue.drain(), 1);
    expect(await ledger(), hasLength(1));
    expect(await rows('SELECT * FROM pending_write'), isEmpty);
  });

  test('hoàn tác trong 10 giây → sổ cái không có dấu vết', () async {
    final id = await queue.enqueue(haul({'sequence_no': 1}), testMeta());

    expect(await queue.undo(id), isTrue);
    now += 60000;
    await queue.drain();

    expect(await ledger(), isEmpty);
    expect(await rows('SELECT * FROM fishing_operation'), isEmpty);
    expect(await queue.undo(id), isFalse);
  });

  test('hoàn tác chỉ hủy nhóm mới nhất, hủy cả nhóm', () async {
    await queue.enqueue(haul({'sequence_no': 1}), testMeta());
    final batch = await queue.enqueueBatch([
      for (final id in ['a', 'b', 'c']) haul({}, id: id),
    ], testMeta());

    await queue.undo(batch);
    await queue.flushAll();

    expect((await ledger()).map((e) => e['entity_id']), ['h1']);
  });

  test('sau khi đã nối, undo trả false, sổ cái giữ nguyên', () async {
    final id = await queue.enqueue(haul({}), testMeta());
    await queue.flushAll();

    expect(await queue.undo(id), isFalse);
    expect(await ledger(), hasLength(1));
  });

  test(
    'tắt app ngay sau Lưu → mở lại flushAll còn bản ghi, chuỗi ChainOk',
    () async {
      final file = File(p.join(dir.path, 'a.sqlite'));
      final first = LogbookDatabase.file(file);
      await build(first).enqueue(haul({'sequence_no': 1}), testMeta());
      await first.close();

      final second = LogbookDatabase.file(file);
      addTearDown(second.close);
      expect(await build(second).flushAll(), 1);

      final files = DirectoryFileStore(dir);
      expect(
        await ChainVerifier(second, keys, files).verify('t1'),
        isA<ChainOk>().having((s) => s.entries, 'entries', 1),
      );
    },
  );

  test('vị trí GPS điền vào dòng chờ rồi mới nối', () async {
    final id = await queue.enqueue(
      haul({'set_time_ms': 1}),
      testMeta(deviceMs: 5000),
      slot: PositionSlot.set,
    );

    now += 12000;
    expect(await queue.drain(), 0, reason: 'còn chờ GPS tới 20 giây');
    expect(
      await queue.setPosition(
        id,
        const Fix(latE6: 1, lonE6: 2, accuracyMm: 3, gpsTimeMs: 4000),
      ),
      isTrue,
    );
    expect(await queue.drain(), 1);

    final row = (await rows('SELECT * FROM fishing_operation')).single;
    expect(
      [row['set_lat_e6'], row['set_lon_e6'], row['set_position_source']],
      [1, 2, 'gps'],
    );
    final saved = meta((await ledger()).single);
    expect(saved['recorded_at_gps_ms'], 4000);
    expect(saved['location_accuracy_mm'], 3);
    expect(saved['flags'], isEmpty);
    expect(await queue.setPosition(id, const Fix(latE6: 9, lonE6: 9)), isFalse);
  });

  test('bấm Thu khi GPS của Thả chưa xong → Thu không vượt Thả', () async {
    final set = await queue.enqueue(
      haul({'set_time_ms': 1}),
      testMeta(),
      slot: PositionSlot.set,
    );
    final end = await queue.enqueue(
      haul({'haul_end_time_ms': 2}),
      testMeta(),
      slot: PositionSlot.haulEnd,
    );
    await queue.setPosition(end, const Fix(latE6: 3, lonE6: 4));
    now += 15000;

    expect(await queue.drain(), 0);
    await queue.setPosition(set, const Fix(latE6: 1, lonE6: 2));
    expect(await queue.drain(), 2);

    final row = (await rows('SELECT * FROM fishing_operation')).single;
    expect(row['set_lat_e6'], 1);
    expect(row['haul_end_lat_e6'], 3);
  });

  test('quá 20 giây không có GPS → nối với cờ no_position', () async {
    await queue.enqueue(haul({}), testMeta(), slot: PositionSlot.set);
    now += 20000;

    expect(await queue.drain(), 1);
    expect(meta((await ledger()).single)['flags'], ['no_position']);
  });

  test('GPS bỏ cuộc → nối sau 10 giây với cờ no_position', () async {
    final id = await queue.enqueue(
      haul({}),
      testMeta(),
      slot: PositionSlot.set,
    );
    await queue.setPosition(id, null);
    now += 10000;

    expect(await queue.drain(), 1);
    expect(meta((await ledger()).single)['flags'], ['no_position']);
  });

  test('đồng hồ máy lùi 1 ngày khi còn dòng chờ → drain vẫn nối', () async {
    await queue.enqueue(haul({}), testMeta());
    now -= 24 * 60 * 60 * 1000;

    expect(await queue.drain(), 1);
  });

  test('giờ máy chỉnh lùi vài giây không làm mất cửa sổ hoàn tác', () async {
    final id = await queue.enqueue(haul({}), testMeta());
    now -= 3000;

    expect(await queue.drain(), 0);
    expect(await queue.undo(id), isTrue);
  });

  test('dòng chờ có loại lạ được giữ lại, không làm kẹt hàng đợi', () async {
    await queue.enqueue(haul({}), testMeta());
    await db.customStatement(
      'UPDATE pending_write SET change_json = '
      "replace(change_json, 'fishing_operation', 'loai_la')",
    );
    await queue.enqueue(haul({}, id: 'h2'), testMeta());

    expect(await queue.flushAll(), 1);
    expect(await queue.pendingChanges(), isEmpty);
    expect(await queue.failedCount(), 1);
  });

  test('cờ giờ được gắn lúc nối, so với mục trước của chuyến', () async {
    await queue.enqueue(
      haul({'set_time_ms': 500, 'sequence_no': 1}),
      testMeta(
        clock: const ClockMark(wallMs: 90000000, elapsedMs: 0, bootId: 'a'),
      ),
    );
    await queue.enqueue(
      haul({'set_time_ms': 400, 'sequence_no': 2}, id: 'h2'),
      testMeta(clock: const ClockMark(wallMs: 0, elapsedMs: 1000, bootId: 'a')),
    );
    await queue.flushAll();

    final entries = await ledger();
    expect(meta(entries.first)['flags'], isEmpty);
    expect(
      meta(entries.last)['flags'],
      unorderedEquals(['clock_jump', 'time_order']),
    );
  });

  test('thay đổi không hợp lệ bị từ chối ngay lúc enqueue', () async {
    await expectLater(
      queue.enqueue(haul({'sequence_no': '1'}), testMeta()),
      throwsArgumentError,
    );
    await expectLater(
      queue.enqueueBatch([
        haul({}),
        haul({'khong_co': 1}),
      ], testMeta()),
      throwsArgumentError,
    );
    expect(await rows('SELECT * FROM pending_write'), isEmpty);
  });

  test('một dòng chờ hỏng được giữ lại, không làm kẹt hàng đợi', () async {
    final bad = await queue.enqueue(haul({}), testMeta());
    await db.customStatement("UPDATE pending_write SET change_json = 'xx{'");
    await queue.enqueue(haul({}, id: 'h2'), testMeta());

    expect(await queue.flushAll(), 1);

    expect((await ledger()).single['entity_id'], 'h2');
    expect(await queue.failedCount(), 1);
    expect(await queue.undo(bad), isFalse);
    expect(await rows('SELECT * FROM pending_write'), hasLength(1));
  });

  test('lỗi database khi nối thì giữ dòng chờ để thử lại', () async {
    await queue.enqueue(haul({}), testMeta());
    await db.customStatement(
      'CREATE TEMP TRIGGER boom BEFORE INSERT ON ledger '
      "BEGIN SELECT RAISE(ABORT, 'boom'); END",
    );

    await expectLater(queue.flushAll(), throwsA(anything));
    expect(await queue.failedCount(), 0);

    await db.customStatement('DROP TRIGGER boom');
    expect(await queue.flushAll(), 1);
  });

  test('bấm Hoàn tác hai lần → chỉ mất bản ghi của nút đó', () async {
    await queue.enqueue(haul({'sequence_no': 1}), testMeta());
    final second = await queue.enqueue(haul({}, id: 'h2'), testMeta());

    expect(await queue.undo(second), isTrue);
    expect(await queue.undo(second), isFalse);
    expect(await queue.pendingChanges(), hasLength(1));
  });

  test('nút Hoàn tác cũ không hủy được khi đã có bản ghi mới hơn', () async {
    final first = await queue.enqueue(haul({}), testMeta());
    await queue.enqueue(haul({}, id: 'h2'), testMeta());

    expect(await queue.undo(first), isFalse);
    expect(await queue.pendingChanges(), hasLength(2));
  });

  test(
    'bấm Thả trong lúc flushAll chờ kho khóa → vẫn hoàn tác được và nhận GPS',
    () async {
      final hang = _HangingKeyStore();
      final slow = PendingQueue(
        db,
        LedgerWriter(db, hang, IdSequence().call),
        () => now,
      );
      await slow.enqueue(haul({}), testMeta());
      final flushing = slow.flushAll();
      await pumpEventQueue();

      final late = await slow.enqueue(
        haul({}, id: 'h2'),
        testMeta(),
        slot: PositionSlot.set,
      );
      hang.release.complete(null);

      expect(await flushing, 1);
      expect(
        await slow.setPosition(late, const Fix(latE6: 1, lonE6: 2)),
        isTrue,
      );
      expect(await slow.undo(late), isTrue);
    },
  );

  test('dòng tạo mẻ bị giữ lại → phần sau của mẻ đó cũng bị giữ', () async {
    await queue.enqueue(haul({'sequence_no': 1}), testMeta());
    await db.customStatement("UPDATE pending_write SET meta_json = 'xx{'");
    await queue.enqueue(haul({'haul_end_time_ms': 2}), testMeta());

    expect(await queue.flushAll(), 0);
    expect(await ledger(), isEmpty);
    expect(await queue.failedCount('t1'), 2);
    expect(await queue.failedCount('khac'), 0);
  });

  test('bản sửa bị giữ lại không chặn lần lưu lại', () async {
    await queue.enqueue(haul({'sequence_no': 1}), testMeta());
    await queue.flushAll();
    await queue.enqueue(haul({'sequence_no': 2}), testMeta());
    await db.customStatement("UPDATE pending_write SET meta_json = 'xx{'");
    await queue.enqueue(haul({'sequence_no': 3}), testMeta());

    expect(await queue.flushAll(), 1);
    expect(await queue.failedCount(), 1);
  });

  test('ô hỏng trong bảng mẻ không làm mất lần Thu', () async {
    await queue.enqueue(haul({'sequence_no': 1, 'set_time_ms': 1}), testMeta());
    await queue.flushAll();
    await db.customStatement(
      "UPDATE fishing_operation SET set_time_ms = 'abc'",
    );
    await queue.enqueue(haul({'haul_end_time_ms': 2}), testMeta());

    expect(await queue.flushAll(), 1);
    expect(await queue.failedCount(), 0);
  });

  test('kho khóa treo không chặn lệnh Lưu trong lúc đang nối', () async {
    final hang = _HangingKeyStore();
    final stuck = PendingQueue(
      db,
      LedgerWriter(db, hang, IdSequence().call),
      () => now,
    );
    await stuck.enqueue(haul({}), testMeta());
    final draining = stuck.flushAll();

    await stuck
        .enqueue(haul({}, id: 'h2'), testMeta())
        .timeout(const Duration(seconds: 1));
    hang.release.complete(null);
    await draining;

    expect(await ledger(), hasLength(1));
    expect(await stuck.pendingChanges(), hasLength(1));
  });
}

class _HangingKeyStore implements ChainKeyStore {
  final release = Completer<List<int>?>();

  @override
  Future<List<int>?> loadOrCreate() => release.future;
}
