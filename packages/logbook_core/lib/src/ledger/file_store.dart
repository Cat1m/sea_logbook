import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

abstract interface class FileStore {
  Future<String> put(List<int> bytes);
  Future<List<int>?> read(String sha256);
}

class DirectoryFileStore implements FileStore {
  DirectoryFileStore(this._dir);

  final Directory _dir;
  static final _name = RegExp(r'^[0-9a-f]{64}$');

  @override
  Future<String> put(List<int> bytes) async {
    final name = sha256.convert(bytes).toString();
    await _dir.create(recursive: true);
    // Ghi file tạm rồi đổi tên: tắt ngang không để lại ảnh nửa chừng.
    final temp = File(p.join(_dir.path, '$name.tmp'));
    await temp.writeAsBytes(bytes, flush: true);
    await temp.rename(p.join(_dir.path, name));
    return name;
  }

  @override
  Future<List<int>?> read(String sha256) async {
    if (!_name.hasMatch(sha256)) return null;
    final file = File(p.join(_dir.path, sha256));
    return await file.exists() ? file.readAsBytes() : null;
  }
}
