import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:cryptography/dart.dart';

class AesGcmBox {
  AesGcmBox(List<int> key) : _key = SecretKeyData(List.unmodifiable(key)) {
    if (key.length != 32) {
      throw ArgumentError.value(key.length, 'key', 'ต้องยาว 32 bytes');
    }
  }

  static final _algorithm = DartAesGcm.with256bits();
  static const _nonceLength = 12;
  static const _macLength = 16;

  final SecretKeyData _key;

  String encrypt(String plainText, {String aad = ''}) {
    final box = _algorithm.encryptSync(
      utf8.encode(plainText),
      secretKeyData: _key,
      aad: utf8.encode(aad),
    );
    return base64UrlEncode(box.concatenation());
  }

  String decrypt(String encoded, {String aad = ''}) {
    final box = SecretBox.fromConcatenation(
      base64Url.decode(encoded),
      nonceLength: _nonceLength,
      macLength: _macLength,
      copy: false,
    );
    final clear = _algorithm.decryptSync(
      box,
      secretKeyData: _key,
      aad: utf8.encode(aad),
    );
    return utf8.decode(clear);
  }
}
