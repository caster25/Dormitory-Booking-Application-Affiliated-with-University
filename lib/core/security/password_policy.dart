enum PasswordIssue { empty, tooShort }

abstract final class PasswordPolicy {
  static const minLength = 8;

  static PasswordIssue? check(String? value) {
    if (value == null || value.isEmpty) return PasswordIssue.empty;
    if (value.length < minLength) return PasswordIssue.tooShort;
    return null;
  }

  /// Returns the issue name, or null when the password is acceptable.
  /// UI code should use `AppLocalizations.passwordError` for display text.
  static String? validate(String? value) => check(value)?.name;
}
