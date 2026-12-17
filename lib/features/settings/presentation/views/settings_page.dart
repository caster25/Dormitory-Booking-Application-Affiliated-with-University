import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/profile/presentation/views/account_info_page.dart';
import 'package:dorm_app/features/settings/presentation/views/about_page.dart';
import 'package:dorm_app/features/settings/presentation/views/language_page.dart';
import 'package:dorm_app/features/settings/presentation/views/theme_page.dart';
import 'package:flutter/material.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    void open(Widget page) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));

    return Scaffold(
      appBar: buildAppBar(title: l10n.settingsTitle, context: context),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            MenuItem(
              icon: Icons.account_circle_outlined,
              text: l10n.accountInfoTitle,
              onTap: () => open(const AccountInfoScreen()),
            ),
            MenuItem(
              icon: Icons.language_outlined,
              text: l10n.settingsLanguage,
              onTap: () => open(const LanguageScreen()),
            ),
            MenuItem(
              icon: Icons.info_outline,
              text: l10n.aboutTitle,
              onTap: () => open(const AboutUsScreen()),
            ),
            MenuItem(
              icon: Icons.brightness_4_rounded,
              text: l10n.settingsTheme,
              onTap: () => open(const SettingsScreenTheme()),
            ),
          ],
        ),
      ),
    );
  }
}

class MenuItem extends StatelessWidget {
  const MenuItem({
    super.key,
    required this.icon,
    required this.text,
    this.onTap,
  });

  final IconData icon;
  final String text;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Row(
          children: [
            Icon(icon, color: Colors.grey),
            const SizedBox(width: 16),
            Text(text, style: const TextStyle(fontSize: 16)),
          ],
        ),
      ),
    );
  }
}
