abstract final class PasswordPolicy {
  static const minLength = 8;

  static String? validate(String? value) {
    if (value == null || value.isEmpty) return 'กรุณากรอกรหัสผ่าน';
    if (value.length < minLength) {
      return 'รหัสผ่านต้องมีความยาวอย่างน้อย $minLength ตัวอักษร';
    }
    return null;
  }
}
