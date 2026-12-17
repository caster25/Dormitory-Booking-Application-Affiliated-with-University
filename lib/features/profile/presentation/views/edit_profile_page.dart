import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/button_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/edit_profile_vm.dart';
import 'package:flutter/material.dart';

class EditProfilePage extends BasePage<EditProfileViewModel> {
  const EditProfilePage({super.key, required this.userId});

  final String userId;

  @override
  EditProfileViewModel createViewModel(BuildContext context) =>
      EditProfileViewModel(userId);

  @override
  Widget buildContent(BuildContext context, EditProfileViewModel vm) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.profileEditTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) {
          if (!vm.userFound) return Center(child: Text(l10n.userNotFound));
          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _field(l10n.profileUsername, l10n.profileUsername, vm.username),
                _field(l10n.profileFullname, l10n.profileFullnameHint,
                    vm.fullname),
                _field(l10n.labelPhone, l10n.profilePhoneHint, vm.phone,
                    keyboardType: TextInputType.phone),
                const SizedBox(height: 10),
                Center(
                  child: CustomButton(
                    label: l10n.commonSave,
                    onPressed: () {
                      if (!vm.isBusy) _confirm(context, vm);
                    },
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _field(String label, String hint, TextEditingController controller,
      {TextInputType? keyboardType}) {
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(10));
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextWidget.buildText(text: label, fontSize: 18),
          const SizedBox(height: 10),
          TextFormField(
            controller: controller,
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              border: border,
              focusedBorder: border.copyWith(
                  borderSide: const BorderSide(color: Colors.blue)),
              filled: true,
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _confirm(BuildContext context, EditProfileViewModel vm) async {
    final l10n = context.l10n;
    final issue = vm.validate();
    if (issue != null) {
      await _message(
        context,
        l10n.commonError,
        switch (issue) {
          EditProfileIssue.noChanges => l10n.dormEditNoChanges,
          EditProfileIssue.incomplete => l10n.profileIncomplete,
          EditProfileIssue.invalidPhone => l10n.profileInvalidPhone,
        },
      );
      return;
    }

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.profileSaveConfirmTitle),
        content: Text(l10n.profileSaveConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(l10n.commonYes),
          ),
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(l10n.commonNo),
          ),
        ],
      ),
    );
    if (confirmed != true || !context.mounted) return;

    try {
      await vm.save();
    } catch (e) {
      if (context.mounted) {
        await _message(context, l10n.commonError, l10n.commonErrorWithDetail(e));
      }
      return;
    }
    if (!context.mounted) return;
    await _message(context, l10n.commonSuccess, l10n.profileSaved);
    if (context.mounted) Navigator.pop(context);
  }

  Future<void> _message(BuildContext context, String title, String message) {
    return showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(title),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(context.l10n.commonOk),
          ),
        ],
      ),
    );
  }
}
