import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AuthGateViewModel extends BaseViewModel {
  AuthGateViewModel({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  User? _user;
  String? _role;
  int _request = 0;

  User? get user => _user;
  String? get role => _role;

  @override
  Future<void> onInit() async {
    setLoading(true);
    subscribe(_authService.authStateChanges(), _onUserChanged);
  }

  void _onUserChanged(User? user) {
    _user = user;
    _role = null;
    if (user != null) _loadRole(user.uid);
  }

  Future<void> _loadRole(String uid) async {
    final request = ++_request;
    final role = await load(() => _authService.getUserRole(uid));
    if (request == _request) {
      _role = role;
      notifyListeners();
    }
  }
}
