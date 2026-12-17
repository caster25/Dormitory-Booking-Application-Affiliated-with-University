import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/user_list_vm.dart';
import 'package:dorm_app/features/admin/presentation/views/user_detail_page.dart';
import 'package:flutter/material.dart';

class AdminUserCard extends StatelessWidget {
  const AdminUserCard({super.key, required this.user, this.trailing});

  final QueryDocumentSnapshot<Map<String, dynamic>> user;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final data = user.data();
    final avatarUrl = UserListViewModel.avatarUrl(data);
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        child: ListTile(
          contentPadding: const EdgeInsets.all(16.0),
          leading: CircleAvatar(
            radius: 52,
            backgroundImage: avatarUrl != null ? NetworkImage(avatarUrl) : null,
            child: avatarUrl == null
                ? const Icon(Icons.person, size: 52, color: Colors.white)
                : null,
          ),
          title: Text(
            data['fullname'] ?? 'No Name',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          subtitle: Text(data['email'] ?? 'No Email'),
          trailing: trailing ?? const Icon(Icons.arrow_forward),
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => UserDetailsScreen(userId: user.id),
              ),
            );
          },
        ),
      ),
    );
  }
}
