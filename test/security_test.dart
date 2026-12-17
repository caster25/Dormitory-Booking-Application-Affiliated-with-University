import 'dart:convert';

import 'package:dorm_app/core/security/aes_gcm_box.dart';
import 'package:dorm_app/core/security/e2e_cipher.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:dorm_app/core/security/hash_service.dart';
import 'package:dorm_app/core/security/password_policy.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_encryption_session.dart';
import 'package:flutter_test/flutter_test.dart';

final _key = List<int>.generate(32, (i) => i);

void main() {
  group('HashService', () {
    test('sha256Hex matches the standard test vector', () {
      expect(
        HashService.sha256Hex('abc'),
        'ba7816bf8f01cfea414140de5dae2223b00361a396177a9cb410ff61f20015ad',
      );
    });

    test('hmac differs per key', () {
      expect(HashService.hmacSha256Hex('a', [1]),
          isNot(HashService.hmacSha256Hex('a', [2])));
    });
  });

  group('AesGcmBox', () {
    final box = AesGcmBox(_key);

    test('round trip', () {
      expect(
          box.decrypt(box.encrypt('สวัสดี 0812345678')), 'สวัสดี 0812345678');
    });

    test('random nonce: same input gives different ciphertext', () {
      expect(box.encrypt('x'), isNot(box.encrypt('x')));
    });

    test('wrong aad or tampered data is rejected', () {
      final ct = box.encrypt('secret', aad: 'a');
      expect(() => box.decrypt(ct, aad: 'b'), throwsA(anything));
      final bytes = base64Url.decode(ct)..[14] ^= 1;
      expect(() => box.decrypt(base64UrlEncode(bytes), aad: 'a'),
          throwsA(anything));
    });

    test('rejects keys that are not 32 bytes', () {
      expect(() => AesGcmBox([1, 2, 3]), throwsArgumentError);
    });
  });

  group('FieldCipher', () {
    final cipher = FieldCipher.fromBase64Key(base64.encode(_key));

    test('encrypts with prefix and decrypts back', () {
      final enc = cipher.encrypt('0812345678', field: 'numphone')!;
      expect(enc, startsWith(FieldCipher.prefix));
      expect(enc, isNot(contains('0812345678')));
      expect(cipher.decrypt(enc, field: 'numphone'), '0812345678');
    });

    test('legacy plaintext passes through', () {
      expect(cipher.decrypt('0812345678', field: 'numphone'), '0812345678');
      expect(cipher.decrypt(null, field: 'numphone'), isNull);
    });

    test('does not double-encrypt', () {
      final enc = cipher.encrypt('1', field: 'numphone');
      expect(cipher.encrypt(enc, field: 'numphone'), enc);
    });

    test('ciphertext moved to another field is unreadable', () {
      final enc = cipher.encrypt('1', field: 'numphone');
      expect(cipher.decrypt(enc, field: 'email'), FieldCipher.unreadable);
    });

    test('without a key: stores plaintext, hides encrypted values', () {
      final off = FieldCipher.fromBase64Key('');
      expect(off.encrypt('1', field: 'numphone'), '1');
      final enc = cipher.encrypt('1', field: 'numphone');
      expect(off.decrypt(enc, field: 'numphone'), FieldCipher.unreadable);
    });
  });

  group('E2E chat', () {
    test('both sides derive the same room key', () async {
      final a = await E2eCipher.generateKeyPair();
      final b = await E2eCipher.generateKeyPair();
      final boxA = await E2eCipher.deriveRoomBox(
          mySeed: a.seed, otherPublicKey: b.publicKey, roomId: 'room1');
      final boxB = await E2eCipher.deriveRoomBox(
          mySeed: b.seed, otherPublicKey: a.publicKey, roomId: 'room1');
      expect(boxB.decrypt(boxA.encrypt('hi')), 'hi');

      final otherRoom = await E2eCipher.deriveRoomBox(
          mySeed: b.seed, otherPublicKey: a.publicKey, roomId: 'room2');
      expect(() => otherRoom.decrypt(boxA.encrypt('hi')), throwsA(anything));
    });

    test('message stored in Firestore has no plaintext and peer can read it',
        () async {
      final user = await E2eCipher.generateKeyPair();
      final owner = await E2eCipher.generateKeyPair();
      final userSession = ChatEncryptionSession.forTesting(
        myUid: 'user',
        roomId: 'room',
        mySeed: user.seed,
        myPublicKey: user.publicKey,
        peerPublicKey: owner.publicKey,
      );
      final ownerSession = ChatEncryptionSession.forTesting(
        myUid: 'owner',
        roomId: 'room',
        mySeed: owner.seed,
        myPublicKey: owner.publicKey,
        peerPublicKey: user.publicKey,
      );

      final stored = {
        ...await userSession.encryptText('ห้องว่างไหมครับ'),
        'senderId': 'user',
      };
      expect(stored['text'], '');
      expect(jsonEncode(stored), isNot(contains('ห้องว่าง')));

      await ownerSession.prepare([stored]);
      await userSession.prepare([stored]);
      expect(ownerSession.displayText(stored), 'ห้องว่างไหมครับ');
      expect(userSession.displayText(stored), 'ห้องว่างไหมครับ');
    });

    test('legacy plaintext and foreign-device messages', () async {
      final me = await E2eCipher.generateKeyPair();
      final session = ChatEncryptionSession.forTesting(
        myUid: 'me',
        roomId: 'room',
        mySeed: me.seed,
        myPublicKey: me.publicKey,
      );
      expect(session.canEncrypt, isFalse);
      expect(session.displayText({'text': 'old', 'senderId': 'x'}), 'old');
      expect(
        session.displayText({
          'enc': ChatEncryptionSession.algorithm,
          'senderId': 'x',
          'recipientPub': 'someone-else',
          'senderPub': 'x',
          'ct': '',
        }),
        contains('อุปกรณ์เครื่องอื่น'),
      );
      expect(chatMessageText(null, {'enc': ChatEncryptionSession.algorithm}),
          contains('เข้ารหัส'));
    });
  });

  test('PasswordPolicy', () {
    expect(PasswordPolicy.validate(''), isNotNull);
    expect(PasswordPolicy.validate('1234567'), isNotNull);
    expect(PasswordPolicy.validate('12345678'), isNull);
  });
}
