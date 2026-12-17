import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class EncryptionBadge extends StatelessWidget {
  const EncryptionBadge({super.key, required this.encrypted});

  final bool encrypted;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: encrypted
          ? context.l10n.chatEncryptedTooltip
          : context.l10n.chatNotEncryptedTooltip,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Icon(encrypted ? Icons.lock : Icons.lock_open, size: 20),
      ),
    );
  }
}
