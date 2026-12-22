import 'dart:convert';

import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

import '../helpers/fakes.dart';

void main() {
  late LogbookDatabase db;
  late FakeKeyStore keys;
  late LedgerWriter writer;

  setUp(() {
    db = LogbookDatabase.memory();
    keys = FakeKeyStore();
    writer = LedgerWriter(db, keys, IdSequence().call);
  });
  tearDown(() => db.close());

  Future<List<Map<String, Object?>>> rows(String sql) async => [
    for (final row in await db.customSelect(sql).get()) row.data,
  ];
  Future<List<Map<String, Object?>>> ledger() =>
      rows('SELECT * FROM ledger ORDER BY trip_id, seq');
  Future<List<Map<String, Object?>>> hauls() =>
      rows('SELECT * FROM fishing_operation');
  Future<List<Map<String, Object?>>> heads() =>
      rows('SELECT * FROM chain_head ORDER BY key_id');

  test(
    'mục đầu: seq 1, version 1, nối từ seed, bảng hiện tại có dòng',
    () async {
      final entry = await writer.append(
        haul({'sequence_no': 1, 'set_time_ms': 5}),
        testMeta(gpsMs: 900),
      );

      expect(entry.seq, 1);
      expect(entry.version, 1);
      expect(entry.supersedesId, isNull);
      expect(entry.prevHash, chainSeed('t1'));
      expect(entry.recordHash, recordHash(entry.prevHash, entry.body));

      final body = jsonDecode(entry.body) as Map<String, Object?>;
      expect(body['entity_type'], 'fishing_operation');
      expect(body['entry_id'], entry.entryId);
      expect((body['record']! as Map)['set_time_ms'], 5);
      expect((body['meta']! as Map)['time_source'], 'gps');
      expect(entry.body, canonicalJson(body));

      final row = (await hauls()).single;
      expect(row, body['record']);
      expect(row['id'], 'h1');
      expect(row['trip_id'], 't1');

      final head = (await heads()).single;
      expect(head['seq'], 1);
      expect(head['hash'], entry.recordHash);
      expect(head['key_id'], keyId(keys.key!));
      expect(head['mac'], headMac(keys.key!, 't1', 1, entry.recordHash));
    },
  );

  test('sửa: version 2 trỏ mục cũ, mục cũ còn nguyên, id không đổi', () async {
    final first = await writer.append(
      haul({'sequence_no': 1, 'set_time_ms': 5}),
      testMeta(),
    );
    final second = await writer.append(
      haul({'haul_end_time_ms': 9}),
      testMeta(),
    );

    expect(second.version, 2);
    expect(second.seq, 2);
    expect(second.supersedesId, first.entryId);
    expect(second.prevHash, first.recordHash);
    expect((await ledger()).first['body'], first.body);

    final row = (await hauls()).single;
    expect(row['id'], 'h1');
    expect(row['set_time_ms'], 5);
    expect(row['haul_end_time_ms'], 9);
    expect((await heads()).single['seq'], 2);
  });

  test(
    'xóa: mục mới is_deleted giữ nội dung cuối, dòng hiện tại biến mất',
    () async {
      await writer.append(haul({'sequence_no': 1}), testMeta());
      final gone = await writer.append(haul({}, delete: true), testMeta());

      expect(gone.isDeleted, 1);
      expect(gone.version, 2);
      expect(
        ((jsonDecode(gone.body) as Map)['record'] as Map)['sequence_no'],
        1,
      );
      expect(await hauls(), isEmpty);
      expect(await ledger(), hasLength(2));
    },
  );

  test('mỗi chuyến một chuỗi riêng', () async {
    await writer.append(haul({}), testMeta());
    final other = await writer.append(
      haul({}, id: 'h2', tripId: 't2'),
      testMeta(),
    );

    expect(other.seq, 1);
    expect(other.prevHash, chainSeed('t2'));
    expect(await heads(), hasLength(2));
  });

  test(
    'bản chụp vessel không vào bảng hiện tại, lần sau gộp lên bản trước',
    () async {
      Change snapshot(Map<String, Object?> patch) => Change(
        type: EntityType.vesselSnapshot,
        entityId: 'v1',
        tripId: 't1',
        patch: patch,
      );
      await writer.append(snapshot({'vessel_name': 'A'}), testMeta());
      final second = await writer.append(
        snapshot({'home_port': 'B'}),
        testMeta(),
      );

      final record = (jsonDecode(second.body) as Map)['record'] as Map;
      expect(record['vessel_name'], 'A');
      expect(record['home_port'], 'B');
      expect(second.version, 2);
      expect(await rows('SELECT * FROM vessel'), isEmpty);
    },
  );

  test('cột lạ, kiểu lạ hoặc đổi id → ArgumentError và không ghi gì', () async {
    for (final patch in <Map<String, Object?>>[
      {'khong_co': 1},
      {'notes': 1.5},
      {'sequence_no': true},
      {'id': 'khac'},
      {'trip_id': 'khac'},
    ]) {
      await expectLater(
        writer.append(haul(patch), testMeta()),
        throwsArgumentError,
        reason: '$patch',
      );
    }
    expect(await ledger(), isEmpty);
    expect(await hauls(), isEmpty);
    expect(await heads(), isEmpty);
  });

  test('chuỗi surrogate lẻ: bảng hiện tại vẫn khớp body', () async {
    final entry = await writer.append(
      haul({'notes': 'a\ud800b\u0000c 🐟'}),
      testMeta(authorId: 'x\udc00'),
    );

    final record = (jsonDecode(entry.body) as Map)['record'] as Map;
    expect((await hauls()).single['notes'], record['notes']);
    expect(record['notes'], 'a\ufffdb\u0000c 🐟');
  });

  test(
    'lỗi giữa transaction → sổ cái, bảng hiện tại, đầu chuỗi không đổi',
    () async {
      await writer.append(haul({'sequence_no': 1}), testMeta());
      final before = [await ledger(), await hauls(), await heads()];
      await db.customStatement(
        'CREATE TEMP TRIGGER boom BEFORE INSERT ON chain_head '
        "BEGIN SELECT RAISE(ABORT, 'boom'); END",
      );

      await expectLater(
        writer.append(haul({'sequence_no': 2}), testMeta()),
        throwsA(anything),
      );

      expect([await ledger(), await hauls(), await heads()], before);
    },
  );

  test(
    'keystore ném lỗi hoặc trả null → mục vẫn ghi, không có đầu chuỗi',
    () async {
      keys.throws = true;
      await writer.append(haul({}), testMeta());
      keys
        ..throws = false
        ..key = null;
      await writer.append(haul({}, id: 'h2'), testMeta());

      expect(await ledger(), hasLength(2));
      expect(await hauls(), hasLength(2));
      expect(await heads(), isEmpty);

      keys.key = const [1, 2, 3];
      await writer.append(haul({}, id: 'h3'), testMeta());
      expect(await heads(), isEmpty);
    },
  );

  test(
    'keystore lỗi một lần → đầu chuỗi đứng lại, không nhảy qua mục hở',
    () async {
      await writer.append(haul({}), testMeta());
      keys.throws = true;
      await writer.append(haul({}, id: 'h2'), testMeta());
      keys.throws = false;
      await writer.append(haul({}, id: 'h3'), testMeta());

      expect((await heads()).single['seq'], 1);
      expect(await ledger(), hasLength(3));
    },
  );

  test('cắt đuôi rồi ghi tiếp → đầu chuỗi giữ nguyên làm bằng chứng', () async {
    await writer.append(haul({}), testMeta());
    await writer.append(haul({}, id: 'h2'), testMeta());
    final head = await heads();
    await tamper(db, 'DELETE FROM ledger WHERE seq = 2');

    await writer.append(haul({}, id: 'h3'), testMeta());
    await writer.append(haul({}, id: 'h4'), testMeta());

    expect(await heads(), head);
  });

  test('đầu chuỗi bị giả mac → không được ghi đè', () async {
    await writer.append(haul({}), testMeta());
    await db.customStatement("UPDATE chain_head SET mac = 'gia'");

    await writer.append(haul({}, id: 'h2'), testMeta());

    expect((await heads()).single['mac'], 'gia');
  });

  test('khóa mới → thêm đầu chuỗi mới, dòng khóa cũ không đổi', () async {
    await writer.append(haul({}), testMeta());
    final old = (await heads()).single;
    keys.key = const [9, 9, 9];

    await writer.append(haul({}, id: 'h2'), testMeta());

    final all = await heads();
    expect(all, hasLength(2));
    expect(all, contains(equals(old)));
    expect(all.map((h) => h['seq']), containsAll(<int>[1, 2]));
  });

  test('giá trị sai kiểu cột → ArgumentError và không ghi gì', () async {
    for (final patch in <Map<String, Object?>>[
      {'sequence_no': '5'},
      {'set_time_ms': '1.5'},
      {'notes': 7},
    ]) {
      await expectLater(
        writer.append(haul(patch), testMeta()),
        throwsArgumentError,
        reason: '$patch',
      );
    }
    expect(await ledger(), isEmpty);
  });

  List<Object?> flagsOf(LedgerEntry entry) =>
      ((jsonDecode(entry.body) as Map)['meta'] as Map)['flags'] as List;

  test(
    'sửa thẳng bảng hiện tại không được hợp thức hóa ở lần sửa sau',
    () async {
      await writer.append(haul({'set_time_ms': 5}), testMeta());
      await db.customStatement(
        'UPDATE fishing_operation SET set_time_ms = 999',
      );

      final next = await writer.append(haul({'notes': 'x'}), testMeta());

      final record = (jsonDecode(next.body) as Map)['record'] as Map;
      expect(record['set_time_ms'], 5);
      expect((await hauls()).single['set_time_ms'], 5);
      expect(flagsOf(next), contains('projection_mismatch'));
    },
  );

  test(
    'xóa thẳng dòng hiện tại: lần sửa sau giữ đủ dữ liệu và có cờ',
    () async {
      await writer.append(haul({'set_time_ms': 5}), testMeta());
      await db.customStatement("DELETE FROM fishing_operation WHERE id = 'h1'");

      final next = await writer.append(haul({'notes': 'x'}), testMeta());

      expect((await hauls()).single['set_time_ms'], 5);
      expect(flagsOf(next), contains('projection_mismatch'));
    },
  );

  test('dòng giả chèn thẳng vào bảng không thành dữ liệu thật', () async {
    await db.customStatement(
      'INSERT INTO fishing_operation (id, trip_id, set_time_ms) '
      "VALUES ('h1', 't1', 999)",
    );

    final entry = await writer.append(haul({'notes': 'x'}), testMeta());

    expect((await hauls()).single['set_time_ms'], isNull);
    expect(flagsOf(entry), contains('projection_mismatch'));
  });

  test('ghi bình thường, kể cả sau khi xóa, không gắn cờ lệch', () async {
    final entries = [
      await writer.append(haul({'sequence_no': 1}), testMeta()),
      await writer.append(haul({'notes': 'a'}), testMeta()),
      await writer.append(haul({}, delete: true), testMeta()),
      await writer.append(haul({'notes': 'b'}), testMeta()),
    ];

    for (final entry in entries) {
      expect(flagsOf(entry), isEmpty, reason: 'seq ${entry.seq}');
    }
  });

  test('body cũ hỏng vẫn lưu được bản mới', () async {
    await writer.append(haul({'sequence_no': 1}), testMeta());
    await tamper(db, "UPDATE ledger SET body = 'xx{' WHERE seq = 1");

    final next = await writer.append(haul({'notes': 'x'}), testMeta());

    expect(next.seq, 2);
    expect((await hauls()).single['sequence_no'], 1);
  });

  test('chuỗi mở đầu bằng hai BOM không bị coi là bảng lệch', () async {
    await writer.append(haul({'notes': '\ufeff\ufeffa'}), testMeta());
    final next = await writer.append(haul({'sequence_no': 2}), testMeta());

    expect(flagsOf(next), isEmpty);
  });

  test('body cũ bị sửa thành số thực vẫn lưu được bản mới', () async {
    await writer.append(haul({'sequence_no': 1}), testMeta());
    await tamper(
      db,
      "UPDATE ledger SET body = replace(body, '\"sequence_no\":1', "
      "'\"sequence_no\":1.5') WHERE seq = 1",
    );

    final next = await writer.append(haul({'notes': 'x'}), testMeta());

    expect((await hauls()).single['sequence_no'], 1);
    expect(next.seq, 2);
  });

  test('một id không được chuyển sang chuyến khác', () async {
    await writer.append(haul({}), testMeta());

    await expectLater(
      writer.append(haul({}, tripId: 't2'), testMeta()),
      throwsArgumentError,
    );
    await expectLater(
      writer.append(
        const Change(
          type: EntityType.trip,
          entityId: 'a',
          tripId: 'b',
          patch: {},
        ),
        testMeta(),
      ),
      throwsArgumentError,
    );
    expect((await hauls()).single['trip_id'], 't1');
  });

  test('Meta đi qua JSON không mất gì', () {
    final meta = testMeta(
      gpsMs: 5,
      clock: const ClockMark(wallMs: 1, elapsedMs: 2, bootId: 'b'),
      flags: ['time_order'],
    );

    expect(Meta.fromJson(meta.toJson()).toJson(), meta.toJson());
    expect(testMeta().toJson()['time_source'], 'device');
  });
}
