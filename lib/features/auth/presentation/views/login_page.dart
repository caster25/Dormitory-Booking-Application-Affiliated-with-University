import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/button_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/auth/presentation/viewmodels/login_vm.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class LoginScreen extends BasePage<LoginViewModel> {
  const LoginScreen({super.key});

  @override
  LoginViewModel createViewModel(BuildContext context) => LoginViewModel();

  Future<void> _showErrorDialog(BuildContext context, LoginViewModel vm, String message,
      {bool showRegisterButton = false,
      bool showResetPasswordButton = false}) async {
    return showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          title: Text(
            context.l10n.commonError,
            style: GoogleFonts.prompt(),
          ),
          content: Text(
            message,
            style: GoogleFonts.prompt(),
          ),
          actions: <Widget>[
            if (showResetPasswordButton)
              TextButton(
                child: Text(
                  context.l10n.resetPassword,
                  style: GoogleFonts.prompt(),
                ),
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  _resetPassword(context, vm);
                },
              ),
            if (showRegisterButton)
              TextButton(
                child: Text(
                  context.l10n.register,
                  style: GoogleFonts.prompt(),
                ),
                onPressed: () {
                  Navigator.of(dialogContext).pop();
                  context.push(AppRoutes.registerUser);
                },
              ),
            TextButton(
              child: Text(
                context.l10n.commonOk,
                style: GoogleFonts.prompt(),
              ),
              onPressed: () {
                Navigator.of(dialogContext).pop();
              },
            ),
          ],
        );
      },
    );
  }

  Future<void> _login(BuildContext context, LoginViewModel vm) async {
    if (!vm.formKey.currentState!.validate()) return;
    try {
      final route = await vm.login();
      if (context.mounted) context.go(route);
    } on LoginException catch (e) {
      if (context.mounted) {
        final l10n = context.l10n;
        _showErrorDialog(
          context,
          vm,
          switch (e.reason) {
            LoginError.invalidCredentials => l10n.loginInvalidCredentials,
            LoginError.tooManyRequests => l10n.authTooManyRequests,
            LoginError.noRole => l10n.loginNoRole,
            LoginError.noRoute => l10n.loginNoRoute,
            LoginError.other => l10n.loginFailed(e.detail ?? ''),
          },
          showResetPasswordButton: e.reason == LoginError.invalidCredentials,
        );
      }
    } catch (e) {
      if (context.mounted) {
        _showErrorDialog(context, vm, context.l10n.commonErrorWithDetail(e));
      }
    }
  }

  Future<void> _resetPassword(BuildContext context, LoginViewModel vm) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    final email = vm.emailController.text.trim();

    if (email.isEmpty) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.emailRequired)),
      );
      return;
    }

    try {
      await vm.resetPassword(email);
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.resetPasswordSent)),
      );
    } catch (e) {
      messenger.showSnackBar(
        SnackBar(content: Text(l10n.commonErrorWithDetail(e))),
      );
    }
  }

  @override
  Widget buildContent(BuildContext context, LoginViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: '', context: context),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: vm.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.all(20),
                  child: Center(
                    child: Column(
                      children: [
                        TextWidget.buildText(
                            text: context.l10n.loginTitle,
                            fontSize: 30,
                            isBold: true)
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 15),
                TextWidget.buildText(text: context.l10n.labelEmail , fontSize: 20, isBold: true),
                TextFormField(
                  controller: vm.emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: InputDecoration(
                    hintText: context.l10n.emailHint,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.emailRequired;
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return context.l10n.emailInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 15),
                TextWidget.buildText(text: context.l10n.labelPassword , fontSize: 20, isBold: true),
                TextFormField(
                  controller: vm.passwordController,
                  obscureText: vm.isObscure,
                  decoration: InputDecoration(
                    hintText: context.l10n.passwordHint,
                    filled: true,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon: Icon(
                        vm.isObscure
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                      onPressed: vm.toggleObscure,
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.passwordRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                ButtonWidget(
                  label: context.l10n.loginTitle,
                  onPressed: () {
                    if (!vm.isBusy) _login(context, vm);
                  },
                  backgroundColor: Colors.white,
                  fontcolor: Colors.black,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
