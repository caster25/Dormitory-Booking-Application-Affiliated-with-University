import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/auth/domain/entities/user_role.dart';
import 'package:dorm_app/features/auth/presentation/viewmodels/register_vm.dart';
import 'package:dorm_app/features/auth/presentation/views/terms_and_conditions_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class RegisterPage extends BasePage<RegisterViewModel> {
  const RegisterPage({super.key, required this.role});

  final UserRole role;

  @override
  RegisterViewModel createViewModel(BuildContext context) =>
      RegisterViewModel(role: role);

  Future<void> _register(BuildContext context, RegisterViewModel vm) async {
    final messenger = ScaffoldMessenger.of(context);
    final l10n = context.l10n;
    if (!vm.validate()) {
      messenger.showSnackBar(
        SnackBar(
            content: TextWidget.buildText(text: context.l10n.registerCheckForm)),
      );
      return;
    }

    final bool? acceptTerms = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const TermsAndConditionsScreen(),
      ),
    );

    if (acceptTerms != true) {
      messenger.showSnackBar(
        SnackBar(
            content: TextWidget.buildText(
                text: l10n.registerAcceptTerms)),
      );
      return;
    }

    try {
      await vm.register();
      if (context.mounted) context.go(AppRoutes.login);
    } on FirebaseAuthException catch (e) {
      if (context.mounted) {
        _showErrorDialog(
            context,
            e.code == 'email-already-in-use'
                ? context.l10n.emailInUse
                : context.l10n.commonErrorWithDetail(e.message ?? e.code));
      }
    } catch (e) {
      if (context.mounted) _showErrorDialog(context, context.l10n.commonErrorWithDetail(e));
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: TextWidget.buildText(text: context.l10n.commonError),
          content: TextWidget.buildText(text: message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: TextWidget.buildText(text: context.l10n.commonOk),
            ),
          ],
        );
      },
    );
  }

  InputDecoration _buildInputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      labelStyle: const TextStyle(fontSize: 18),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(10),
        borderSide: const BorderSide(color: Colors.blue, width: 2),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
    );
  }

  @override
  Widget buildContent(BuildContext context, RegisterViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: '', context: context),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: vm.formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Column(
                      children: [
                        TextWidget.buildText(
                            text: context.l10n.registerTitle, fontSize: 38, isBold: true),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: vm.emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _buildInputDecoration(context.l10n.labelEmail),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.emailRequired;
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return context.l10n.emailFormatInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                TextFormField(
                  controller: vm.usernameController,
                  decoration: _buildInputDecoration(context.l10n.labelUsername),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.usernameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: vm.fullnameController,
                  decoration: _buildInputDecoration(context.l10n.profileFullname),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.fullnameRequired;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: vm.numphoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _buildInputDecoration(context.l10n.labelPhone),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return context.l10n.phoneRequired;
                    }
                    if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                      return context.l10n.phoneInvalid;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: vm.passwordController,
                  obscureText:
                      !vm.isPasswordVisible,
                  decoration: _buildInputDecoration(context.l10n.labelPassword).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        vm.isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: vm.togglePasswordVisible,
                    ),
                  ),
                  validator: context.l10n.passwordError,
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: vm.confirmPasswordController,
                  obscureText:
                      !vm.isConfirmPasswordVisible,
                  decoration: _buildInputDecoration(context.l10n.labelConfirmPassword).copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        vm.isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: vm.toggleConfirmPasswordVisible,
                    ),
                  ),
                  validator: (value) {
                    if (value != vm.passwordController.text) {
                      return context.l10n.passwordMismatch;
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: vm.isBusy ? null : () => _register(context, vm),
                    child:
                        Text(context.l10n.registerButton, style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(height: 15),
                Center(
                  child: TextButton(
                    onPressed: () {
                      context.push(AppRoutes.login);
                    },
                    child: Text(
                      context.l10n.registerHaveAccount,
                      style: TextStyle(fontSize: 16, color: Colors.blue),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
