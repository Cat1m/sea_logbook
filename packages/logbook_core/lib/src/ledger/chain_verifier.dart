import 'dart:convert';

import 'package:crypto/crypto.dart';
import 'package:drift/drift.dart';

import 'package:logbook_core/src/db/database.dart';
import 'package:logbook_core/src/ledger/chain_key_store.dart';
import 'package:logbook_core/src/ledger/entry.dart';
import 'package:logbook_core/src/ledger/file_store.dart';
import 'package:logbook_core/src/ledger/hash_chain.dart';
import 'package:logbook_core/src/ledger/ledger_writer.dart';

sealed class ChainStatus {
  const ChainStatus();
}

class ChainOk extends ChainStatus {
  const ChainOk(this.headHash, this.entries);

  final String headHash;
  final int entries;
}

/// Không thấy dấu hiệu bị sửa, nhưng không đủ căn cứ để xác nhận đầu chuỗi.
class ChainUnverifiable extends ChainStatus {
  const ChainUnverifiable(this.headHash, this.entries);

  final String headHash;
  final int entries;
}

class ChainBroken extends ChainStatus {
  const ChainBroken(this.seq, this.entryId, this.reason);

  /// 0 khi lỗi không gắn với mục nào, vd một dòng giả trong bảng.
  final int seq;
  final String? entryId;
  final BreakReason reason;

  @override
  String toString() => 'ChainBroken($seq, ${reason.name})';
}

enum BreakReason { sequence, link, hash, envelope, head, currentRow, file }

typedef _Entry = ({LedgerEntry row, Map<String, Object?> record});

class ChainVerifier {
  ChainVerifier(this._db, this._keys, this._files);

  final LogbookDatabase _db;
  final ChainKeyStore _keys;
  final FileStore _files;

  Future<ChainStatus> verify(String tripId) async {
    // Lấy khóa trước, rồi đọc mọi bảng trong một transaction: một lần ghi chen
    // giữa các truy vấn sẽ bị hiểu là sổ cái bị cắt.
    List<int>? key;
    try {
      key = await _keys.loadOrCreate().timeout(const Duration(seconds: 3));
    } catch (_) {
      key = null;
    }
    final (status, entries) = await _db.transaction(
      () => _checkDatabase(tripId, key),
    );
    if (status is ChainBroken) return status;
    return await _checkFiles(entries) ?? status;
  }

  Future<(ChainStatus, List<_Entry>)> _checkDatabase(
    String tripId,
    List<int>? key,
  ) async {
    const none = <_Entry>[];
    final List<LedgerEntry> rows;
    try {
      rows =
          await (_db.select(_db.ledger)
                ..where((l) => l.tripId.equals(tripId))
                ..orderBy([(l) => OrderingTerm.asc(l.seq)]))
              .get();
      // Chỉ lỗi giải mã cột mới là dấu hiệu bị sửa; lỗi database để ném ra.
    } on TypeError {
      return (const ChainBroken(0, null, BreakReason.envelope), none);
    } on FormatException {
      return (const ChainBroken(0, null, BreakReason.envelope), none);
    }

    final entries = <_Entry>[];
    var previousHash = chainSeed(tripId);
    for (final (index, row) in rows.indexed) {
      (ChainStatus, List<_Entry>) broken(BreakReason reason) =>
          (ChainBroken(row.seq, row.entryId, reason), none);
      if (row.seq != index + 1) return broken(BreakReason.sequence);
      if (row.prevHash != previousHash) return broken(BreakReason.link);
      if (recordHash(row.prevHash, row.body) != row.recordHash) {
        return broken(BreakReason.hash);
      }
      final body = _open(row);
      if (body == null) return broken(BreakReason.envelope);
      final flags = (body['meta']! as Map)['flags'];
      if (flags is List && flags.contains(projectionMismatch)) {
        return broken(BreakReason.currentRow);
      }
      entries.add((
        row: row,
        record: (body['record']! as Map).cast<String, Object?>(),
      ));
      previousHash = row.recordHash;
    }

    final (anchored, headBreak) = await _checkHead(tripId, rows, key);
    final found = headBreak ?? await _checkTables(tripId, entries);
    final status =
        found ??
        (anchored
            ? ChainOk(previousHash, rows.length)
            : ChainUnverifiable(previousHash, rows.length));
    return (status, entries);
  }

  /// Trả `body` đã giải mã nếu nó khớp các cột của mục, ngược lại null.
  Map<String, Object?>? _open(LedgerEntry row) {
    try {
      final body = (jsonDecode(row.body) as Map).cast<String, Object?>();
      final matches =
          body['entry_id'] == row.entryId &&
          body['trip_id'] == row.tripId &&
          body['seq'] == row.seq &&
          body['entity_type'] == row.entityType &&
          body['entity_id'] == row.entityId &&
          body['version'] == row.version &&
          body['supersedes_id'] == row.supersedesId &&
          (body['is_deleted']! as bool ? 1 : 0) == row.isDeleted &&
          body['record'] is Map &&
          body['meta'] is Map;
      return matches ? body : null;
    } on FormatException {
      return null;
    } on TypeError {
      return null;
    }
  }

