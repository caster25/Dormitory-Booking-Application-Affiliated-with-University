import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/button_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/auth/presentation/viewmodels/welcome_vm.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:dorm_app/core/config/env.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:flutter/foundation.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class IndexScreen extends BasePage<WelcomeViewModel> {
  const IndexScreen({super.key});

  @override
  WelcomeViewModel createViewModel(BuildContext context) => WelcomeViewModel();

  @override
  Widget buildContent(BuildContext context, WelcomeViewModel vm) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity, // กำหนดความสูงเต็มจอ
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
                'assets/images/dorm/back.png'), // Replace with your image path
            fit: BoxFit.fill, // Ensures the image covers the entire container
          ),
        ),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const CircleAvatar(
                radius: 80,
                backgroundImage: AssetImage('assets/images/dorm/1 (1).jpg'),
              ),
              const SizedBox(height: 20),
              TextWidget.buildText(
                text: "AccommoEase",
                fontSize: 30.0,
                isBold: true,
                color: ColorsApp.primary01,
              ),
              const SizedBox(height: 40),
              ButtonWidget(
                label: context.l10n.loginTitle,
                onPressed: () {
                  context.push(AppRoutes.login);
                },
                backgroundColor: Colors.purple,
                fontcolor: Colors.white,
              ),
              const SizedBox(height: 20),
              ButtonWidget(
                label: context.l10n.register,
                onPressed: () {
                  context.push(AppRoutes.chooseRole);
                },
                backgroundColor: Colors.purple,
                fontcolor: Colors.white,
              ),
              if (kDebugMode && Env.hasTestUser)
                _TestLoginButton(
                  vm: vm,
                  label: 'testuser',
                  email: Env.testUserEmail,
                  password: Env.testUserPassword,
                  route: AppRoutes.userHome,
                ),
              if (kDebugMode && Env.hasTestOwner)
                _TestLoginButton(
                  vm: vm,
                  label: 'testowner',
                  email: Env.testOwnerEmail,
                  password: Env.testOwnerPassword,
                  route: AppRoutes.ownerHome,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TestLoginButton extends StatelessWidget {
  const _TestLoginButton({
    required this.vm,
    required this.label,
    required this.email,
    required this.password,
    required this.route,
  });

  final WelcomeViewModel vm;
  final String label;
  final String email;
  final String password;
  final String route;

  Future<void> _login(BuildContext context) async {
    try {
      await vm.testLogin(email: email, password: password);
      if (context.mounted) context.go(route);
    } on FirebaseAuthException catch (e) {
      if (!context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.l10n.loginFailed(e.message ?? e.code))),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 30),
      child: SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: vm.isBusy ? null : () => _login(context),
          child: Text(label),
        ),
      ),
    );
  }
}
