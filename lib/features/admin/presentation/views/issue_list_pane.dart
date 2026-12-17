import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/responsive/adaptive_scaffold.dart';
import 'package:dorm_app/features/admin/domain/entities/issue.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/issue_list_vm.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class IssueListPane extends StatelessWidget {
  const IssueListPane({super.key, required this.onSelect});

  final ValueChanged<Issue> onSelect;

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<IssueListViewModel>();

    return ViewStateBuilder(
      viewModel: vm,
      errorBuilder: (context, error) => Center(child: Text(context.l10n.commonErrorWithDetail(error))),
      builder: (context) {
        if (vm.issues.isEmpty) {
          return Center(child: Text(context.l10n.issueNone));
        }
        final highlightSelected = AdaptiveScaffold.isSplit(context);
        return ListView.builder(
          itemCount: vm.issues.length,
          itemBuilder: (context, index) {
            final issue = vm.issues[index];
            return _IssueCard(
              issue: issue,
              selected: highlightSelected && issue.id == vm.selectedId,
              onTap: () => onSelect(issue),
            );
          },
        );
      },
    );
  }
}

class _IssueCard extends StatelessWidget {
  const _IssueCard({
    required this.issue,
    required this.selected,
    required this.onTap,
  });

  final Issue issue;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final submittedAt = issue.submittedAt;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      child: Card(
        elevation: 5,
        color: selected ? Theme.of(context).colorScheme.primaryContainer : null,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: InkWell(
          borderRadius: BorderRadius.circular(12),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.l10n.labelValue(context.l10n.issueLabel, issue.title),
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(context.l10n.labelValue(
                        context.l10n.issueDescription, issue.description),
                    style: const TextStyle(fontSize: 16)),
                const SizedBox(height: 8),
                Text(context.l10n.labelValue(
                        context.l10n.issueSubmittedBy, issue.fullname),
                    style: const TextStyle(fontSize: 14)),
                const SizedBox(height: 8),
                if (submittedAt != null)
                  Row(
                    children: [
                      const Icon(Icons.access_time, size: 16),
                      const SizedBox(width: 4),
                      Text(
                        context.formatDateTime(submittedAt),
                        style: const TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                if (issue.imageUrls.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(top: 16.0),
                    child: SizedBox(
                      height: 100,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: issue.imageUrls.length,
                        itemBuilder: (context, i) => Padding(
                          padding: const EdgeInsets.only(right: 8.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: Image.network(
                              issue.imageUrls[i],
                              width: 100,
                              height: 100,
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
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
