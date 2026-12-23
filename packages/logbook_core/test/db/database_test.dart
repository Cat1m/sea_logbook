import 'dart:io';

import 'package:logbook_core/logbook_core.dart';
import 'package:path/path.dart' as p;
import 'package:test/test.dart';

void main() {
  test('mở file bật WAL và synchronous=FULL', () async {
    final dir = await Directory.systemTemp.createTemp('logbook_db');
    addTearDown(() => dir.delete(recursive: true));
    final db = LogbookDatabase.file(File(p.join(dir.path, 'a.sqlite')));
    addTearDown(db.close);

    Future<Object?> pragma(String name) async =>
        (await db.customSelect('PRAGMA $name').getSingle()).data.values.single;

    expect(await pragma('journal_mode'), 'wal');
    expect(await pragma('synchronous'), 2);
  });
}
