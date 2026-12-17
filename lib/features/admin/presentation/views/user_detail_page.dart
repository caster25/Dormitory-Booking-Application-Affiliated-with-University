import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/user_detail_vm.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class UserDetailsScreen extends BasePage<UserDetailViewModel> {
  final String userId; // user ที่ admin ต้องการแก้ไข

  const UserDetailsScreen({super.key, required this.userId});

  @override
  UserDetailViewModel createViewModel(BuildContext context) =>
      UserDetailViewModel(userId: userId);

  @override
  Widget buildContent(BuildContext context, UserDetailViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.adminUserDetails, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, __) =>
            Center(child: Text(context.l10n.userLoadFailed)),
        builder: (context) {
          final user = vm.user;
          if (!vm.exists || user == null) {
            return Center(child: Text(context.l10n.userNotFound));
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildDetailRow(context.l10n.labelName,
                    user['fullname'] ?? context.l10n.commonNoData),
                _buildDetailRow(context.l10n.labelEmail,
                    user['email'] ?? context.l10n.commonNoData),
                _buildDetailRow(context.l10n.labelPhone,
                    vm.phone ?? context.l10n.commonNoData),
                _buildDetailRow(context.l10n.labelRole,
                    user['role'] ?? context.l10n.commonNoData),
                _buildDetailRow(context.l10n.labelUsername,
                    user['username'] ?? context.l10n.commonNoData),
                const SizedBox(height: 20),
                if (vm.canEdit)
                  ElevatedButton(
                    onPressed: () => _showEditUserDialog(context, vm, user),
                    child: Text(context.l10n.profileEdit),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        children: [
          Text(
            '$label: ',
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(fontSize: 16),
            ),
          ),
        ],
      ),
    );
  }

  void _showEditUserDialog(
      BuildContext context, UserDetailViewModel vm, Map<String, dynamic> user) {
    final nameController = TextEditingController(text: user['fullname']);
    final phoneController = TextEditingController(text: vm.phone);
    final usernameController = TextEditingController(text: user['username']);
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(l10n.adminEditUser),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: usernameController,
                decoration: InputDecoration(labelText: l10n.labelUsername),
              ),
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: l10n.labelName),
              ),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(labelText: l10n.labelPhone),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () async {
                try {
                  await vm.updateUser(
                    fullname: nameController.text,
                    phone: phoneController.text,
                    username: usernameController.text,
                  );
                  if (dialogContext.mounted) Navigator.of(dialogContext).pop();
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.adminUserUpdated)),
                  );
                } catch (error) {
                  messenger.showSnackBar(
                    SnackBar(content: Text(l10n.commonErrorWithDetail(error))),
                  );
                }
              },
              child: Text(l10n.commonSave),
            ),
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(l10n.commonCancel),
            ),
          ],
        );
      },
    ).whenComplete(() {
      nameController.dispose();
      phoneController.dispose();
      usernameController.dispose();
    });
  }
}
