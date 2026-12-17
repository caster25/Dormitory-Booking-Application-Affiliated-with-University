import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/l10n/locale_provider.dart';
import 'package:flutter/widgets.dart';

class LanguageViewModel extends BaseViewModel {
  LanguageViewModel(this._localeProvider);

  final LocaleProvider _localeProvider;

  /// The language code the user picked, or null to follow the device.
  String? get selectedCode => _localeProvider.locale?.languageCode;

  List<Locale> get supportedLocales => LocaleProvider.supportedLocales;

  Future<void> select(String? languageCode) async {
    await _localeProvider
        .setLocale(languageCode == null ? null : Locale(languageCode));
    notifyListeners();
  }
}
