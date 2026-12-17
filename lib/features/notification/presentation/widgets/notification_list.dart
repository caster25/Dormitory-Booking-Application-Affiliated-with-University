import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/notification/data/datasources/notification_remote_datasource.dart';
import 'package:dorm_app/features/notification/presentation/viewmodels/notification_vm.dart';
import 'package:flutter/material.dart';

class NotificationListView extends StatelessWidget {
  const NotificationListView({super.key, required this.vm});

  final NotificationViewModel vm;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: buildAppBar(title: l10n.notificationsTitle, context: context),
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) {
          if (vm.notifications.isEmpty) {
            return Center(
                child: TextWidget.buildText(text: l10n.notificationsEmpty));
          }
          return ListView.builder(
            itemCount: vm.notifications.length,
            itemBuilder: (context, index) =>
                _NotificationCard(notification: vm.notifications[index]),
          );
        },
      ),
    );
  }
}

class _NotificationCard extends StatelessWidget {
  const _NotificationCard({required this.notification});

  final AppNotification notification;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final (title, positive) = switch (notification.kind) {
      NotificationKind.booking => (l10n.notificationNewBooking, true),
      NotificationKind.cancellation => (l10n.notificationCancellation, false),
      NotificationKind.confirmBooking => (l10n.notificationConfirmed, true),
      NotificationKind.rejectBooking => (l10n.notificationRejected, false),
    };
    Widget row(IconData icon, Color color, String text) => Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Row(
            children: [
              Icon(icon, color: color),
              const SizedBox(width: 10),
              Expanded(child: TextWidget.buildText(text: text)),
            ],
          ),
        );

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        elevation: 5,
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: positive ? ColorsApp.green : ColorsApp.red,
                ),
              ),
              const SizedBox(height: 5),
              row(Icons.home, ColorsApp.blue,
                  l10n.labelValue(l10n.navDormitories, notification.dormitoryName)),
              row(Icons.person, ColorsApp.green,
                  l10n.labelValue(l10n.labelUser, notification.userName)),
              row(Icons.access_time, ColorsApp.orange,
                  l10n.labelValue(l10n.labelTime, _timeAgo(context))),
            ],
          ),
        ),
      ),
    );
  }

  String _timeAgo(BuildContext context) {
    final l10n = context.l10n;
    final diff = DateTime.now().difference(notification.time);
    if (diff.inDays > 0) return l10n.timeDaysAgo(diff.inDays);
    if (diff.inHours > 0) return l10n.timeHoursAgo(diff.inHours);
    if (diff.inMinutes > 0) return l10n.timeMinutesAgo(diff.inMinutes);
    return l10n.timeJustNow;
  }
}
