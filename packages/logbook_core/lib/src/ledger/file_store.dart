import 'dart:async';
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
  final _pending = <String, Future<String>>{};
  static final _name = RegExp(r'^[0-9a-f]{64}$');

  @override
  Future<String> put(List<int> bytes) {
    final name = sha256.convert(bytes).toString();
    // Thân khối, không dùng mũi tên: trả về future vừa gỡ ra sẽ tự chờ chính nó.
    return _pending[name] ??= _write(name, bytes).whenComplete(() {
      unawaited(_pending.remove(name));
    });
  }

  Future<String> _write(String name, List<int> bytes) async {
    if (await _holds(name)) return name;
    await _dir.create(recursive: true);
    // Ghi file tạm rồi đổi tên: tắt ngang không để lại ảnh nửa chừng.
    final temp = File(
      p.join(_dir.path, '$name.${_random.nextInt(1 << 32)}.tmp'),
    );
    await temp.writeAsBytes(bytes, flush: true);
    try {
      await temp.rename(p.join(_dir.path, name));
    } on FileSystemException {
      await temp.delete();
      // Một tiến trình khác có thể đã ghi xong cùng nội dung.
      if (!await _holds(name)) rethrow;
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
