import 'package:curved_navigation_bar/curved_navigation_bar.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:dorm_app/core/theme/app_colors.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/home/presentation/viewmodels/home_vm.dart';
import 'package:dorm_app/features/profile/presentation/views/profile_info_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';

/// Shared scaffold for the user and owner home screens.
class HomeShell extends StatelessWidget {
  const HomeShell({
    super.key,
    required this.vm,
    required this.isOwner,
    required this.screens,
  });

  final HomeViewModel vm;
  final bool isOwner;
  final List<Widget> screens;

  @override
  Widget build(BuildContext context) {
    final showChrome = vm.index != 3;
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit(context);
      },
      child: Scaffold(
        appBar: showChrome
            ? getAppBar(
                context: context,
                currentUser: vm.currentUser,
                isOwner: isOwner,
                index: vm.index,
              )
            : null,
        drawer: showChrome ? HomeDrawer(vm: vm, isOwner: isOwner) : null,
        body: IndexedStack(index: vm.index, children: screens),
        bottomNavigationBar: Theme(
          data: Theme.of(context).copyWith(
            iconTheme: const IconThemeData(color: Colors.white),
          ),
          child: CurvedNavigationBar(
            index: vm.index,
            height: 60,
            items: const [
              Icon(Icons.home, size: 30),
              Icon(Icons.domain_rounded, size: 30),
              Icon(Icons.person, size: 30),
            ],
            color: ColorsApp.primary01,
            buttonBackgroundColor: ColorsApp.primary01,
            backgroundColor: Colors.transparent,
            animationCurve: Curves.easeInOut,
            animationDuration: const Duration(milliseconds: 600),
            onTap: vm.selectTab,
          ),
        ),
      ),
    );
  }

  void _confirmExit(BuildContext context) {
    final l10n = context.l10n;
    showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.exitAppTitle),
        content: Text(l10n.exitAppMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(dialogContext).pop();
              SystemNavigator.pop();
            },
            child: Text(l10n.exitAppConfirm),
          ),
        ],
      ),
    );
  }
}

class HomeDrawer extends StatelessWidget {
  const HomeDrawer({super.key, required this.vm, required this.isOwner});

  final HomeViewModel vm;
  final bool isOwner;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Drawer(
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              color: ColorsApp.primary01,
              padding: EdgeInsets.only(
                top: 24 + MediaQuery.of(context).padding.top,
                bottom: 24,
              ),
              child: _header(context),
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: Wrap(
                runSpacing: 16,
                children: [
                  ListTile(
                    leading: const Icon(Icons.person),
                    title: TextWidget.buildText(text: l10n.navProfile),
                    onTap: () => Navigator.of(context).push(MaterialPageRoute(
                        builder: (_) => ProfileInfoPage(isOwner: isOwner))),
                  ),
                  ListTile(
                    leading: const Icon(Icons.logout),
                    title: TextWidget.buildText(text: l10n.logout),
                    onTap: () => _confirmLogout(context),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    final l10n = context.l10n;
    if (vm.isLoading) return const Center(child: CircularProgressIndicator());
    if (vm.hasError) return Center(child: Text(l10n.userLoadFailed));
    final data = vm.userData;
    if (data == null) return Center(child: Text(l10n.userNotFound));
    final photo = vm.profilePictureUrl;
    return Column(
      children: [
        CircleAvatar(
          radius: 52,
          backgroundImage: photo != null ? NetworkImage(photo) : null,
          child: photo == null
              ? const Icon(Icons.person, size: 52, color: Colors.white)
              : null,
        ),
        const SizedBox(height: 12),
        TextWidget.buildText(
            text: data['username'] ?? l10n.commonNoName,
            fontSize: 18,
            isBold: true),
        TextWidget.buildText(text: vm.currentUser?.email ?? ''),
      ],
    );
  }

  void _confirmLogout(BuildContext context) {
    final l10n = context.l10n;
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logoutConfirmTitle),
        content: Text(l10n.logoutConfirmMessage),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: Text(l10n.commonCancel),
          ),
          TextButton(
            onPressed: () async {
              final messenger = ScaffoldMessenger.of(context);
              try {
                await vm.signOut();
                if (context.mounted) context.go(AppRoutes.welcome);
              } catch (e) {
                messenger.showSnackBar(
                    SnackBar(content: Text(l10n.commonErrorWithDetail(e))));
              }
            },
            child: Text(l10n.commonConfirm),
          ),
        ],
      ),
    );
  }
}
