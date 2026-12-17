import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/features/notification/presentation/views/owner_notification_page.dart';
import 'package:dorm_app/features/notification/presentation/views/user_notification_page.dart';
import 'package:flutter/material.dart';

const Color defaultBackgroundColor = ColorsApp.primary01;
const IconThemeData defaultIconTheme = IconThemeData(color: Colors.black);

AppBar buildAppBar({
  required String title,
  required BuildContext context,
  List<Widget>? actions,
  Color backgroundColor = defaultBackgroundColor,
  VoidCallback? onBackPressed,
}) {
  return AppBar(
    backgroundColor: backgroundColor,
    title: Text(title),
    iconTheme: defaultIconTheme,
    leading: onBackPressed != null
        ? IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: onBackPressed,
          )
        : null,
    actions: actions,
  );
}

AppBar getAppBar({
  required int index,
  required BuildContext context,
  required dynamic currentUser,
  required bool isOwner,
}) {
  return buildAppBar(
    title: getTitle(context, index, isOwner: isOwner),
    context: context,
    actions: [
      IconButton(
        icon: const Icon(Icons.notifications),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => isOwner
                  ? NotificationOwnerScreen(user: currentUser)
                  : NotificationUserScreen(user: currentUser),
            ),
          );
        },
      ),
    ],
  );
}

String getTitle(BuildContext context, int index, {required bool isOwner}) {
  final l10n = context.l10n;
  final userTitles = [l10n.navHome, l10n.navDormitories, '', l10n.navProfile];
  final ownerTitles = [l10n.navHome, l10n.navDormList, l10n.navProfile, ''];

  final titles = isOwner ? ownerTitles : userTitles;
  return titles[
      index >= 0 && index < titles.length ? index : titles.length - 1];
}

AppBar buildCustomAppBar({
  required String title,
  required BuildContext context,
  required VoidCallback onSave,
  Color backgroundColor = defaultBackgroundColor,
}) {
  return buildAppBar(
    title: title,
    context: context,
    backgroundColor: backgroundColor,
    actions: [
      IconButton(
        icon: const Icon(Icons.save),
        onPressed: onSave,
      ),
    ],
  );
}

AppBar buildAddDormitoryAppBar({
  required BuildContext context,
  required VoidCallback onSubmit,
  String? title,
  Color backgroundColor = defaultBackgroundColor,
}) {
  final l10n = context.l10n;
  return buildAppBar(
    title: title ?? l10n.dormAddTitle,
    context: context,
    backgroundColor: backgroundColor,
    actions: [
      IconButton(
        icon: const Icon(Icons.save),
        onPressed: () {
          showDialog(
            context: context,
            builder: (dialogContext) => AlertDialog(
              title: Text(l10n.dormAddConfirmTitle),
              content: Text(l10n.dormAddConfirmMessage),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(),
                  child: Text(l10n.commonCancel),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.of(dialogContext).pop();
                    onSubmit();
                  },
                  child: Text(l10n.commonConfirm),
                ),
              ],
            ),
          );
        },
      ),
    ],
  );
}