  Future<(bool, ChainStatus?)> _checkHead(
    String tripId,
    List<LedgerEntry> rows,
    List<int>? key,
  ) async {
    final List<ChainHeadData> heads;
    try {
      heads = await (_db.select(
        _db.chainHead,
      )..where((h) => h.tripId.equals(tripId))).get();
    } on TypeError {
      return (false, const ChainBroken(0, null, BreakReason.head));
    } on FormatException {
      return (false, const ChainBroken(0, null, BreakReason.head));
    }
    if (rows.isEmpty && heads.isEmpty) return (true, null);

    final mine = key == null
        ? null
        : heads.where((h) => h.keyId == keyId(key)).firstOrNull;
    if (key == null || mine == null) return (false, null);

    final valid =
        mine.mac == headMac(key, tripId, mine.seq, mine.hash) &&
        mine.seq >= 1 &&
        mine.seq <= rows.length &&
        rows[mine.seq - 1].recordHash == mine.hash;
    if (!valid) {
      return (false, ChainBroken(mine.seq, null, BreakReason.head));
    }
    // Dòng của khóa khác hoặc đầu chuỗi tụt lại: có đoạn không được neo.
    return (mine.seq == rows.length && heads.length == 1, null);
  }

  Future<ChainStatus?> _checkTables(String tripId, List<_Entry> entries) async {
    final latest = <(String, String), _Entry>{
      for (final entry in entries)
        (entry.row.entityType, entry.row.entityId): entry,
    };
    final broken = <ChainBroken>[];
    for (final type in EntityType.values.where((t) => t.hasCurrentTable)) {
      final found = await _rowsOf(type, tripId, latest.keys);
      final actual = {for (final row in found) row.data['id']: row.data};
      for (final MapEntry(:key, value: entry) in latest.entries) {
        if (key.$1 != type.wire || entry.row.isDeleted == 1) continue;
        final row = actual.remove(key.$2);
        // Cột thêm sau này không có trong body cũ: null ở cả hai, không tính lệch.
        if (row == null || row.keys.any((c) => row[c] != entry.record[c])) {
          broken.add(
            ChainBroken(
              entry.row.seq,
              entry.row.entryId,
              BreakReason.currentRow,
            ),
          );
        }
      }
      if (actual.isNotEmpty) {
        broken.add(const ChainBroken(0, null, BreakReason.currentRow));
      }
    }
    // Lỗi chỉ ra được mục cụ thể đứng trước, theo thứ tự ghi.
    broken.sort((a, b) => _rank(a).compareTo(_rank(b)));
    return broken.firstOrNull;
  }

  /// Gồm cả dòng mang `trip_id` lạ nhưng trỏ vào bản ghi của chuyến này, vì
  /// màn hình và file xuất đọc chúng theo liên kết đó.
  Future<List<QueryRow>> _rowsOf(
    EntityType type,
    String tripId,
    Iterable<(String, String)> known,
  ) {
    final (column, parent) = switch (type) {
      EntityType.catchItem || EntityType.protectedSpeciesEvent => (
        'operation_id',
        EntityType.fishingOperation,
      ),
      EntityType.transshipmentItem => (
        'transshipment_id',
        EntityType.transshipment,
      ),
      EntityType.trip => ('id', null),
      _ => (null, null),
    };
    final links = [
      if (parent == null && column != null)
        tripId
      else
        for (final (wire, id) in known)
          if (wire == parent?.wire) id,
    ];
    final linked = column == null || links.isEmpty
        ? ''
        : ' OR "$column" IN (${List.filled(links.length, '?').join(', ')})';
    return _db
        .customSelect(
          'SELECT * FROM "${type.table}" WHERE trip_id = ?$linked',
          variables: [
            Variable<String>(tripId),
            if (linked.isNotEmpty)
              for (final id in links) Variable<String>(id),
          ],
        )
        .get();
  }

  int _rank(ChainBroken broken) => broken.seq == 0 ? 1 << 62 : broken.seq;

  Future<ChainStatus?> _checkFiles(List<_Entry> entries) async {
    final checked = <String>{};
    var unreadable = false;
    for (final (:row, :record) in entries) {
      for (final sha in _references(record)) {
        if (!checked.add(sha)) continue;
        final List<int>? bytes;
        try {
          bytes = await _files.read(sha);
        } catch (_) {
          // Lỗi đọc đĩa không phải bằng chứng bị sửa; các file còn lại vẫn kiểm.
          unreadable = true;
          continue;
        }
        if (bytes == null || sha256.convert(bytes).toString() != sha) {
          return ChainBroken(row.seq, row.entryId, BreakReason.file);
        }
      }
    }
    return unreadable
        ? ChainUnverifiable(entries.last.row.recordHash, entries.length)
        : null;
  }

  Iterable<String> _references(Map<String, Object?> record) sync* {
    for (final column in const [
      'master_signature_sha256',
      'receiver_signature_sha256',
    ]) {
      if (record[column] case final String sha) yield sha;
    }
    if (record['photo_sha256s'] case final String list) {
      try {
        yield* (jsonDecode(list) as List).whereType<String>();
      } on FormatException {
        return;
      } on TypeError {
        return;
      }
    }
  }
}
