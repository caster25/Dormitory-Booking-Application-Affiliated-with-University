import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/admin/presentation/views/admin_home_page.dart';
import 'package:dorm_app/features/auth/presentation/viewmodels/auth_gate_vm.dart';
import 'package:dorm_app/features/auth/presentation/views/welcome_page.dart';
import 'package:dorm_app/features/home/presentation/views/owner_home_page.dart';
import 'package:dorm_app/features/home/presentation/views/user_home_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class LoginService extends BasePage<AuthGateViewModel> {
  const LoginService({super.key});

  @override
  AuthGateViewModel createViewModel(BuildContext context) =>
      AuthGateViewModel();

  @override
  Widget buildContent(BuildContext context, AuthGateViewModel vm) {
    return ViewStateBuilder(
      viewModel: vm,
      loading: const SplashScreen(),
      errorBuilder: (_, error) => Center(child: Text(context.l10n.commonErrorWithDetail(error))),
      builder: (context) {
        if (vm.user == null) return const IndexScreen();
        switch (vm.role) {
          case 'owner':
            return const Ownerhome();
          case 'user':
            return const Homepage();
          case 'admin':
            return const AdminScreen();
        }
        return const IndexScreen();
      },
    );
  }
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(height: 20),
            CircularProgressIndicator(),
          ],
        ),
      ),
    );
  }
}
