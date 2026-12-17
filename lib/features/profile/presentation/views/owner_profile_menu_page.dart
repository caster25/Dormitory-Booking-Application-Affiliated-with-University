import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/dormitory/presentation/views/owner_dormitories_page.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:dorm_app/features/profile/presentation/widgets/profile_menu.dart';
import 'package:dorm_app/features/settings/presentation/views/settings_page.dart';
import 'package:dorm_app/features/settings/presentation/views/submit_issue_page.dart';
import 'package:flutter/material.dart';

class Profileowner extends BasePage<ProfileViewModel> {
  const Profileowner({super.key});

  @override
  ProfileViewModel createViewModel(BuildContext context) => ProfileViewModel();

  @override
  Widget buildContent(BuildContext context, ProfileViewModel vm) {
    final l10n = context.l10n;
    return ProfileMenu(
      vm: vm,
      items: [
        ProfileMenuItem(l10n.dormDetailTitle, Icons.info_outline,
            (_) => const DormitoryListOwnerScreen()),
        ProfileMenuItem(
            l10n.settingsTitle, Icons.settings, (_) => const SettingsScreen()),
        ProfileMenuItem(l10n.menuReportIssue, Icons.notifications_none,
            (_) => const SubmitIssueScreen()),
      ],
    );
  }
}
