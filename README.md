# AccommoEase (dorm_app)

แอปจองหอพักสำหรับนักศึกษา: ผู้ใช้ค้นหาและจองหอพักได้ เจ้าของหอจัดการหอพักและผู้เช่าได้ ส่วนผู้ดูแลระบบดูรายชื่อผู้ใช้และปัญหาที่มีคนแจ้งเข้ามา

## เริ่มต้นใช้งาน

1. ติดตั้ง dependency

   ```bash
   flutter pub get
   ```

2. สร้างไฟล์ `.env` จากแม่แบบ แล้วใส่ค่าจริง (ขอค่าจากหัวหน้าทีม)

   ```bash
   cp .env.example .env
   ```

3. ดาวน์โหลด `google-services.json` จาก Firebase Console แล้ววางไว้ที่ `android/app/google-services.json`

4. รันแอป

   ```bash
   flutter run --dart-define-from-file=.env
   ```

   ใน VS Code กด F5 ได้เลย เพราะ `.vscode/launch.json` ใส่ argument นี้ให้แล้ว

> ไฟล์ `.env`, `google-services.json`, `local.properties`, keystore ทั้งหมดอยู่ใน `.gitignore` **ห้าม commit**
> ถ้าเพิ่ม key ใหม่ ให้เพิ่มชื่อคีย์ (เว้นค่าว่าง) ใน `.env.example` ด้วย

## Environment variables

| Key | ใช้ที่ |
| --- | --- |
| `FIREBASE_*` | `lib/core/config/env.dart` → `Firebase.initializeApp` (ถ้าเว้นว่าง Android จะใช้ `google-services.json` แทน) |
| `MAPS_API_KEY` | `android/app/build.gradle` → `AndroidManifest.xml` (`${MAPS_API_KEY}`) |
| `TEST_*` | ปุ่ม quick-login ในหน้า Welcome ซึ่งแสดงเฉพาะ debug build |

## โครงสร้างโปรเจค

```
lib/
├── main.dart                       # init Firebase + MaterialApp.router
├── core/
│   ├── config/env.dart             # อ่านค่าจาก .env (--dart-define-from-file)
│   ├── responsive/
│   │   ├── breakpoints.dart        # mobile < 600, tablet >= 600
│   │   └── adaptive_scaffold.dart  # Layout กลางสำหรับ Master-Detail
│   ├── router/app_router.dart      # GoRouter config + AppRoutes
│   ├── theme/                      # สี, ฟอนต์, ThemeProvider
│   └── widgets/                    # UI ที่ใช้ร่วมกันทั้งแอป (AppBar, ปุ่ม, ดูรูปเต็มจอ ฯลฯ)
└── features/
    ├── admin/          # ผู้ดูแลระบบ: รายชื่อผู้ใช้/เจ้าของหอ, ปัญหาที่แจ้งเข้ามา (Master-Detail)
    ├── auth/           # Welcome, Login, Register (user/owner), Terms, AuthGate
    ├── booking/        # จองหอ, รายการจอง, ผู้เช่า, หอของฉัน
    ├── chat/           # แชทผู้ใช้ ↔ เจ้าของหอ, แชทกลุ่ม
    ├── dormitory/      # ฟีด/ค้นหา/รายละเอียดหอ, เพิ่ม/แก้ไขหอ, โลเคชัน, รีวิว
    ├── home/           # หน้าหลัก (bottom nav + drawer) ของ user และ owner
    ├── notification/   # การแจ้งเตือน
    ├── profile/        # ข้อมูลส่วนตัว, แก้ไขโปรไฟล์, ข้อมูลบัญชี
    └── settings/       # ตั้งค่า, ธีม, ภาษา, เกี่ยวกับ, แจ้งปัญหา
```

แต่ละ feature แบ่ง layer แบบนี้ (สร้างเฉพาะโฟลเดอร์ที่ feature นั้นใช้จริง)

```
features/<feature>/
├── data/
│   ├── datasources/    # เรียก Firebase / API
│   ├── models/         # DTO (fromMap / toMap)
│   └── repositories/   # Repository Implementation
├── domain/
│   ├── entities/       # Pure Dart Model
│   └── repositories/   # Abstract Interface
└── presentation/
    ├── viewmodels/     # State + Controller (ChangeNotifier + provider)
    ├── views/          # หน้าจอ / pane
    └── widgets/        # UI ย่อยที่ใช้เฉพาะใน feature
```

ตัวอย่างที่ทำครบทุก layer อยู่ที่ `features/admin` (หน้าปัญหาที่แจ้งเข้ามา):
`IssueRemoteDataSource` → `IssueRepositoryImpl` → `IssueListViewModel` → `IssueMasterDetailPage`
ซึ่งบน tablet จะแสดง list กับ detail คู่กัน ส่วนบนมือถือ ถ้าแตะรายการจะเปิดหน้า detail แยก

ส่วนหน้าจออื่นที่ยังเรียก Firestore ตรงจาก view ให้ทยอยย้ายไปเป็น datasource/viewmodel ตามแบบเดียวกัน

## Navigation

