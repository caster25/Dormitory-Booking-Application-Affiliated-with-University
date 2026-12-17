import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';

class WelcomeViewModel extends BaseViewModel {
  WelcomeViewModel({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  Future<void> testLogin({required String email, required String password}) {
    return runBusy(
        () => _authService.signIn(email: email, password: password));
  }
}
