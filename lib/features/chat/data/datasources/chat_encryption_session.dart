import 'dart:convert';

import 'package:dorm_app/core/security/aes_gcm_box.dart';
import 'package:dorm_app/core/security/e2e_cipher.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_key_store.dart';
import 'package:flutter/foundation.dart';

class ChatEncryptionSession {
  ChatEncryptionSession._({
    required this.myUid,
    required this.roomId,
    required List<int> mySeed,
    required String myPublicKey,
    required String? peerPublicKey,
  })  : _mySeed = mySeed,
        _myPublicKey = myPublicKey,
        _peerPublicKey = peerPublicKey;

  @visibleForTesting
  factory ChatEncryptionSession.forTesting({
    required String myUid,
    required String roomId,
    required List<int> mySeed,
    required List<int> myPublicKey,
    List<int>? peerPublicKey,
  }) =>
      ChatEncryptionSession._(
        myUid: myUid,
        roomId: roomId,
        mySeed: mySeed,
        myPublicKey: base64.encode(myPublicKey),
        peerPublicKey:
            peerPublicKey == null ? null : base64.encode(peerPublicKey),
      );

  static const algorithm = 'x25519-aesgcm-v1';

  final String myUid;
  final String roomId;
  final List<int> _mySeed;
  final String _myPublicKey;
  final String? _peerPublicKey;
  final Map<String, AesGcmBox> _boxes = {};

  static Future<ChatEncryptionSession?> open({
    required String myUid,
    required String peerUid,
    required String roomId,
    ChatKeyStore? keyStore,
  }) async {
    final store = keyStore ?? ChatKeyStore.instance;
    try {
      final seed = await store.ensureKeyPair(myUid);
      final myPublic = base64.encode(await E2eCipher.publicKeyFromSeed(seed));
      final peer = await store.fetchPublicKey(peerUid);
      return ChatEncryptionSession._(
        myUid: myUid,
        roomId: roomId,
        mySeed: seed,
        myPublicKey: myPublic,
        peerPublicKey: peer == null ? null : base64.encode(peer),
      );
    } catch (e) {
      debugPrint('ChatEncryptionSession.open failed: $e');
      return null;
    }
  }

  bool get canEncrypt => _peerPublicKey != null;

  Future<AesGcmBox> _boxFor(String otherPublicKey) async {
    final cached = _boxes[otherPublicKey];
    if (cached != null) return cached;
    final box = await E2eCipher.deriveRoomBox(
      mySeed: _mySeed,
      otherPublicKey: base64.decode(otherPublicKey),
      roomId: roomId,
    );
    return _boxes[otherPublicKey] = box;
  }

  Future<Map<String, dynamic>> encryptText(String text) async {
    final peer = _peerPublicKey;
    if (peer == null) return {'text': text};
    final box = await _boxFor(peer);
    return {
      'text': '',
      'enc': algorithm,
      'ct': box.encrypt(text, aad: roomId),
      'senderPub': _myPublicKey,
      'recipientPub': peer,
    };
  }

  Future<void> prepare(Iterable<Map<String, dynamic>> messages) async {
    for (final m in messages) {
      final other = _otherPublicKeyOf(m);
      if (other != null) await _boxFor(other);
    }
  }

  String? _otherPublicKeyOf(Map<String, dynamic> m) {
    if (m['enc'] != algorithm) return null;
    final isMine = m['senderId'] == myUid;
    final mineInMessage = isMine ? m['senderPub'] : m['recipientPub'];
    if (mineInMessage != _myPublicKey) return null;
    final other = isMine ? m['recipientPub'] : m['senderPub'];
    return other is String ? other : null;
  }

  String displayText(Map<String, dynamic> m,
      [LockedMessageLabels labels = LockedMessageLabels.thai]) {
    if (m['enc'] != algorithm) return '${m['text'] ?? ''}';
    final isMine = m['senderId'] == myUid;
    final mineInMessage = isMine ? m['senderPub'] : m['recipientPub'];
    if (mineInMessage != _myPublicKey) return '🔒 ${labels.otherDevice}';
    final box = _boxes[_otherPublicKeyOf(m)];
    if (box == null) return '🔒 ${labels.decrypting}';
    try {
      return box.decrypt('${m['ct']}', aad: roomId);
    } catch (_) {
      return '🔒 ${labels.failed}';
    }
  }
}

/// Placeholder texts shown instead of a message that cannot be read.
class LockedMessageLabels {
  const LockedMessageLabels({
    required this.otherDevice,
    required this.decrypting,
    required this.failed,
    required this.encrypted,
  });

  static const thai = LockedMessageLabels(
    otherDevice: 'ข้อความนี้เข้ารหัสไว้กับอุปกรณ์เครื่องอื่น',
    decrypting: 'กำลังถอดรหัส...',
    failed: 'ถอดรหัสไม่สำเร็จ',
    encrypted: 'ข้อความที่เข้ารหัส',
  );

  final String otherDevice;
  final String decrypting;
  final String failed;
  final String encrypted;
}

String chatMessageText(
    ChatEncryptionSession? session, Map<String, dynamic> message,
    [LockedMessageLabels labels = LockedMessageLabels.thai]) {
  if (session != null) return session.displayText(message, labels);
  if (message['enc'] == ChatEncryptionSession.algorithm) {
    return '🔒 ${labels.encrypted}';
  }
  return '${message['text'] ?? ''}';
}
