import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/features/notification/presentation/views/owner_notification_page.dart';
import 'package:dorm_app/features/notification/presentation/views/user_notification_page.dart';
import 'package:flutter/material.dart';

// กำหนดสีและธีมเริ่มต้น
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
    title: getTitle(index, isOwner: isOwner),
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

String getTitle(int index, {required bool isOwner}) {
  const userTitles = ['หน้าแรก', 'หอพัก', '', 'ข้อมูลส่วนตัว'];
  const ownerTitles = ['หน้าแรก', 'รายการหอพัก', 'ข้อมูลส่วนตัว', ''];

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
  String title = 'เพิ่มหอพัก',
  Color backgroundColor = defaultBackgroundColor,
}) {
  return buildAppBar(
    title: title,
    context: context,
    backgroundColor: backgroundColor,
    actions: [
      IconButton(
        icon: const Icon(Icons.save),
        onPressed: () {
          showDialog(
            context: context,
            builder: (BuildContext context) {
              return AlertDialog(
                title: const Text('ยืนยันการเพิ่มข้อมูล'),
                content: const Text('คุณแน่ใจหรือไม่ว่าจะเพิ่มข้อมูลนี้?'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    child: const Text('ยกเลิก'),
                  ),
                  TextButton(
                    onPressed: () {
                      onSubmit();
                      Navigator.of(context).pop();
                    },
                    child: const Text('ยืนยัน'),
                  ),
                ],
              );
            },
          );
        },
      ),
    ],
  );
}
