import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_feed_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/dorm_search_page.dart';
import 'package:dorm_app/features/home/presentation/viewmodels/home_vm.dart';
import 'package:dorm_app/features/home/presentation/widgets/home_shell.dart';
import 'package:dorm_app/features/profile/presentation/views/user_profile_menu_page.dart';
import 'package:flutter/material.dart';

class Homepage extends BasePage<HomeViewModel> {
  const Homepage({super.key});

  @override
  HomeViewModel createViewModel(BuildContext context) => HomeViewModel();

  @override
  Widget buildContent(BuildContext context, HomeViewModel vm) {
    return HomeShell(
      vm: vm,
      isOwner: false,
      screens: const [FeedsScreen(), DormScreen(), ProfileScreen()],
    );
  }
}
