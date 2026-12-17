import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/settings/data/datasources/issue_report_datasource.dart';
import 'package:dorm_app/features/settings/presentation/viewmodels/submit_issue_vm.dart';
import 'package:flutter/material.dart';

class SubmitIssueScreen extends BasePage<SubmitIssueViewModel> {
  const SubmitIssueScreen({super.key});

  @override
  SubmitIssueViewModel createViewModel(BuildContext context) =>
      SubmitIssueViewModel();

  @override
  Widget buildContent(BuildContext context, SubmitIssueViewModel vm) {
    final l10n = context.l10n;
    final border = OutlineInputBorder(borderRadius: BorderRadius.circular(8));
    final cardShape =
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10));

    return Scaffold(
      appBar: buildAppBar(title: l10n.menuReportIssue, context: context),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Card(
              elevation: 4,
              shape: cardShape,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    TextField(
                      controller: vm.issue,
                      decoration: InputDecoration(
                          labelText: l10n.issueType, border: border),
                    ),
                    const SizedBox(height: 20),
                    TextField(
                      controller: vm.description,
                      maxLines: 4,
                      decoration: InputDecoration(
                          labelText: l10n.issueDescription, border: border),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Card(
              elevation: 4,
              shape: cardShape,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l10n.issueAttachImages,
                        style: const TextStyle(
                            fontSize: 16, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: vm.pickImages,
                      child: Text(l10n.pickImages),
                    ),
                    const SizedBox(height: 10),
                    Wrap(
                      spacing: 8,
                      children: [
                        for (var i = 0; i < vm.images.length; i++)
                          Stack(
                            alignment: Alignment.topRight,
                            children: [
                              Image.file(vm.images[i],
                                  width: 100, height: 100, fit: BoxFit.cover),
                              IconButton(
                                icon: const Icon(Icons.remove_circle,
                                    color: Colors.red),
                                onPressed: () => vm.removeImage(i),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: ElevatedButton(
                onPressed: vm.isBusy ? null : () => _submit(context, vm),
                style: ElevatedButton.styleFrom(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                  textStyle: const TextStyle(fontSize: 16),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                ),
                child: vm.isBusy
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(strokeWidth: 2))
                    : Text(l10n.issueSubmit),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _submit(BuildContext context, SubmitIssueViewModel vm) async {
    final l10n = context.l10n;
    final messenger = ScaffoldMessenger.of(context);
    void snack(String text) =>
        messenger.showSnackBar(SnackBar(content: Text(text)));
    try {
      if (await vm.submit()) snack(l10n.issueSubmitted);
    } on UserNotFoundException {
      snack(l10n.userNotFound);
    } catch (e) {
      snack(l10n.commonErrorWithDetail(e));
    }
  }
}
