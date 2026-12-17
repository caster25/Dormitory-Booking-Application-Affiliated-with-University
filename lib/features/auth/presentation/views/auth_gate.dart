import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/admin/presentation/views/admin_home_page.dart';
import 'package:dorm_app/features/auth/presentation/views/welcome_page.dart';
import 'package:dorm_app/features/home/presentation/views/owner_home_page.dart';
import 'package:dorm_app/features/home/presentation/views/user_home_page.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class LoginService extends StatelessWidget {
  const LoginService({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen(); 
        } else if (snapshot.hasData) {
          User? user = snapshot.data;
          return UserRoleScreen(user: user!); 
        } else {
          return const IndexScreen();
        }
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

class UserRoleScreen extends StatelessWidget {
  final User? user;

  const UserRoleScreen({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<DocumentSnapshot>(
      future: FirebaseFirestore.instance.collection('users').doc(user!.uid).get(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const SplashScreen();
        } else if (snapshot.hasError) {
          return Center(child: Text('Error: ${snapshot.error}'));
        } else if (snapshot.hasData && snapshot.data!.exists) {
          var userData = snapshot.data!.data() as Map<String, dynamic>;
          final String role = userData['role'] ?? 'unknown';
          switch (role) {
            case 'owner':
              return const Ownerhome();
            case 'user':
              return const Homepage();
            case 'admin':
              return const AdminScreen();
          }
        }
        return const IndexScreen();
      },
    );
  }
}
