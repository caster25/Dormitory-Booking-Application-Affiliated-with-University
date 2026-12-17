import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class AboutUsScreen extends StatelessWidget {
  const AboutUsScreen({super.key});

  static const _primary = Color.fromARGB(255, 153, 85, 240);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final sections = [
      (l10n.aboutAppTitle, Icons.info, l10n.aboutAppBody),
      (l10n.aboutVisionTitle, Icons.crisis_alert, l10n.aboutVisionBody),
      (l10n.aboutFeaturesTitle, Icons.star, l10n.aboutFeaturesBody),
      (l10n.aboutTeamTitle, Icons.people, l10n.aboutTeamBody),
      (l10n.aboutContactTitle, Icons.contact_mail, l10n.aboutContactBody),
    ];
    return Scaffold(
      appBar: AppBar(
        backgroundColor: _primary,
        title: Text(l10n.aboutTitle),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final (title, icon, body) in sections) ...[
            Row(
              children: [
                Icon(icon, color: _primary),
                const SizedBox(width: 8),
                Text(title,
                    style: const TextStyle(
                        fontSize: 20, fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 8),
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10)),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Text(body, style: const TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ],
      ),
    );
  }
}
