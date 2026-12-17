import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:dorm_app/features/auth/domain/entities/user_role.dart';
import 'package:flutter/widgets.dart';

class RegisterViewModel extends BaseViewModel {
  RegisterViewModel({required this.role, AuthService? authService})
      : _authService = authService ?? AuthService();

  final UserRole role;
  final AuthService _authService;

  final formKey = GlobalKey<FormState>();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final usernameController = TextEditingController();
  final fullnameController = TextEditingController();
  final numphoneController = TextEditingController();
  final emailController = TextEditingController();

  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  bool get isPasswordVisible => _isPasswordVisible;
  bool get isConfirmPasswordVisible => _isConfirmPasswordVisible;

  void togglePasswordVisible() {
    _isPasswordVisible = !_isPasswordVisible;
    notifyListeners();
  }

  void toggleConfirmPasswordVisible() {
    _isConfirmPasswordVisible = !_isConfirmPasswordVisible;
    notifyListeners();
  }

  bool validate() => formKey.currentState!.validate();

  Future<void> register() {
    return runBusy(() async {
      await _authService.registerUser(
        email: emailController.text,
        password: passwordController.text,
        username: usernameController.text,
        fullname: fullnameController.text,
        numphone: numphoneController.text,
        role: role,
      );
      formKey.currentState?.reset();
      passwordController.clear();
      confirmPasswordController.clear();
    });
  }

  @override
  void dispose() {
    passwordController.dispose();
    confirmPasswordController.dispose();
    usernameController.dispose();
    fullnameController.dispose();
    numphoneController.dispose();
    emailController.dispose();
    super.dispose();
  }
}
