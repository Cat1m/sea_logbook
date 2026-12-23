import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:drift/drift.dart' show Variable;
import 'package:logbook_core/logbook_core.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

import '../helpers/fakes.dart';

void main() {
  late LogbookDatabase db;
  late FakeKeyStore keys;
  late LedgerWriter writer;
  late Directory dir;
  late DirectoryFileStore files;
  late ChainVerifier verifier;

  setUp(() async {
    db = LogbookDatabase.memory();
    keys = FakeKeyStore();
    writer = LedgerWriter(db, keys, IdSequence().call);
    dir = await Directory.systemTemp.createTemp('logbook_files');
    files = DirectoryFileStore(dir);
    verifier = ChainVerifier(db, keys, files);
  });
  tearDown(() async {
    await db.close();
    await dir.delete(recursive: true);
  });

  Future<void> writeHauls(int count, {int from = 1}) async {
    for (var i = from; i < from + count; i++) {
      await writer.append(haul({'sequence_no': i}, id: 'h$i'), testMeta());
    }
  }

  Future<ChainStatus> verify() => verifier.verify('t1');

  Matcher broken(int seq, BreakReason reason) => isA<ChainBroken>()
      .having((b) => b.reason, 'reason', reason)
      .having((b) => b.seq, 'seq', seq);

  /// Viết lại hash từ [from] trở đi, như kẻ sửa file biết thuật toán.
  Future<void> rehash(int from, String Function(String body) edit) async {
    await tamper(db, 'SELECT 1');
    final rows = await db
        .customSelect('SELECT * FROM ledger ORDER BY seq')
        .get();
    var prev = chainSeed('t1');
    for (final row in rows) {
      final seq = row.data['seq']! as int;
      var body = row.data['body']! as String;
      if (seq == from) body = edit(body);
      final hash = recordHash(prev, body);
      if (seq >= from) {
        await db.customUpdate(
          'UPDATE ledger SET body = ?, prev_hash = ?, record_hash = ? '
          'WHERE seq = ?',
          variables: [
            Variable<String>(body),
            Variable<String>(prev),
            Variable<String>(hash),
            Variable<int>(seq),
          ],
        );
      }
      prev = seq >= from ? hash : row.data['record_hash']! as String;
    }
  }

  String renumber(String body) =>
      body.replaceFirst('"sequence_no":3', '"sequence_no":33');

  test('chuỗi nguyên vẹn, có sửa và xóa → ChainOk', () async {
    await writeHauls(3);
    await writer.append(haul({'notes': 'sửa'}), testMeta());
    await writer.append(haul({}, id: 'h2', delete: true), testMeta());

    final status = await verify();

    expect(status, isA<ChainOk>().having((s) => s.entries, 'entries', 5));
  });

  test('chuyến chưa có gì → ChainOk rỗng', () async {
    expect(
      await verify(),
      isA<ChainOk>()
          .having((s) => s.entries, 'entries', 0)
          .having((s) => s.headHash, 'headHash', chainSeed('t1')),
    );
  });

  test('sửa body mục 41 → ChainBroken(41, hash)', () async {
    await writeHauls(45);
    await tamper(
      db,
      "UPDATE ledger SET body = replace(body, '\"sequence_no\":41', "
      "'\"sequence_no\":99') WHERE seq = 41",
    );

    expect(await verify(), broken(41, BreakReason.hash));
  });

  test(
    'body thành "xx{" → ChainBroken đúng mục, không ném exception',
    () async {
      await writeHauls(3);
      await tamper(db, "UPDATE ledger SET body = 'xx{' WHERE seq = 2");
      expect(await verify(), broken(2, BreakReason.hash));

      await rehash(2, (_) => 'xx{');
      expect(await verify(), broken(2, BreakReason.envelope));
    },
  );

  test(
    'sửa body và tính lại hash của riêng mục 3 → ChainBroken(4, link)',
    () async {
      await writeHauls(5);
      final rows = await db
          .customSelect('SELECT * FROM ledger WHERE seq = 3')
          .get();
      final body = renumber(rows.single.data['body']! as String);
      final hash = recordHash(rows.single.data['prev_hash']! as String, body);
      await tamper(
        db,
        "UPDATE ledger SET body = '$body', record_hash = '$hash' WHERE seq = 3",
      );

      expect(await verify(), broken(4, BreakReason.link));
    },
  );

  test('tính lại toàn bộ chuỗi từ mục 3 → ChainBroken(head)', () async {
    await writeHauls(5);
    await rehash(3, renumber);

    expect(await verify(), broken(5, BreakReason.head));
  });

  test('cắt đuôi 2 mục → ChainBroken(head), kể cả khi app ghi tiếp', () async {
    await writeHauls(5);
    await tamper(db, 'DELETE FROM ledger WHERE seq > 3');
    await db.customStatement(
      "DELETE FROM fishing_operation WHERE id IN ('h4', 'h5')",
    );
    expect(await verify(), broken(5, BreakReason.head));

    for (var i = 0; i < 3; i++) {
      await writeHauls(1, from: 10 + i);
      expect(await verify(), broken(5, BreakReason.head), reason: 'lần $i');
    }
  });

  test('xóa mục giữa → ChainBroken(sequence)', () async {
    await writeHauls(3);
    await tamper(db, 'DELETE FROM ledger WHERE seq = 2');

    expect(await verify(), broken(3, BreakReason.sequence));
  });

  test('sửa cột không sửa body → ChainBroken(envelope)', () async {
    await writeHauls(2);
    for (final change in [
      'is_deleted = 1',
      "entity_id = 'h9'",
      'version = 7',
      "supersedes_id = 'x'",
    ]) {
      await tamper(db, 'UPDATE ledger SET $change WHERE seq = 2');
      expect(await verify(), broken(2, BreakReason.envelope), reason: change);
    }
  });

  test('cột ledger sai kiểu → ChainBroken(envelope), không ném', () async {
    await writeHauls(1);
    await tamper(db, "UPDATE ledger SET version = 'abc' WHERE seq = 1");

    expect(
      await verify(),
      isA<ChainBroken>().having(
        (b) => b.reason,
        'reason',
        BreakReason.envelope,
      ),
    );
  });

  test('sửa weight_g trong catch_item → ChainBroken(currentRow)', () async {
    await writeHauls(1);
    await writer.append(
      const Change(
        type: EntityType.catchItem,
        entityId: 'c1',
        tripId: 't1',
        patch: {'weight_g': 5000},
      ),
      testMeta(),
    );
    await db.customStatement('UPDATE catch_item SET weight_g = 9000');

    expect(await verify(), broken(2, BreakReason.currentRow));
  });

  test('thêm dòng mẻ giả, xóa dòng thật, dời dòng → currentRow', () async {
    await writeHauls(2);
    await db.customStatement(
      "INSERT INTO fishing_operation (id, trip_id) VALUES ('gia', 't1')",
    );
    expect(await verify(), broken(0, BreakReason.currentRow));

    await db.customStatement("DELETE FROM fishing_operation WHERE id = 'gia'");
    await db.customStatement("DELETE FROM fishing_operation WHERE id = 'h2'");
    expect(await verify(), broken(2, BreakReason.currentRow));
  });

  test('sửa thẳng rồi app ghi tiếp → vẫn chỉ ra được', () async {
    await writeHauls(1);
    await db.customStatement('UPDATE fishing_operation SET sequence_no = 8');

    await writer.append(haul({'notes': 'x'}), testMeta());

    expect(await verify(), broken(2, BreakReason.currentRow));
  });

  test('sửa nội dung file ảnh hoặc xóa file → ChainBroken(file)', () async {
    final sha = await files.put(utf8.encode('chữ ký'));
    final photo = await files.put(utf8.encode('ảnh'));
    await writer.append(
      const Change(
        type: EntityType.trip,
        entityId: 't1',
        tripId: 't1',
        patch: {'status': 'at_sea'},
      ),
      testMeta(),
    );
    await writer.append(
      Change(
        type: EntityType.trip,
        entityId: 't1',
        tripId: 't1',
        patch: {'master_signature_sha256': sha},
      ),
      testMeta(),
    );
    await writer.append(
      Change(
        type: EntityType.note,
        entityId: 'n1',
        tripId: 't1',
        patch: {
          'photo_sha256s': jsonEncode([photo]),
        },
      ),
      testMeta(),
    );
    expect(await verify(), isA<ChainOk>());

    final file = File(p.join(dir.path, photo));
    await file.writeAsString('khác');
    expect(await verify(), broken(3, BreakReason.file));

    await file.delete();
    expect(await verify(), broken(3, BreakReason.file));

    await File(p.join(dir.path, sha)).delete();
    expect(await verify(), broken(2, BreakReason.file));
  });

  test(
    'DirectoryFileStore: tên file là sha256, không đọc ra ngoài thư mục',
    () async {
      final sha = await files.put(utf8.encode('abc'));

      expect(
        sha,
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
      expect(await files.put(utf8.encode('abc')), sha);
      expect(await files.read(sha), utf8.encode('abc'));
      expect(await files.read('../$sha'), isNull);
      expect(dir.listSync(), hasLength(1));
    },
  );

  test(
    'đổi khóa → ChainUnverifiable, ghi tiếp bằng khóa mới vẫn vậy',
    () async {
      await writeHauls(2);
      keys.key = const [9];
      expect(await verify(), isA<ChainUnverifiable>());

      await writeHauls(1, from: 3);
      expect(await verify(), isA<ChainUnverifiable>());
    },
  );

  test('keyStore trả null hoặc ném → ChainUnverifiable', () async {
    await writeHauls(2);
    keys.key = null;
    expect(await verify(), isA<ChainUnverifiable>());
    keys.throws = true;
    expect(await verify(), isA<ChainUnverifiable>());
  });

  test(
    'keystore lỗi đúng một lần → ChainUnverifiable, không bao giờ Broken',
    () async {
      await writeHauls(1);
      keys.throws = true;
      await writeHauls(1, from: 2);
      keys.throws = false;
      expect(await verify(), isA<ChainUnverifiable>());

      await writeHauls(2, from: 3);
      expect(await verify(), isA<ChainUnverifiable>());
    },
  );

  test('khóa đúng nhưng đầu chuỗi bị xóa → ChainUnverifiable', () async {
    await writeHauls(2);
    await db.customStatement("DELETE FROM chain_head WHERE trip_id = 't1'");

    expect(await verify(), isA<ChainUnverifiable>());
  });

  test('mac giả → ChainBroken(head)', () async {
    await writeHauls(2);
    await db.customStatement("UPDATE chain_head SET mac = 'gia'");

    expect(await verify(), broken(2, BreakReason.head));
  });

  test('ghi mẻ trong lúc đang kiểm không bị báo can thiệp', () async {
    await writeHauls(3);

    for (var i = 4; i < 14; i++) {
      final pending = verify();
      await writeHauls(1, from: i);
      expect(await pending, isA<ChainOk>(), reason: 'lần $i');
    }
  });

  test('lỗi database không phải bằng chứng bị sửa: ném ra ngoài', () async {
    await writeHauls(1);
    await db.customStatement('ALTER TABLE ledger RENAME TO ledger_mat');

    await expectLater(verify(), throwsA(anything));
  });

  test('chain_head sai kiểu → ChainBroken(head), không ném', () async {
    await writeHauls(1);
    await db.customStatement("UPDATE chain_head SET seq = 'abc'");

    expect(
      await verify(),
      isA<ChainBroken>().having((b) => b.reason, 'reason', BreakReason.head),
    );
  });

  test('dòng giả mang trip_id lạ nhưng trỏ vào bản ghi của chuyến', () async {
    await writeHauls(1);
    for (final type in [EntityType.transshipment]) {
      await writer.append(
        Change(type: type, entityId: 'x1', tripId: 't1', patch: const {}),
        testMeta(),
      );
    }
    for (final (table, column, target) in [
      ('catch_item', 'operation_id', 'h1'),
      ('protected_species_event', 'operation_id', 'h1'),
      ('transshipment_item', 'transshipment_id', 'x1'),
    ]) {
      await db.customStatement(
        'INSERT INTO $table (id, trip_id, $column) '
        "VALUES ('gia', 'zzz', '$target')",
      );
      expect(await verify(), broken(0, BreakReason.currentRow), reason: table);
      await db.customStatement("DELETE FROM $table WHERE id = 'gia'");
    }
    await db.customStatement(
      "INSERT INTO trip (id, trip_id) VALUES ('t9', 'zzz')",
    );
    expect(await verifier.verify('t9'), isA<ChainBroken>());
  });

  test('một file không đọc được không che file khác bị mất', () async {
    final sha = await files.put(utf8.encode('một'));
    final gone = await files.put(utf8.encode('hai'));
    for (final (id, photo) in [('n1', sha), ('n2', gone)]) {
      await writer.append(
        Change(
          type: EntityType.note,
          entityId: id,
          tripId: 't1',
          patch: {
            'photo_sha256s': jsonEncode([photo]),
          },
        ),
        testMeta(),
      );
    }
    await File(p.join(dir.path, gone)).delete();
    final flaky = ChainVerifier(db, keys, _UnreadableStore(files, sha));

    expect(await flaky.verify('t1'), broken(2, BreakReason.file));
  });

  test(
    'put cùng nội dung song song không lỗi và không để lại file tạm',
    () async {
      final bytes = List.filled(100000, 7);

      final names = await Future.wait([
        for (var i = 0; i < 20; i++) files.put(bytes),
      ]);

      expect(names.toSet(), hasLength(1));
      expect(dir.listSync(), hasLength(1));
      expect(await files.read(names.first), bytes);
    },
  );

  test('chuyến khác bị sửa không ảnh hưởng chuyến này', () async {
    await writeHauls(2);
    await writer.append(haul({}, id: 'o1', tripId: 't2'), testMeta());
    await db.customStatement(
      "UPDATE fishing_operation SET notes = 'x' WHERE trip_id = 't2'",
    );

    expect(await verify(), isA<ChainOk>());
    expect(await verifier.verify('t2'), isA<ChainBroken>());
  });

  test('kho khóa treo → không xác minh được, không chờ mãi', () async {
    await LedgerWriter(
      db,
      FakeKeyStore(),
      IdSequence().call,
    ).append(haul({}), testMeta());
    final status = await ChainVerifier(
      db,
      _HangingKeyStore(),
      DirectoryFileStore(Directory.systemTemp),
    ).verify('t1').timeout(const Duration(seconds: 6));

    expect(status, isA<ChainUnverifiable>());
  });
}

class _UnreadableStore implements FileStore {
  _UnreadableStore(this._inner, this._broken);

  final FileStore _inner;
  final String _broken;

  @override
  Future<String> put(List<int> bytes) => _inner.put(bytes);

  @override
  Future<List<int>?> read(String sha256) async {
    if (sha256 == _broken) throw const FileSystemException('đĩa lỗi');
    return _inner.read(sha256);
  }
}

class _HangingKeyStore implements ChainKeyStore {
  @override
  Future<List<int>?> loadOrCreate() => Completer<List<int>?>().future;
}
