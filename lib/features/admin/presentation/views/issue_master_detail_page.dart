import 'package:dorm_app/core/base/base_page.dart';
import 'package:dorm_app/core/responsive/adaptive_scaffold.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/admin/data/datasources/issue_remote_datasource.dart';
import 'package:dorm_app/features/admin/data/repositories/issue_repository_impl.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/issue_list_vm.dart';
import 'package:dorm_app/features/admin/presentation/views/issue_detail_pane.dart';
import 'package:dorm_app/features/admin/presentation/views/issue_list_pane.dart';
import 'package:dorm_app/core/l10n/l10n.dart';
import 'package:flutter/material.dart';

class IssueMasterDetailPage extends BasePage<IssueListViewModel> {
  const IssueMasterDetailPage({super.key});

  @override
  IssueListViewModel createViewModel(BuildContext context) =>
      IssueListViewModel(IssueRepositoryImpl(IssueRemoteDataSource()));

  @override
  Widget buildContent(BuildContext context, IssueListViewModel vm) {
    final selected = vm.selected;
    return AdaptiveScaffold(
      appBar: buildAppBar(title: context.l10n.issuesTitle, context: context),
      master: IssueListPane(
        onSelect: (issue) {
          vm.select(issue.id);
          if (!AdaptiveScaffold.isSplit(context)) {
            Navigator.of(context).push(IssueDetailPane.route(issue));
          }
        },
      ),
      detail: selected == null ? null : IssueDetailPane(issue: selected),
    );
  }
}
