// ignore_for_file: use_build_context_synchronously

import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/features/auth/domain/entities/user_role.dart';
import 'package:dorm_app/features/auth/presentation/views/terms_and_conditions_page.dart';
import 'package:dorm_app/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

/// หน้าสมัครสมาชิก (รวมของเดิม RegisterScreen ของผู้ใช้ และ RegisterownerScreen ของเจ้าของหอ)
class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key, required this.role});

  final UserRole role;

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formKey = GlobalKey<FormState>();
  final AuthService _authService = AuthService();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _fullnameController = TextEditingController();
  final TextEditingController _numphoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  void _register() async {
    if (_formKey.currentState!.validate()) {
      bool? acceptTerms = await Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => const TermsAndConditionsScreen(),
        ),
      );

      // ตรวจสอบว่าผู้ใช้ยอมรับเงื่อนไขหรือไม่
      if (acceptTerms == true) {
        try {
          await _authService.registerUser(
            email: _emailController.text,
            password: _passwordController.text,
            username: _usernameController.text,
            fullname: _fullnameController.text,
            numphone: _numphoneController.text,
            role: widget.role,
          );

          _formKey.currentState!.reset();
          _passwordController.clear();
          _confirmPasswordController.clear();
          context.go(AppRoutes.login);
        } on FirebaseAuthException catch (e) {
          _showErrorDialog(context, e.message ?? 'Error occurred');
        } catch (e) {
          _showErrorDialog(context, 'Error: $e');
        }
      } else {
        // ผู้ใช้ไม่ได้ยอมรับเงื่อนไข
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
              content: TextWidget.buildText(
                  text: 'คุณต้องยอมรับเงื่อนไขก่อนทำการลงทะเบียน')),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
            content: TextWidget.buildText(text: 'กรุณาตรวจสอบข้อมูลอีกครั้ง')),
      );
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          title: TextWidget.buildText(text: 'เกิดข้อผิดพลาด'),
          content: TextWidget.buildText(text: message),
          actions: <Widget>[
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: TextWidget.buildText(text: 'ตกลง'),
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
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(title: '', context: context),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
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
                            text: 'สร้างบัญชีใหม่', fontSize: 38, isBold: true),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: _buildInputDecoration('อีเมล'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกอีเมล';
                    }
                    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
                      return 'รูปแบบอีเมลไม่ถูกต้อง';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 30),
                TextFormField(
                  controller: _usernameController,
                  decoration: _buildInputDecoration('ชื่อผู้ใช้'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกชื่อผู้ใช้';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _fullnameController,
                  decoration: _buildInputDecoration('ชื่อ-นามสกุล'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกชื่อ-นามสกุล';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _numphoneController,
                  keyboardType: TextInputType.phone,
                  decoration: _buildInputDecoration('เบอร์โทร'),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกเบอร์โทร';
                    }
                    if (!RegExp(r'^\d{10}$').hasMatch(value)) {
                      return 'รูปแบบเบอร์โทรไม่ถูกต้อง';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _passwordController,
                  obscureText:
                      !_isPasswordVisible, // ใช้ flag เพื่อตรวจสอบว่าจะแสดงรหัสผ่านหรือไม่
                  decoration: _buildInputDecoration('รหัสผ่าน').copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isPasswordVisible =
                              !_isPasswordVisible; // สลับสถานะของการแสดงรหัสผ่าน
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'กรุณากรอกรหัสผ่าน';
                    }
                    if (value.length < 8) {
                      return 'รหัสผ่านต้องมีความยาวอย่างน้อย 8 ตัวอักษร';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                TextFormField(
                  controller: _confirmPasswordController,
                  obscureText:
                      !_isConfirmPasswordVisible, // ใช้ flag เพื่อตรวจสอบว่าจะแสดงรหัสผ่านหรือไม่
                  decoration: _buildInputDecoration('ยืนยันรหัสผ่าน').copyWith(
                    suffixIcon: IconButton(
                      icon: Icon(
                        _isConfirmPasswordVisible
                            ? Icons.visibility
                            : Icons.visibility_off,
                      ),
                      onPressed: () {
                        setState(() {
                          _isConfirmPasswordVisible =
                              !_isConfirmPasswordVisible; // สลับสถานะของการแสดงรหัสผ่าน
                        });
                      },
                    ),
                  ),
                  validator: (value) {
                    if (value != _passwordController.text) {
                      return 'รหัสผ่านไม่ตรงกัน';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 25),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: _register,
                    child:
                        const Text('ลงทะเบียน', style: TextStyle(fontSize: 20)),
                  ),
                ),
                const SizedBox(height: 15),
                Center(
                  child: TextButton(
                    onPressed: () {
                      context.push(AppRoutes.login);
                    },
                    child: const Text(
                      'มีบัญชีอยู่แล้ว? เข้าสู่ระบบ',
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
