import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/admin/data/datasources/admin_user_remote_datasource.dart';

class UserListViewModel extends BaseViewModel {
  UserListViewModel({required this.role, AdminUserRemoteDataSource? dataSource})
      : _dataSource = dataSource ?? AdminUserRemoteDataSource();

  final String role;
  final AdminUserRemoteDataSource _dataSource;

  List<QueryDocumentSnapshot<Map<String, dynamic>>> _users = const [];
  List<QueryDocumentSnapshot<Map<String, dynamic>>> get users => _users;

  @override
  Future<void> onInit() async {
    subscribe(_dataSource.watchByRole(role), (users) => _users = users);
  }

  Future<void> deleteUser(String userId) => _dataSource.deleteUser(userId);

  Future<void> blockUser(String userId) => _dataSource.blockUser(userId);

  static String? avatarUrl(Map<String, dynamic> user) {
    final url = user['profilePictureURL'];
    if (url is String && url.isNotEmpty && url != 'null') return url;
    return null;
  }
}
