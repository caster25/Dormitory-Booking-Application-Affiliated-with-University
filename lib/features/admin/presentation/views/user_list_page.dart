import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/user_list_vm.dart';
import 'package:dorm_app/features/admin/presentation/widgets/admin_user_card.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class UserListScreen extends BasePage<UserListViewModel> {
  const UserListScreen({super.key});

  @override
  UserListViewModel createViewModel(BuildContext context) =>
      UserListViewModel(role: 'user');

  Future<void> _deleteUser(
      BuildContext context, UserListViewModel vm, String userId) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    try {
      await vm.deleteUser(userId);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.adminUserDeleted)),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.adminUserDeleteError(e))),
      );
    }
  }

  // Function to show confirmation dialog before deleting a user
  Future<void> _showDeleteConfirmationDialog(
      BuildContext context, UserListViewModel vm, String userId) {
    return showDialog<void>(
      context: context,
      barrierDismissible: false, // Prevent dismissing by tapping outside
      builder: (dialogContext) {
        return AlertDialog(
          title: Text(context.l10n.adminDeleteUserTitle),
          content: Text(context.l10n.adminDeleteUserMessage),
          actions: <Widget>[
            TextButton(
              child: Text(context.l10n.commonCancel),
              onPressed: () {
                Navigator.of(dialogContext).pop(); // Close the dialog
              },
            ),
            TextButton(
              child: Text(context.l10n.commonDelete),
              onPressed: () {
                _deleteUser(context, vm, userId); // Call delete function
                Navigator.of(dialogContext).pop(); // Close the dialog
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget buildContent(BuildContext context, UserListViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.adminUserList, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, __) =>
            Center(child: Text(context.l10n.commonLoadError)),
        builder: (context) {
          if (vm.users.isEmpty) {
            return Center(child: Text(context.l10n.adminNoUsers));
          }
          return ListView.builder(
            itemCount: vm.users.length,
            itemBuilder: (context, index) {
              final user = vm.users[index];
              return AdminUserCard(
                user: user,
                trailing: IconButton(
                  icon: const Icon(Icons.delete),
                  onPressed: () =>
                      _showDeleteConfirmationDialog(context, vm, user.id),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
