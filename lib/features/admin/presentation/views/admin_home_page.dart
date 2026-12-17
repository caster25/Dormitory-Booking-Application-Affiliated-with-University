import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/admin_home_vm.dart';
import 'package:dorm_app/features/admin/presentation/views/owner_list_page.dart';
import 'package:dorm_app/features/admin/presentation/views/user_list_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AdminScreen extends BasePage<AdminHomeViewModel> {
  const AdminScreen({super.key});

  @override
  AdminHomeViewModel createViewModel(BuildContext context) =>
      AdminHomeViewModel();

  void _confirmLogout(BuildContext context, AdminHomeViewModel vm) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(context.l10n.logoutConfirmTitle),
        content: Text(context.l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.commonCancel),
          ),
          TextButton(
            onPressed: () async {
              await vm.signOut();
              if (context.mounted) context.go(AppRoutes.welcome);
            },
            child: Text(context.l10n.commonConfirm),
          ),
        ],
      ),
    );
  }

  @override
  Widget buildContent(BuildContext context, AdminHomeViewModel vm) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.l10n.adminSelectRole),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () => _confirmLogout(context, vm),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigate to User List
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const UserListScreen()),
                );
              },
              child: Text(context.l10n.adminUserList),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to Owner List
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const OwnerListScreen()),
                );
              },
              child: Text(context.l10n.adminOwnerList),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to Issue List
          context.push(AppRoutes.adminIssues);
        },
        backgroundColor: const Color.fromARGB(255, 240, 43, 138),
        child: const Icon(Icons.report), // Icon to represent reports
      ),
    );
  }
}
