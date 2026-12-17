import 'package:flutter/material.dart';

class EncryptionBadge extends StatelessWidget {
  const EncryptionBadge({super.key, required this.encrypted});

  final bool encrypted;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: encrypted
          ? 'ข้อความถูกเข้ารหัสแบบ end-to-end'
          : 'ยังไม่เข้ารหัส (อีกฝั่งต้องอัปเดตแอปก่อน)',
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        child: Icon(encrypted ? Icons.lock : Icons.lock_open, size: 20),
      ),
    );
  }
}
