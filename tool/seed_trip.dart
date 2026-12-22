import 'dart:io';

import 'package:logbook_core/logbook_core.dart';

Future<void> main() async {
  final db = LogbookDatabase.memory();
  final row =
      await db.customSelect('SELECT sqlite_version() AS v').getSingle();
  stdout.writeln('SQLite ${row.read<String>('v')}');
  await db.close();
}
