import 'package:firebase_core/firebase_core.dart';

/// ค่าคอนฟิกที่อ่านจาก `.env` ตอน build ผ่าน
/// `flutter run --dart-define-from-file=.env`
///
/// ห้าม hardcode key/secret ลงในโค้ดโดยตรง ให้เพิ่มคีย์ใน `.env`
/// (ไฟล์นี้ถูก gitignore) และเพิ่มชื่อคีย์ใน `.env.example` ให้ทีมรู้
abstract final class Env {
  static const firebaseApiKey = String.fromEnvironment('FIREBASE_API_KEY');
  static const firebaseAppId = String.fromEnvironment('FIREBASE_APP_ID');
  static const firebaseMessagingSenderId =
      String.fromEnvironment('FIREBASE_MESSAGING_SENDER_ID');
  static const firebaseProjectId =
      String.fromEnvironment('FIREBASE_PROJECT_ID');
  static const firebaseStorageBucket =
      String.fromEnvironment('FIREBASE_STORAGE_BUCKET');

  // บัญชีทดสอบ (แสดงปุ่ม quick-login เฉพาะ debug build และเมื่อกำหนดค่าไว้เท่านั้น)
  static const testUserEmail = String.fromEnvironment('TEST_USER_EMAIL');
  static const testUserPassword = String.fromEnvironment('TEST_USER_PASSWORD');
  static const testOwnerEmail = String.fromEnvironment('TEST_OWNER_EMAIL');
  static const testOwnerPassword =
      String.fromEnvironment('TEST_OWNER_PASSWORD');

  static bool get hasTestUser =>
      testUserEmail.isNotEmpty && testUserPassword.isNotEmpty;
  static bool get hasTestOwner =>
      testOwnerEmail.isNotEmpty && testOwnerPassword.isNotEmpty;

  /// คืนค่า `null` ถ้าไม่ได้ตั้งค่าใน `.env` → ให้ Firebase ใช้ไฟล์ native
  /// (`android/app/google-services.json`) แทน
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
