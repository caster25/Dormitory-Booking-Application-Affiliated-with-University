// ignore_for_file: unused_field, library_private_types_in_public_api, use_build_context_synchronously

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/security/password_policy.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:dorm_app/core/security/field_cipher.dart';

class AccountInfoScreen extends StatefulWidget {
  const AccountInfoScreen({super.key});

  @override
  _AccountInfoScreenState createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  late Future<UserProfile> _userProfile;

  @override
  void initState() {
    super.initState();
    _userProfile = getUserProfile();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(title: 'ข้อมูลบัญชี', context: context),
      body: FutureBuilder<UserProfile>(
        future: _userProfile,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'));
          } else if (!snapshot.hasData) {
            return const Center(child: Text('ไม่พบข้อมูล'));
          } else {
            final userProfile = snapshot.data!;
            return Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildAccountInfoItem(
                      'อีเมล', userProfile.email ?? 'ไม่ระบุ'),
                  _buildAccountInfoItem(
                      'เบอร์โทร', userProfile.numphone ?? 'ไม่ระบุ'),
                  _buildAccountInfoItem(
                      'ชื่อบัญชี', userProfile.username ?? 'ไม่ระบุ'),
                  _buildAccountInfoItem(
                      'ชื่อ-นามสกุล', userProfile.fullname ?? 'ไม่ระบุ'),
                  const Divider(height: 20, thickness: 1),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    onPressed: () {
                      _showPasswordChangeDialog(context);
                    },
                    icon: const Icon(Icons.lock, size: 18),
                    label: TextWidget.buildText(text: 'เปลี่ยนรหัสผ่าน'),
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size(double.infinity, 50),
                    ),
                  ),
                ],
              ),
            );
          }
        },
      ),
    );
  }

  Widget _buildAccountInfoItem(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextWidget.buildText(
          text: label,
        ),
        TextWidget.buildText(
          text: value,
        ),
      ],
    );
  }

  Future<UserProfile> getUserProfile() async {
    final userId = FirebaseAuth.instance.currentUser?.uid;
    if (userId == null) {
      throw Exception('User not logged in');
    }

    final userDoc =
        await FirebaseFirestore.instance.collection('users').doc(userId).get();

    if (!userDoc.exists) {
      throw Exception('User profile not found');
    }

    final userData = userDoc.data()!;

    return UserProfile(
      email: userData['email'] ?? 'Unknown',
      numphone: FieldCipher.instance
              .decrypt(userData['numphone'], field: EncryptedFields.phone) ??
          'Unknown',
      username: userData['username'] ?? 'Unknown',
      fullname: userData['fullname'] ?? '',
    );
  }

  void _showPasswordChangeDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (_) => const _ChangePasswordDialog(),
    );
  }
}

class _ChangePasswordDialog extends StatefulWidget {
  const _ChangePasswordDialog();

  @override
  State<_ChangePasswordDialog> createState() => _ChangePasswordDialogState();
}

class _ChangePasswordDialogState extends State<_ChangePasswordDialog> {
  final _formKey = GlobalKey<FormState>();
  final _currentController = TextEditingController();
  final _newController = TextEditingController();
  final _confirmController = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _currentController.dispose();
    _newController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    final user = FirebaseAuth.instance.currentUser;
    final email = user?.email;
    if (user == null || email == null) return;

    setState(() => _saving = true);
    final messenger = ScaffoldMessenger.of(context);
    final navigator = Navigator.of(context);
    try {
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(
          email: email,
          password: _currentController.text,
        ),
      );
      await user.updatePassword(_newController.text);
      navigator.pop();
      messenger.showSnackBar(
        const SnackBar(content: Text('เปลี่ยนรหัสผ่านสำเร็จ')),
      );
    } on FirebaseAuthException catch (e) {
      final message = switch (e.code) {
        'wrong-password' || 'invalid-credential' => 'รหัสผ่านเดิมไม่ถูกต้อง',
        'weak-password' => 'รหัสผ่านใหม่คาดเดาง่ายเกินไป',
        'too-many-requests' => 'ลองผิดหลายครั้งเกินไป กรุณารอสักครู่',
        _ => 'เกิดข้อผิดพลาด: ${e.message}',
      };
      messenger.showSnackBar(SnackBar(content: Text(message)));
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: TextWidget.buildText(text: 'เปลี่ยนรหัสผ่าน'),
      content: Form(
        key: _formKey,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextFormField(
              controller: _currentController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'รหัสผ่านเดิม'),
              validator: (v) =>
                  (v == null || v.isEmpty) ? 'กรุณากรอกรหัสผ่านเดิม' : null,
            ),
            TextFormField(
              controller: _newController,
              obscureText: true,
              decoration: const InputDecoration(labelText: 'รหัสผ่านใหม่'),
              validator: (v) {
                final error = PasswordPolicy.validate(v);
                if (error != null) return error;
                if (v == _currentController.text) {
                  return 'รหัสผ่านใหม่ต้องไม่ซ้ำกับรหัสเดิม';
                }
                return null;
              },
            ),
            TextFormField(
              controller: _confirmController,
              obscureText: true,
              decoration:
                  const InputDecoration(labelText: 'ยืนยันรหัสผ่านใหม่'),
              validator: (v) =>
                  v != _newController.text ? 'รหัสผ่านไม่ตรงกัน' : null,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: _saving ? null : () => Navigator.of(context).pop(),
          child: const Text('ยกเลิก'),
        ),
        TextButton(
          onPressed: _saving ? null : _submit,
          child: _saving
              ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('เปลี่ยนรหัสผ่าน'),
        ),
      ],
    );
  }
}
