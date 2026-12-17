import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/owner_dorm_dashboard_page.dart';
import 'package:dorm_app/features/dormitory/presentation/views/owner_dorm_list_page.dart';
import 'package:dorm_app/features/home/presentation/viewmodels/home_vm.dart';
import 'package:dorm_app/features/home/presentation/widgets/home_shell.dart';
import 'package:dorm_app/features/profile/presentation/views/owner_profile_menu_page.dart';
import 'package:flutter/material.dart';

class Ownerhome extends BasePage<HomeViewModel> {
  const Ownerhome({super.key});

  @override
  HomeViewModel createViewModel(BuildContext context) => HomeViewModel();

  @override
  Widget buildContent(BuildContext context, HomeViewModel vm) {
    return HomeShell(
      vm: vm,
      isOwner: true,
      screens: const [
        DormitoryListScreen(),
        OwnerDormListScreen(),
        Profileowner(),
      ],
    );
  }
}
