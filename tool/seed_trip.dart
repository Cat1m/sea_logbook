import 'dart:convert';
import 'dart:io';

import 'package:logbook_core/logbook_core.dart';

const _usage =
    'dart run tool/seed_trip.dart --out demo.sqlite '
    '[--seed 42] [--days 15] [--skew 30] [--tamper]';

class _DemoKeyStore implements ChainKeyStore {
  @override
  Future<List<int>?> loadOrCreate() async => utf8.encode('sea-logbook-demo');
}

Future<void> main(List<String> args) async {
  final options = <String, String>{};
  var tamper = false;
  for (var i = 0; i < args.length; i++) {
    if (args[i] == '--tamper') {
      tamper = true;
    } else if (const {
          '--out',
          '--seed',
          '--days',
          '--skew',
        }.contains(args[i]) &&
        i + 1 < args.length &&
        !args[i + 1].startsWith('--')) {
      options[args[i]] = args[++i];
    } else {
      return _fail(_usage);
    }
  }
  final out = options['--out'];
  final seed = int.tryParse(options['--seed'] ?? '42');
  final days = int.tryParse(options['--days'] ?? '15');
  final skew = int.tryParse(options['--skew'] ?? '0');
  if (out == null || seed == null || days == null || days < 1 || skew == null) {
    return _fail(_usage);
  }
  if (FileSystemEntity.typeSync(out) != FileSystemEntityType.notFound) {
    return _fail('$out đã có; chọn tên khác hoặc xóa trước.');
  }

  final db = LogbookDatabase.file(File(out));
  final keys = _DemoKeyStore();
  final files = DirectoryFileStore(Directory('$out.files'));
  try {
    final trip = await generateDemoTrip(
      db,
      keys: keys,
      files: files,
      seed: seed,
      days: days,
      skewMinutes: skew,
      startMs: DateTime.utc(2026, 3, 1, 21).millisecondsSinceEpoch,
    );
    if (tamper) await tamperDemo(db, trip);

    final totals = await db
        .customSelect(
          'SELECT (SELECT COUNT(*) FROM fishing_operation) AS hauls, '
          '(SELECT SUM(weight_g) FROM catch_item) AS grams',
        )
        .getSingle();
    final status = await ChainVerifier(db, keys, files).verify(trip);
    stdout
      ..writeln('trip: $trip')
      ..writeln('hauls: ${totals.read<int>('hauls')}')
      ..writeln('catch: ${(totals.read<int>('grams') / 1000).round()} kg')
      ..writeln(switch (status) {
        ChainOk(:final entries) => 'chain: ok ($entries entries)',
        ChainUnverifiable() => 'chain: unverifiable',
        ChainBroken(:final seq) => 'chain: broken at seq $seq',
      });
  } finally {
    await db.close();
  }
}

void _fail(String message) {
  stderr.writeln(message);
  exitCode = 64;
}
