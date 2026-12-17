import 'dart:convert';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/security/e2e_cipher.dart';
import 'package:dorm_app/core/security/secure_storage.dart';
import 'package:flutter/foundation.dart';

class ChatKeyStore {
  ChatKeyStore({SecureStorage? storage, FirebaseFirestore? firestore})
      : _storage = storage ?? SecureStorage(),
        _firestore = firestore ?? FirebaseFirestore.instance;

  static final ChatKeyStore instance = ChatKeyStore();
  static const publicKeyField = 'e2ePublicKey';

  final SecureStorage _storage;
  final FirebaseFirestore _firestore;
  final Map<String, Future<List<int>>> _ensuring = {};

  String _storageKey(String uid) => 'e2e.x25519.seed.$uid';

  Future<List<int>> ensureKeyPair(String uid) =>
      _ensuring[uid] ??= _ensureKeyPair(uid).whenComplete(
        () => _ensuring.remove(uid),
      );

  Future<List<int>> _ensureKeyPair(String uid) async {
    List<int> seed;
    List<int> publicKey;
    final stored = await _storage.read(_storageKey(uid));
    if (stored != null) {
      seed = base64.decode(stored);
      publicKey = await E2eCipher.publicKeyFromSeed(seed);
    } else {
      final pair = await E2eCipher.generateKeyPair();
      seed = pair.seed;
      publicKey = pair.publicKey;
      await _storage.write(_storageKey(uid), base64.encode(seed));
    }

    final encodedPublic = base64.encode(publicKey);
    final userRef = _firestore.collection('users').doc(uid);
    final current = (await userRef.get()).data()?[publicKeyField];
    if (current != encodedPublic) {
      await userRef.update({publicKeyField: encodedPublic});
    }
    return seed;
  }

  Future<void> warmUp(String uid) async {
    try {
      await ensureKeyPair(uid);
    } catch (e) {
      debugPrint('ChatKeyStore.warmUp failed: $e');
    }
  }

  Future<List<int>?> fetchPublicKey(String uid) async {
    if (uid.isEmpty) return null;
    final value = (await _firestore.collection('users').doc(uid).get())
        .data()?[publicKeyField];
    return value is String && value.isNotEmpty ? base64.decode(value) : null;
  }
}
