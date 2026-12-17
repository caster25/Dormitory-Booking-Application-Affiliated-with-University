import 'dart:convert';

import 'package:cryptography/cryptography.dart';
import 'package:dorm_app/core/security/aes_gcm_box.dart';

abstract final class E2eCipher {
  static final _x25519 = X25519();
  static final _hkdf = Hkdf(hmac: Hmac.sha256(), outputLength: 32);
  static final _info = utf8.encode('accommoease-chat-v1');

  static Future<({List<int> seed, List<int> publicKey})>
      generateKeyPair() async {
    final keyPair = await _x25519.newKeyPair();
    final seed = await keyPair.extractPrivateKeyBytes();
    final publicKey = await keyPair.extractPublicKey();
    return (seed: seed, publicKey: publicKey.bytes);
  }

  static Future<List<int>> publicKeyFromSeed(List<int> seed) async {
    final keyPair = await _x25519.newKeyPairFromSeed(seed);
    return (await keyPair.extractPublicKey()).bytes;
  }

  static Future<AesGcmBox> deriveRoomBox({
    required List<int> mySeed,
    required List<int> otherPublicKey,
    required String roomId,
  }) async {
    final keyPair = await _x25519.newKeyPairFromSeed(mySeed);
    final shared = await _x25519.sharedSecretKey(
      keyPair: keyPair,
      remotePublicKey:
          SimplePublicKey(otherPublicKey, type: KeyPairType.x25519),
    );
    final roomKey = await _hkdf.deriveKey(
      secretKey: shared,
      nonce: utf8.encode(roomId),
      info: _info,
    );
    return AesGcmBox(roomKey.bytes);
  }
}
