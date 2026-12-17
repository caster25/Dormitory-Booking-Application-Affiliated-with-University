// import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/admin/presentation/views/owner_list_page.dart';
import 'package:dorm_app/features/admin/presentation/views/user_list_page.dart';
import 'package:flutter/material.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:go_router/go_router.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminScreen extends StatelessWidget {
  const AdminScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Select Role'),
        automaticallyImplyLeading: false,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text('ยืนยันการออกจากระบบ'),
                  content: const Text('คุณแน่ใจว่าต้องการออกจากระบบหรือไม่?'),
                  actions: [
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).pop(); // Close dialog
                      },
                      child: const Text('ยกเลิก'),
                    ),
                    TextButton(
                      onPressed: () async {
                        await FirebaseAuth.instance.signOut();
                        if (context.mounted) context.go(AppRoutes.welcome);
                      },
                      child: const Text('ยืนยัน'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ElevatedButton(
              onPressed: () {
                // Navigate to User List
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const UserListScreen()),
                );
              },
              child: const Text('User List'),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                // Navigate to Owner List
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const OwnerListScreen()),
                );
              },
              child: const Text('Owner List'),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigate to Issue List
          context.push(AppRoutes.adminIssues);
        },
        backgroundColor: const Color.fromARGB(255, 240, 43, 138),
        child: const Icon(Icons.report), // Icon to represent reports
      ),
    );
  }
}
