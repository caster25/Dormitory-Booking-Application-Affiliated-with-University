import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/user_list_vm.dart';
import 'package:dorm_app/features/admin/presentation/widgets/admin_user_card.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class OwnerListScreen extends BasePage<UserListViewModel> {
  const OwnerListScreen({super.key});

  @override
  UserListViewModel createViewModel(BuildContext context) =>
      UserListViewModel(role: 'owner');

  @override
  Widget buildContent(BuildContext context, UserListViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.adminOwnerList, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        errorBuilder: (_, __) =>
            Center(child: Text(context.l10n.commonLoadError)),
        builder: (context) {
          if (vm.users.isEmpty) {
            return Center(child: Text(context.l10n.adminNoOwners));
          }
          return ListView.builder(
            itemCount: vm.users.length,
            itemBuilder: (context, index) =>
                AdminUserCard(user: vm.users[index]),
          );
        },
      ),
    );
  }
}
