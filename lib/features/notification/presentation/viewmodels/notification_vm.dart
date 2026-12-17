import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/notification/data/datasources/notification_remote_datasource.dart';

class NotificationViewModel extends BaseViewModel {
  NotificationViewModel.user(this.userId,
      {NotificationRemoteDataSource? dataSource})
      : isOwner = false,
        _dataSource = dataSource ?? NotificationRemoteDataSource();

  NotificationViewModel.owner(this.userId,
      {NotificationRemoteDataSource? dataSource})
      : isOwner = true,
        _dataSource = dataSource ?? NotificationRemoteDataSource();

  final String userId;
  final bool isOwner;
  final NotificationRemoteDataSource _dataSource;

  List<AppNotification> notifications = const [];

  @override
  Future<void> onInit() async {
    if (isOwner) {
      await load(() async {
        notifications = await _dataSource.getForOwner(userId);
      });
    } else {
      subscribe<List<AppNotification>>(
          _dataSource.watchForUser(userId), (list) => notifications = list);
    }
  }
}
