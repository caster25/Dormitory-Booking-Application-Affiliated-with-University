import 'dart:convert';

import 'package:crypto/crypto.dart';

abstract final class HashService {
  static String sha256Hex(String input) =>
      sha256.convert(utf8.encode(input)).toString();

  static String hmacSha256Hex(String input, List<int> key) =>
      Hmac(sha256, key).convert(utf8.encode(input)).toString();
}
