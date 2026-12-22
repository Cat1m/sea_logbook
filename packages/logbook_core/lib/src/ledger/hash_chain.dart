import 'dart:convert';

import 'package:crypto/crypto.dart';

String chainSeed(String tripId) => _sha256(tripId);

String recordHash(String prevHash, String body) => _sha256(prevHash + body);

String keyId(List<int> key) => sha256.convert(key).toString().substring(0, 16);

String headMac(List<int> key, String tripId, int seq, String hash) =>
    Hmac(sha256, key).convert(utf8.encode('$tripId|$seq|$hash')).toString();

String _sha256(String text) => sha256.convert(utf8.encode(text)).toString();
