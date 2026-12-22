import 'dart:convert';

import 'package:logbook_core/logbook_core.dart';
import 'package:test/test.dart';

const sha256Abc =
    'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad';

void main() {
  test('recordHash = SHA256(prevHash + body)', () {
    expect(recordHash('', 'abc'), sha256Abc);
    expect(recordHash('a', 'bc'), sha256Abc);
  });

  test('chainSeed = SHA256(tripId)', () {
    expect(chainSeed('abc'), sha256Abc);
  });

  test('keyId là 16 ký tự hex đầu của SHA256(khóa)', () {
    expect(keyId(utf8.encode('abc')), 'ba7816bf8f01cfea');
  });

  test('headMac là HMAC-SHA256 của tripId|seq|hash, đổi khi đổi bất kỳ thành phần nào', () {
    final key = utf8.encode('khoa');
    final mac = headMac(key, 't1', 1, 'h');
    expect(
      mac,
      'a360cb29739521b49bb0ed119997fef9dcc151424a586e68cea2735dcb1b8d63',
    );
    expect(headMac(key, 't1', 1, 'h'), mac);
    expect(headMac(key, 't2', 1, 'h'), isNot(mac));
    expect(headMac(key, 't1', 2, 'h'), isNot(mac));
    expect(headMac(key, 't1', 1, 'i'), isNot(mac));
    expect(headMac(utf8.encode('khac'), 't1', 1, 'h'), isNot(mac));
  });
}
