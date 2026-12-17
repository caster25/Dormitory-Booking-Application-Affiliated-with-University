import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class HomeViewModel extends BaseViewModel {
  HomeViewModel({AuthService? authService, FirestoreServiceUser? userService})
      : _authService = authService ?? AuthService(),
        _users = userService ?? FirestoreServiceUser();

  final AuthService _authService;
  final FirestoreServiceUser _users;

  int index = 0;
  Map<String, dynamic>? userData;

  User? get currentUser => _authService.currentUser;

  String? get profilePictureUrl {
    final url = userData?['profilePictureURL'];
    return url is String && url.isNotEmpty && url != 'null' ? url : null;
  }

  @override
  Future<void> onInit() async {
    final uid = currentUser?.uid;
    if (uid == null) return;
    await load(() async {
      userData = (await _users.getUserData(uid)).data() as Map<String, dynamic>?;
    });
  }

  void selectTab(int value) {
    if (index == value) return;
    index = value;
    notifyListeners();
  }

  Future<void> signOut() => runBusy(_authService.signOut);
}
