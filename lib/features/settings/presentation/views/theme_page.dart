import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/theme_provider.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class SettingsScreenTheme extends StatelessWidget {
  const SettingsScreenTheme({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = context.watch<ThemeProvider>();
    return Scaffold(
      appBar: buildAppBar(title: l10n.settingsTheme, context: context),
      body: Center(
        child: SwitchListTile(
          title: Text(l10n.themeDarkMode),
          value: theme.themeMode == ThemeMode.dark,
          onChanged: (_) => context.read<ThemeProvider>().toggleTheme(),
        ),
      ),
    );
  }
}
