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

  // Vector cố định: đổi cách mã hóa thì sổ cái cũ sẽ bị báo can thiệp oan.
  test('chữ Việt, emoji, ký tự điều khiển ra đúng byte qua mọi phiên bản', () {
    final body = canonicalJson({
      'B': 1,
      '_': 2,
      'a': 'Cá thu Đà Nẵng 🐟\u0001',
    });
    expect(body, r'{"B":1,"_":2,"a":"Cá thu Đà Nẵng 🐟\u0001"}');
    expect(
      recordHash(chainSeed('t1'), body),
      '2352a1a93dbdb65fb6bbcb941510cc34af9f1c252dd59d604befcded7157db2c',
    );
  });
}
