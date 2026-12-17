
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:dorm_app/core/router/app_router.dart';
import 'package:go_router/go_router.dart';

// ignore: camel_case_types
class RoleScreen extends StatelessWidget {
  const RoleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.chooseRoleTitle, context: context),
      body: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 100,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.push(AppRoutes.registerUser);
                    },
                    icon: const Icon(Icons.person),
                    label: TextWidget.buildText( text: 
                      context.l10n.roleUser, fontSize: 18
                    ),
                  ),
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: 250,
                  height: 100,
                  child: ElevatedButton.icon(
                    onPressed: () {
                      context.push(AppRoutes.registerOwner);
                    },
                    icon: const Icon(Icons.business),
                    label: TextWidget.buildText( text: 
                      context.l10n.roleOwner, fontSize: 18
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
