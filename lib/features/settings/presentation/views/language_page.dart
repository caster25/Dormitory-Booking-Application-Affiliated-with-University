import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/l10n/locale_provider.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/settings/presentation/viewmodels/language_vm.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class LanguageScreen extends BasePage<LanguageViewModel> {
  const LanguageScreen({super.key});

  @override
  LanguageViewModel createViewModel(BuildContext context) =>
      LanguageViewModel(context.read<LocaleProvider>());

  @override
  Widget buildContent(BuildContext context, LanguageViewModel vm) {
    final l10n = context.l10n;
    final options = <String?, String>{
      null: l10n.languageSystem,
      'th': l10n.languageThai,
      'en': l10n.languageEnglish,
    };
    return Scaffold(
      appBar: buildAppBar(title: l10n.languageTitle, context: context),
      body: RadioGroup<String?>(
        groupValue: vm.selectedCode,
        onChanged: vm.select,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final entry in options.entries)
              RadioListTile<String?>(
                value: entry.key,
                title: Text(entry.value),
              ),
          ],
        ),
      ),
    );
  }
}
