import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/account_info_vm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AccountInfoScreen extends BasePage<AccountInfoViewModel> {
  const AccountInfoScreen({super.key});

  @override
  AccountInfoViewModel createViewModel(BuildContext context) =>
      AccountInfoViewModel();

  @override
  Widget buildContent(BuildContext context, AccountInfoViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.accountInfoTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) {
          final profile = vm.profile;
          if (profile == null) return Center(child: Text(l10n.commonNoData));
          Widget item(String label, String? value) => Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  TextWidget.buildText(text: label),
                  Flexible(
                    child: TextWidget.buildText(
                        text: value ?? l10n.notSpecified,
                        textAlign: TextAlign.end),
                  ),
                ],
              );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                item(l10n.labelEmail, profile.email),
                item(l10n.labelPhone, profile.numphone),
                item(l10n.profileUsername, profile.username),
                item(l10n.profileFullname, profile.fullname),
                const Divider(height: 20, thickness: 1),
                const SizedBox(height: 16),
                ElevatedButton.icon(
                  onPressed: () => showDialog<void>(
                    context: context,
                    builder: (_) => const ChangePasswordDialog(),
                  ),
                  icon: const Icon(Icons.lock, size: 18),
                  label: TextWidget.buildText(text: l10n.changePassword),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(double.infinity, 50),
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

class ChangePasswordDialog extends BasePage<ChangePasswordViewModel> {
  const ChangePasswordDialog({super.key});

  @override
  ChangePasswordViewModel createViewModel(BuildContext context) =>
      ChangePasswordViewModel();

  @override
  Widget buildContent(BuildContext context, ChangePasswordViewModel vm) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.changePassword),
      content: Form(
        key: vm.formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: vm.current,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.passwordCurrent),
              validator: (v) => (v == null || v.isEmpty)
                  ? l10n.validateRequired(l10n.passwordCurrent)
                  : null,
            ),
            TextFormField(
              controller: vm.next,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.passwordNew),
              validator: (v) =>
                  l10n.passwordError(v) ??
                  (v == vm.current.text ? l10n.passwordSameAsOld : null),
            ),
            TextFormField(
              controller: vm.confirm,
              obscureText: true,
              decoration: InputDecoration(labelText: l10n.passwordConfirmNew),
              validator: (v) =>
                  v != vm.next.text ? l10n.passwordMismatch : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: vm.isBusy ? null : () => Navigator.of(context).pop(),
          child: Text(l10n.commonCancel),
        ),
        TextButton(
          onPressed: vm.isBusy ? null : () => _submit(context, vm),
          child: vm.isBusy
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : Text(l10n.changePassword),
        ),
      ],
    );
  }

  Future<void> _submit(BuildContext context, ChangePasswordViewModel vm) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      if (!await vm.submit()) return;
      navigator.pop();
      messenger.showSnackBar(SnackBar(content: Text(l10n.passwordChanged)));
    } on FirebaseAuthException catch (e) {
      final message = switch (e.code) {
        'wrong-password' || 'invalid-credential' => l10n.passwordWrongCurrent,
        'weak-password' => l10n.passwordWeak,
        'too-many-requests' => l10n.authTooManyRequests,
        _ => l10n.commonErrorWithDetail(e.message ?? e.code),
      };
      messenger.showSnackBar(SnackBar(content: Text(message)));
    }
  }
}
