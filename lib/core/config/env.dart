import 'package:firebase_core/firebase_core.dart';

abstract final class Env {
  static const firebaseApiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const firebaseAppId = String.fromEnvironment('FIREBASE_APP_ID');
  static const firebaseMessagingSenderId =
      String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
  static const firebaseProjectId =
      String.fromEnvironment('FIREBASE_PROJECT_ID');
  static const firebaseStorageBucket =
      String.fromEnvironment('FIREBASE_STORAGE_BUCKET');

  static const fieldEncryptionKey =
      String.fromEnvironment('FIELD_ENCRYPTION_KEY');

  static const recaptchaSiteKey = String.fromEnvironment('RECAPTCHA_SITE_KEY');

  static const testUserEmail = String.fromEnvironment('TEST_USER_EMAIL');
  static const testUserPassword = String.fromEnvironment('TEST_USER_PASSWORD');
  static const testOwnerEmail = String.fromEnvironment('TEST_OWNER_EMAIL');
  static const testOwnerPassword =
      String.fromEnvironment('TEST_OWNER_PASSWORD');

  static bool get hasTestUser =>
      testUserEmail.isNotEmpty && testUserPassword.isNotEmpty;
  static bool get hasTestOwner =>
      testOwnerEmail.isNotEmpty && testOwnerPassword.isNotEmpty;

  static FirebaseOptions? get firebaseOptions {
    if (firebaseApiKey.isEmpty || firebaseAppId.isEmpty) return null;
    return const FirebaseOptions(
      apiKey: firebaseApiKey,
      appId: firebaseAppId,
      messagingSenderId: firebaseMessagingSenderId,
      projectId: firebaseProjectId,
      storageBucket: firebaseStorageBucket,
    );
  }
}
