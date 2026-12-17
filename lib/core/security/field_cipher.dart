import 'dart:convert';

import 'package:dorm_app/core/config/env.dart';
import 'package:dorm_app/core/security/aes_gcm_box.dart';
import 'package:flutter/foundation.dart';

class FieldCipher {
  FieldCipher._(this._box);

  static const prefix = 'enc:v1:';
  static const unreadable = '••••••';

  final AesGcmBox? _box;

  static final FieldCipher instance = FieldCipher.fromBase64Key(
    Env.fieldEncryptionKey,
  );

  factory FieldCipher.fromBase64Key(String base64Key) {
    if (base64Key.isEmpty) {
      debugPrint('FieldCipher: ไม่ได้ตั้ง FIELD_ENCRYPTION_KEY → ไม่เข้ารหัส');
      return FieldCipher._(null);
    }
    return FieldCipher._(AesGcmBox(base64.decode(base64Key)));
  }

  bool get isEnabled => _box != null;

  String? encrypt(String? value, {required String field}) {
    if (value == null || value.isEmpty || _box == null) return value;
    if (value.startsWith(prefix)) return value;
    return '$prefix${_box.encrypt(value, aad: field)}';
  }

  String? decrypt(Object? value, {required String field}) {
    if (value == null) return null;
    final text = '$value';
    if (!text.startsWith(prefix)) return text;
    if (_box == null) return unreadable;
    try {
      return _box.decrypt(text.substring(prefix.length), aad: field);
    } catch (_) {
      return unreadable;
    }
  }
}

abstract final class EncryptedFields {
  static const phone = 'numphone';
}
