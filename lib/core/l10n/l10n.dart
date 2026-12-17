import 'package:dorm_app/core/security/password_policy.dart';
import 'package:dorm_app/l10n/app_localizations.dart';
import 'package:flutter/widgets.dart';
import 'package:intl/intl.dart';

export 'package:dorm_app/l10n/app_localizations.dart';

extension L10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  String formatNumber(num? value) =>
      value == null ? '-' : NumberFormat('#,##0').format(value);

  /// Date + time in the current locale, e.g. 17/12/2026 14:05.
  String formatDateTime(DateTime? value) => value == null
      ? '-'
      : DateFormat.yMd(Localizations.localeOf(this).toString())
          .add_Hm()
          .format(value);
}

extension PasswordL10n on AppLocalizations {
  String? passwordError(String? value) => switch (PasswordPolicy.check(value)) {
        PasswordIssue.empty => passwordRequired,
        PasswordIssue.tooShort => passwordTooShort(PasswordPolicy.minLength),
        null => null,
      };
}
