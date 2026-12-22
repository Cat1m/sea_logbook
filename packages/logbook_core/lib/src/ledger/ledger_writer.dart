import 'dart:convert';

import 'package:drift/drift.dart';

import 'package:logbook_core/src/db/database.dart';
import 'package:logbook_core/src/ledger/canonical_json.dart';
import 'package:logbook_core/src/ledger/chain_key_store.dart';
import 'package:logbook_core/src/ledger/entry.dart';
import 'package:logbook_core/src/ledger/hash_chain.dart';

class LedgerWriter {
  LedgerWriter(this._db, this._keys, this._newId);

  final LogbookDatabase _db;
  final ChainKeyStore _keys;
  final String Function() _newId;

  Future<LedgerEntry> append(Change change, Meta meta) async {
    // Gọi ngoài transaction: kho khóa của máy có thể chậm và không nên giữ khóa DB.
    final key = await _loadKey();
    return _db.transaction(() => _append(change, meta, key));
  }

  Future<List<int>?> _loadKey() async {
    try {
      return await _keys.loadOrCreate();
    } catch (_) {
      // Không được để mất một lần Lưu; kiểm chuỗi sẽ báo "không xác minh được".
      return null;
    }
  }

  Future<LedgerEntry> _append(Change change, Meta meta, List<int>? key) async {
    final table = _table(change.type);
    final columns = [for (final column in table.$columns) column.name];
    final patch = _checkPatch(change, columns);

    final previous =
        await (_db.select(_db.ledger)
              ..where((l) => l.tripId.equals(change.tripId))
              ..orderBy([(l) => OrderingTerm.desc(l.seq)])
              ..limit(1))
            .getSingleOrNull();
    final previousVersion =
        await (_db.select(_db.ledger)
              ..where(
                (l) =>
                    l.tripId.equals(change.tripId) &
                    l.entityType.equals(change.type.wire) &
                    l.entityId.equals(change.entityId),
              )
              ..orderBy([(l) => OrderingTerm.desc(l.version)])
              ..limit(1))
            .getSingleOrNull();

    final base = change.type.hasCurrentTable
        ? await _currentRow(table, change.entityId)
        : previousVersion == null
        ? null
        : ((jsonDecode(previousVersion.body) as Map)['record'] as Map)
              .cast<String, Object?>();
    final record = <String, Object?>{
      for (final column in columns) column: base?[column],
      ...patch,
      'id': change.entityId,
      if (change.type.hasCurrentTable) 'trip_id': change.tripId,
    };

    final entryId = _newId();
    final seq = (previous?.seq ?? 0) + 1;
    final version = (previousVersion?.version ?? 0) + 1;
    final prevHash = previous?.recordHash ?? chainSeed(change.tripId);
    final body = canonicalJson({
      'entry_id': entryId,
      'trip_id': change.tripId,
      'seq': seq,
      'entity_type': change.type.wire,
      'entity_id': change.entityId,
      'version': version,
      'supersedes_id': previousVersion?.entryId,
      'is_deleted': change.delete,
      'record': record,
      'meta': _clean(meta.toJson()),
    });
    final entry = LedgerEntry(
      entryId: entryId,
      tripId: change.tripId,
      seq: seq,
      entityType: change.type.wire,
      entityId: change.entityId,
      version: version,
      supersedesId: previousVersion?.entryId,
      isDeleted: change.delete ? 1 : 0,
      body: body,
      prevHash: prevHash,
      recordHash: recordHash(prevHash, body),
    );

    await _db.into(_db.ledger).insert(entry);
    if (change.type.hasCurrentTable) {
      await _project(table, record, delete: change.delete);
    }
    if (key != null) await _advanceHead(key, previous, entry);
    return entry;
  }

  TableInfo<Table, Object?> _table(EntityType type) =>
      _db.allTables.firstWhere((t) => t.actualTableName == type.table);

  Map<String, Object?> _checkPatch(Change change, List<String> columns) {
    for (final MapEntry(:key, :value) in change.patch.entries) {
      final fixed = key == 'id'
          ? change.entityId
          : key == 'trip_id'
          ? change.tripId
          : null;
      if (!columns.contains(key)) {
        throw ArgumentError.value(key, 'patch', 'cột không tồn tại');
      }
      if (value != null && value is! int && value is! String) {
        throw ArgumentError.value(value, key, 'chỉ nhận int, String, null');
      }
      if (fixed != null && value != fixed) {
        throw ArgumentError.value(value, key, 'không được đổi');
      }
    }
    return _clean(change.patch);
  }

  Future<Map<String, Object?>?> _currentRow(
    TableInfo<Table, Object?> table,
    String id,
  ) async {
    final row = await _db
        .customSelect(
          'SELECT * FROM "${table.actualTableName}" WHERE id = ?',
          variables: [Variable<String>(id)],
        )
        .getSingleOrNull();
    return row?.data;
  }

  Future<void> _project(
    TableInfo<Table, Object?> table,
    Map<String, Object?> record, {
    required bool delete,
  }) async {
    final name = table.actualTableName;
    if (delete) {
      await _db.customUpdate(
        'DELETE FROM "$name" WHERE id = ?',
        variables: [Variable<String>(record['id']! as String)],
        updates: {table},
        updateKind: UpdateKind.delete,
      );
      return;
    }
    final names = record.keys.map((c) => '"$c"').join(', ');
    final marks = List.filled(record.length, '?').join(', ');
    await _db.customInsert(
      'INSERT OR REPLACE INTO "$name" ($names) VALUES ($marks)',
      variables: [for (final value in record.values) Variable<Object>(value)],
      updates: {table},
    );
  }

  Future<void> _advanceHead(
    List<int> key,
    LedgerEntry? previous,
    LedgerEntry entry,
  ) async {
    final heads = await (_db.select(
      _db.chainHead,
    )..where((h) => h.tripId.equals(entry.tripId))).get();
    final mine = heads.where((h) => h.keyId == keyId(key)).firstOrNull;

    // Đầu chuỗi lệch hoặc tụt lại là bằng chứng; ghi đè sẽ xóa mất dấu vết.
    final advance = mine == null
        ? previous == null || heads.isNotEmpty
        : mine.seq == previous?.seq &&
              mine.hash == previous?.recordHash &&
              mine.mac == headMac(key, entry.tripId, mine.seq, mine.hash);
    if (!advance) return;

    await _db
        .into(_db.chainHead)
        .insertOnConflictUpdate(
          ChainHeadData(
            tripId: entry.tripId,
            keyId: keyId(key),
            seq: entry.seq,
            hash: entry.recordHash,
            mac: headMac(key, entry.tripId, entry.seq, entry.recordHash),
          ),
        );
  }

  /// SQLite đổi surrogate lẻ thành U+FFFD; đổi trước để bảng khớp với `body`.
  Map<String, Object?> _clean(Map<String, Object?> map) => {
    for (final MapEntry(:key, :value) in map.entries)
      key: switch (value) {
        String() => utf8.decode(utf8.encode(value)),
        List() => [
          for (final item in value)
            item is String ? utf8.decode(utf8.encode(item)) : item,
        ],
        Map() => _clean(value.cast<String, Object?>()),
        _ => value,
      },
  };
}
