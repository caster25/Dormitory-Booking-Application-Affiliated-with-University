import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/card_widget.dart';
import 'package:dorm_app/features/profile/presentation/viewmodels/profile_vm.dart';
import 'package:dorm_app/features/profile/presentation/widgets/profile_header.dart';
import 'package:flutter/material.dart';

class ProfileMenuItem {
  const ProfileMenuItem(this.title, this.icon, this.builder);

  final String title;
  final IconData icon;
  final Widget Function(String userId) builder;
}

/// Profile header followed by a list of navigation cards.
class ProfileMenu extends StatelessWidget {
  const ProfileMenu({super.key, required this.vm, required this.items});

  final ProfileViewModel vm;
  final List<ProfileMenuItem> items;

  @override
  Widget build(BuildContext context) {
    final userId = vm.userId;
    return Scaffold(
      body: ViewStateBuilder(
        viewModel: vm,
        builder: (context) => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ProfileHeader(vm: vm),
            const SizedBox(height: 16),
            if (userId != null)
              for (final item in items)
                CardWidget(
                  title: item.title,
                  leadingIcon: Icon(item.icon),
                  nextScreen: item.builder(userId),
                ),
          ],
        ),
      ),
    );
  }
}
