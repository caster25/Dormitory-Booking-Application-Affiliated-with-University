import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/core/widgets/text_widget.dart';
import 'package:dorm_app/features/auth/presentation/viewmodels/terms_vm.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class TermsAndConditionsScreen extends BasePage<TermsViewModel> {
  const TermsAndConditionsScreen({super.key});

  @override
  TermsViewModel createViewModel(BuildContext context) => TermsViewModel();

  @override
  Widget buildContent(BuildContext context, TermsViewModel vm) {
    return Scaffold(
      appBar: buildAppBar(title: context.l10n.termsPageTitle, context: context),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SingleChildScrollView(
                controller: vm.scrollController,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextWidget.buildText(
                        text: context.l10n.termsHeading,
                        fontSize: 24,
                        isBold: true),
                    const SizedBox(height: 20),
                    const Divider(thickness: 2),
                    for (final (title, body) in [
                      (context.l10n.terms1Title, context.l10n.terms1Body),
                      (context.l10n.terms2Title, context.l10n.terms2Body),
                      (context.l10n.terms3Title, context.l10n.terms3Body),
                      (context.l10n.terms4Title, context.l10n.terms4Body),
                      (context.l10n.terms5Title, context.l10n.terms5Body),
                    ]) ...[
                      TextWidget.buildText(
                          text: title, fontSize: 20, isBold: true),
                      const SizedBox(height: 10),
                      TextWidget.buildText(
                          text: body, fontSize: 20, wrapText: true),
                      const SizedBox(height: 20),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.redAccent,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 24),
                  ),
                  onPressed: () {
                    Navigator.pop(context, false); // ส่งค่ายกเลิกกลับ
                  },
                  child: Text(
                    context.l10n.commonCancel,
                    style: TextStyle(fontSize: 18),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        vm.hasReachedEnd ? Colors.greenAccent : Colors.grey,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 24),
                  ),
                  onPressed: vm.hasReachedEnd
                      ? () {
                          Navigator.pop(context, true);
                        }
                      : null,
                  child: Text(
                    context.l10n.termsAccept,
                    style: TextStyle(fontSize: 18),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
