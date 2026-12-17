import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/notification/presentation/viewmodels/notification_vm.dart';
import 'package:dorm_app/features/notification/presentation/widgets/notification_list.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class NotificationOwnerScreen extends BasePage<NotificationViewModel> {
  const NotificationOwnerScreen({super.key, required this.user});

  final User user;

  @override
  NotificationViewModel createViewModel(BuildContext context) =>
      NotificationViewModel.owner(user.uid);

  @override
  Widget buildContent(BuildContext context, NotificationViewModel vm) =>
      NotificationListView(vm: vm);
}
