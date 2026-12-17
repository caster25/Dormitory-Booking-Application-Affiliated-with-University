import 'dart:io';

import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:flutter/material.dart';

/// Avatar + names; tapping the avatar lets the user replace their photo.
class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.vm});

  final ProfileViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final avatarUrl = vm.avatarUrl;
    return GestureDetector(
      onTap: vm.isBusy ? null : () => _changePhoto(context),
      child: Row(
        children: [
          CircleAvatar(
            radius: 52,
            backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
            child: vm.isBusy
                ? const CircularProgressIndicator()
                : avatarUrl == null
                    ? const Icon(Icons.person, size: 52, color: Colors.white)
                    : null,
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                TextWidget.buildText(
                    text: vm.profile?.username ?? l10n.commonUnknownUser,
                    fontSize: 18,
                    isBold: true),
                TextWidget.buildText(
                    text: vm.profile?.fullname ?? l10n.profileNoFullname),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _changePhoto(BuildContext context) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final image = await vm.pickImage();
    if (image == null || !context.mounted) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.profilePhotoConfirmTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.file(File(image.path),
                height: 150, width: 150, fit: BoxFit.cover),
            const SizedBox(height: 10),
            Text(l10n.profilePhotoConfirmMessage),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonCancel),
          ),
          ElevatedButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.commonSave),
          ),
        ],
      ),
    );
    if (confirmed != true) return;

    try {
      await vm.changePhoto(image);
    } catch (e) {
      debugPrint('changePhoto: $e');
      messenger.showSnackBar(
          SnackBar(content: Text(l10n.profilePhotoUploadFailed)));
    }
  }
}
