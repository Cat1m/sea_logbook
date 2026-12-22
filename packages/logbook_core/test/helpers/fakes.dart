import 'package:logbook_core/logbook_core.dart';

class FakeKeyStore implements ChainKeyStore {
  FakeKeyStore([this.key = const [1, 2, 3]]);

  List<int>? key;
  bool throws = false;

  @override
  Future<List<int>?> loadOrCreate() async {
    if (throws) throw StateError('keystore hỏng');
    return key;
  }
}

class IdSequence {
  var _next = 0;

  String call() => 'e${++_next}';
}

Meta testMeta({
  int deviceMs = 1000,
  int? gpsMs,
  ClockMark? clock,
  List<String> flags = const [],
  String authorId = 'master-1',
}) => Meta(
  recordedAtDeviceMs: deviceMs,
  recordedAtGpsMs: gpsMs,
  tzOffsetMin: 420,
  deviceId: 'dev-1',
  authorId: authorId,
  clock: clock,
  flags: flags,
);

Change haul(
  Map<String, Object?> patch, {
  String id = 'h1',
  String tripId = 't1',
  bool delete = false,
}) => Change(
  type: EntityType.fishingOperation,
  entityId: id,
  tripId: tripId,
  patch: patch,
  delete: delete,
);

/// Sửa thẳng database như người có file: gỡ trigger rồi chạy [sql].
Future<void> tamper(LogbookDatabase db, String sql) async {
  await db.customStatement('DROP TRIGGER IF EXISTS ledger_no_update');
  await db.customStatement('DROP TRIGGER IF EXISTS ledger_no_delete');
  await db.customStatement(sql);
}