- หน้าระดับบนใช้ GoRouter: `context.go(AppRoutes.userHome)` / `context.push(AppRoutes.login)`
- หน้าย่อยที่ต้องส่ง object ไปด้วย ยังใช้ `Navigator.push(MaterialPageRoute(...))` ได้ตามปกติ
- ถ้ายังไม่ได้ล็อกอินแล้วเปิดหน้าที่ต้องล็อกอิน ระบบจะ redirect ไป `/welcome`

## ความปลอดภัย (`lib/core/security/`)

| ข้อมูล | วิธีป้องกัน | หมายเหตุ |
| --- | --- | --- |
| รหัสผ่าน | ส่งตรงไป Firebase Auth ผ่าน HTTPS โดย Firebase hash ด้วย scrypt ฝั่ง server **ไม่ hash เองและไม่เก็บลง Firestore** | ถ้า hash เองฝั่งแอป ค่า hash จะกลายเป็นรหัสผ่านตัวใหม่ |
| เปลี่ยนรหัสผ่าน | ต้องยืนยันรหัสเดิม (reauthenticate) และผ่าน `PasswordPolicy` (≥ 8 ตัว) | |
| ข้อความแชท 1:1 | **E2E** ด้วย X25519 + HKDF + AES-256-GCM (`ChatEncryptionSession`) | server เห็นแค่ ciphertext / ถ้าอีกฝั่งยังไม่มี public key จะส่งแบบไม่เข้ารหัส (ดูได้จากไอคอนกุญแจ) / ถ้าลบแอปหรือเปลี่ยนเครื่อง จะอ่านข้อความเก่าไม่ได้ / แชทกลุ่มและรูปภาพยังไม่เข้ารหัส |
| private key ของแชท | `SecureStorage` (Android Keystore / iOS Keychain) | ปิด `allowBackup` ไว้ ไม่ให้ key ติดไปกับ backup |
| เบอร์โทร | AES-256-GCM ด้วย `FIELD_ENCRYPTION_KEY` (`FieldCipher`) | key อยู่ในแอป จึงกันได้แค่คนเปิดดู database ตรงๆ / ข้อมูลเก่าที่ยังเป็น plaintext อ่านได้ตามปกติ และจะถูกเข้ารหัสเมื่อมีการแก้ไข / **ถ้า key หาย ข้อมูลที่เข้ารหัสแล้วจะกู้คืนไม่ได้** |
| chatRoomId | SHA-256 (`HashService`) | ใช้สูตรเดิม ห้องแชทเก่าใช้ต่อได้ |
| ที่มาของ request | Firebase App Check (Play Integrity / App Attest) | ต้องตั้งค่าและกด Enforce ใน Console |
| สิทธิ์อ่าน/เขียนข้อมูล | `firestore.rules`, `storage.rules` | **ยังเป็นฉบับร่าง** ต้องทดสอบด้วย `firebase emulators:start` ก่อน `firebase deploy --only firestore:rules,storage` |

สร้าง `FIELD_ENCRYPTION_KEY` ใหม่: `dart run tool/generate_key.dart` (ทั้งทีมต้องใช้ key เดียวกัน)

### App Check

แอปจะเปิด App Check ตั้งแต่ตอนเริ่มทำงาน (`lib/core/security/app_check.dart`) และทุก request จะต้องมาจากแอปตัวจริงเท่านั้น

1. Firebase Console > App Check > ลงทะเบียนแอป Android ด้วย **Play Integrity** (ใส่ SHA-256 ของ signing key) และแอป iOS ด้วย **App Attest**
2. ตอนรัน debug ให้หาบรรทัด `debug secret` ใน log แล้วเอาไปเพิ่มที่ *Manage debug tokens*
3. รอให้กราฟ *Verified requests* ใน Console ขึ้นเกือบ 100% แล้วค่อยกด **Enforce** ของ Firestore และ Storage

### เงินและการจอง

- ราคา, ค่ามัดจำ, ค่าน้ำ/ไฟ แก้ได้เฉพาะเจ้าของหอ และ rules จะตรวจให้ว่าเป็นตัวเลขที่ไม่ติดลบและไม่เกินเพดาน
- การจองใช้ Firestore transaction (`updateDormitoryBooking`) ทำให้จองเกินจำนวนห้องไม่ได้ แม้หลายคนกดพร้อมกัน
- rules บังคับว่าผู้ใช้ทั่วไปเปลี่ยนจำนวนห้องว่างได้ทีละ 1 ห้อง และต้องเป็นการจอง/ยกเลิกของตัวเองเท่านั้น
- **ยังไม่มีการรับชำระเงินในแอป** ถ้าจะเพิ่ม ต้องทำผ่าน payment gateway และให้ server (Cloud Functions + webhook) เป็นคนยืนยันการชำระเงิน แอปห้ามเป็นคนกำหนดยอดเงินหรือตั้งสถานะ "ชำระแล้ว" เอง

### Build release

```bash
flutter build appbundle --release --obfuscate --split-debug-info=build/symbols --dart-define-from-file=.env
```

`--obfuscate` ทำให้แกะโค้ดยากขึ้นแต่ไม่ได้ซ่อน key ไว้ได้ ให้เก็บโฟลเดอร์ `build/symbols` ไว้ใช้แปลง stack trace ตอนแอป crash

## คำสั่งที่ใช้บ่อย

```bash
flutter analyze
flutter test
flutter build apk --dart-define-from-file=.env
```
