import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/button_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:dorm_app/features/profile/presentation/views/edit_profile_page.dart';
import 'package:dorm_app/features/profile/presentation/widgets/profile_info_row.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// หน้าข้อมูลส่วนตัว (รวมของเดิม UserScreen ของผู้ใช้ และ ProfileOwner ของเจ้าของหอ)
class ProfileInfoPage extends StatelessWidget {
  const ProfileInfoPage({super.key, required this.isOwner});

  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return ChangeNotifierProvider(
      create: (_) => ProfileViewModel(userId: user.uid),
      child: Scaffold(
        appBar: buildAppBar(
          title: isOwner ? 'ข้อมูลส่วนตัว' : '',
          context: context,
        ),
        body: Consumer<ProfileViewModel>(
          builder: (context, vm, _) {
            if (vm.isLoading) {
              return const Center(child: CircularProgressIndicator());
            }
            if (vm.error != null) {
              return Center(child: Text('เกิดข้อผิดพลาด: ${vm.error}'));
            }
            final profile = vm.profile;
            final avatarUrl = vm.avatarUrl;
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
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
                    text: profile?.username ?? 'ไม่มีชื่อผู้ใช้',
                    fontSize: 20,
                  ),
                  const SizedBox(height: 16),
                  ProfileInfoRow(
                    icon: Icons.person,
                    text: profile?.fullname ?? 'ไม่มีข้อมูล',
                  ),
                  ProfileInfoRow(
                    icon: Icons.phone,
                    text: profile?.numphone ?? 'ไม่มีเบอร์โทร',
                  ),
                  const SizedBox(height: 32),
                  CustomButton(
                    label: 'แก้ไขข้อมูล',
                    onPressed: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => EditProfilePage(userId: user.uid),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
