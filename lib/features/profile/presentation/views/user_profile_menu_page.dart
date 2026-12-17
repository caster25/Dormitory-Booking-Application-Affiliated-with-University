import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/features/booking/presentation/views/book_dorm_page.dart';
import 'package:dorm_app/features/booking/presentation/views/my_dorm_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/favorite_dorms_page.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:dorm_app/features/profile/presentation/widgets/profile_menu.dart';
import 'package:dorm_app/features/settings/presentation/views/settings_page.dart';
import 'package:dorm_app/features/settings/presentation/views/submit_issue_page.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends BasePage<ProfileViewModel> {
  const ProfileScreen({super.key});

  @override
  ProfileViewModel createViewModel(BuildContext context) => ProfileViewModel();

  @override
  Widget buildContent(BuildContext context, ProfileViewModel vm) {
    final l10n = context.l10n;
    return ProfileMenu(
      vm: vm,
      items: [
        ProfileMenuItem(l10n.menuMyDormDetails, Icons.info_outline,
            (uid) => DormitoryDetailsScreen(userId: uid)),
        ProfileMenuItem(l10n.menuMyDorm, Icons.domain_add_rounded,
            (uid) => BookDorm(userId: uid)),
        ProfileMenuItem(
            l10n.favoritesTitle, Icons.favorite_border, (_) => const LikeScreen()),
        ProfileMenuItem(
            l10n.settingsTitle, Icons.settings, (_) => const SettingsScreen()),
        ProfileMenuItem(l10n.menuReportIssue, Icons.notifications_none,
            (_) => const SubmitIssueScreen()),
      ],
    );
  }
}
