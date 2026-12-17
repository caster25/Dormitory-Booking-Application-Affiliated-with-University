import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

enum LoginError { invalidCredentials, tooManyRequests, noRole, noRoute, other }

class LoginException implements Exception {
  const LoginException(this.reason, [this.detail]);
  final LoginError reason;
  final String? detail;

  @override
  String toString() => 'LoginException(${reason.name}, $detail)';
}

class LoginViewModel extends BaseViewModel {
  LoginViewModel({AuthService? authService})
      : _authService = authService ?? AuthService();

  final AuthService _authService;

  final formKey = GlobalKey<FormState>();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool _isObscure = true;
  bool get isObscure => _isObscure;

  void toggleObscure() {
    _isObscure = !_isObscure;
    notifyListeners();
  }

  Future<String> login() {
    return runBusy(() async {
      final User? user;
      try {
        user = await _authService.signIn(
          email: emailController.text.trim(),
          password: passwordController.text.trim(),
        );
      } on FirebaseAuthException catch (e) {
        throw switch (e.code) {
          'invalid-credential' ||
          'wrong-password' ||
          'user-not-found' ||
          'invalid-email' =>
            const LoginException(LoginError.invalidCredentials),
          'too-many-requests' =>
            const LoginException(LoginError.tooManyRequests),
          _ => LoginException(LoginError.other, e.message ?? e.code),
        };
      }

      final role = await _authService.getUserRole(user!.uid);
      if (role == null) throw const LoginException(LoginError.noRole);

      final route = AppRoutes.homeForRole(role);
      if (route == null) throw const LoginException(LoginError.noRoute);
      return route;
    });
  }

  Future<void> resetPassword(String email) =>
      _authService.sendPasswordResetEmail(email);

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }
}
