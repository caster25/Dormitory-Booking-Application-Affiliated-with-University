import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/button_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:dorm_app/features/profile/presentation/views/edit_profile_page.dart';
import 'package:dorm_app/features/profile/presentation/widgets/profile_info_row.dart';
import 'package:flutter/material.dart';

class ProfileInfoPage extends BasePage<ProfileViewModel> {
  const ProfileInfoPage({super.key, required this.isOwner});

  final bool isOwner;

  @override
  ProfileViewModel createViewModel(BuildContext context) => ProfileViewModel();

  @override
  Widget buildContent(BuildContext context, ProfileViewModel vm) {
    final l10n = context.l10n;
    final userId = vm.userId;
    return Scaffold(
      appBar: buildAppBar(
        title: isOwner ? l10n.navProfile : '',
        context: context,
      ),
      body: userId == null
          ? Center(child: Text(l10n.commonLoginRequired))
          : ViewStateBuilder(
              viewModel: vm,
              builder: (context) {
                final profile = vm.profile;
                final avatarUrl = vm.avatarUrl;
                return SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 52,
                        backgroundImage:
                            avatarUrl != null ? NetworkImage(avatarUrl) : null,
                        child: avatarUrl == null
                            ? const Icon(Icons.person, size: 52)
                            : null,
                      ),
                      const SizedBox(height: 16),
                      TextWidget.buildText(
                        text: profile?.username ?? l10n.profileNoUsername,
                        fontSize: 20,
                      ),
                      const SizedBox(height: 16),
                      ProfileInfoRow(
                        icon: Icons.person,
                        text: profile?.fullname ?? l10n.commonNoData,
                      ),
                      ProfileInfoRow(
                        icon: Icons.phone,
                        text: profile?.numphone ?? l10n.profileNoPhone,
                      ),
                      const SizedBox(height: 32),
                      CustomButton(
                        label: l10n.profileEdit,
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => EditProfilePage(userId: userId),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
