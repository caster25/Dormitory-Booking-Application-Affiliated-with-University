import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:dorm_app/features/admin/data/datasources/admin_user_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class UserDetailViewModel extends BaseViewModel {
  UserDetailViewModel({
    required this.userId,
    AdminUserRemoteDataSource? dataSource,
    FirebaseAuth? auth,
  })  : _dataSource = dataSource ?? AdminUserRemoteDataSource(),
        _auth = auth ?? FirebaseAuth.instance;

  final String userId;
  final AdminUserRemoteDataSource _dataSource;
  final FirebaseAuth _auth;

  Map<String, dynamic>? _user;
  bool _exists = true;

  Map<String, dynamic>? get user => _user;
  bool get exists => _exists;

  String? get phone => FieldCipher.instance
      .decrypt(_user?['numphone'], field: EncryptedFields.phone);

  bool get canEdit {
    final current = _auth.currentUser;
    return current != null && current.uid != userId;
  }

  @override
  Future<void> onInit() async {
    subscribe(_dataSource.watchUser(userId), (snapshot) {
      _exists = snapshot.exists;
      _user = snapshot.data();
    });
  }

  Future<void> updateUser({
    required String fullname,
    required String phone,
    required String username,
  }) {
    return runBusy(() => _dataSource.updateUser(
          userId,
          fullname: fullname,
          phone: phone,
          username: username,
        ));
  }
}
