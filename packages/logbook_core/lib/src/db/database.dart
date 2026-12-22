import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';

part 'database.g.dart';

@DriftDatabase(include: {'tables.drift'})
class LogbookDatabase extends _$LogbookDatabase {
  LogbookDatabase(super.e);

  factory LogbookDatabase.memory() => LogbookDatabase(NativeDatabase.memory());

  factory LogbookDatabase.file(File file) =>
      LogbookDatabase(NativeDatabase(file));

  @override
  int get schemaVersion => 1;

  @override
  MigrationStrategy get migration => MigrationStrategy(
        beforeOpen: (_) async {
          await customStatement('PRAGMA journal_mode = WAL');
          await customStatement('PRAGMA synchronous = FULL');
          // Không bật thì INSERT OR REPLACE xóa dòng cũ mà trigger xóa không chạy.
          await customStatement('PRAGMA recursive_triggers = ON');
        },
      );
}
