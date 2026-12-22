import 'dart:io';
import 'dart:math';

import 'package:crypto/crypto.dart';
import 'package:path/path.dart' as p;

abstract interface class FileStore {
  Future<String> put(List<int> bytes);
  Future<List<int>?> read(String sha256);
}

class DirectoryFileStore implements FileStore {
  DirectoryFileStore(this._dir);

  final Directory _dir;
  final _random = Random();
  static final _name = RegExp(r'^[0-9a-f]{64}$');

  @override
  Future<String> put(List<int> bytes) async {
    final name = sha256.convert(bytes).toString();
    if (await _holds(name)) return name;
    await _dir.create(recursive: true);
    // Ghi file tạm rồi đổi tên: tắt ngang không để lại ảnh nửa chừng. Tên tạm
    // riêng cho mỗi lần để hai lần lưu song song không ghi đè lên nhau.
    final temp = File(
      p.join(_dir.path, '$name.${_random.nextInt(1 << 32)}.tmp'),
    );
    await temp.writeAsBytes(bytes, flush: true);
    try {
      await temp.rename(p.join(_dir.path, name));
    } on FileSystemException {
      // Windows không cho đổi tên đè lên file đang mở; lần lưu kia đã xong.
      if (!await _holds(name)) rethrow;
      await temp.delete();
    }
    return name;
  }

  Future<bool> _holds(String name) async {
    try {
      final bytes = await read(name);
      return bytes != null && sha256.convert(bytes).toString() == name;
    } on FileSystemException {
      return false;
    }
  }

  @override
  Future<List<int>?> read(String sha256) async {
    if (!_name.hasMatch(sha256)) return null;
    final file = File(p.join(_dir.path, sha256));
    return await file.exists() ? file.readAsBytes() : null;
  }
}
