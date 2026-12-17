import 'package:dorm_app/core/responsive/adaptive_scaffold.dart';
import 'package:dorm_app/core/widgets/app_bar_widget.dart';
import 'package:dorm_app/features/admin/data/datasources/issue_remote_datasource.dart';
import 'package:dorm_app/features/admin/data/repositories/issue_repository_impl.dart';
import 'package:dorm_app/features/admin/presentation/viewmodels/issue_list_vm.dart';
import 'package:dorm_app/features/admin/presentation/views/issue_detail_pane.dart';
import 'package:dorm_app/features/admin/presentation/views/issue_list_pane.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

/// ตัวคุม Layout หลักของหน้า "ปัญหาที่แจ้งเข้ามา"
/// - mobile: list → แตะแล้ว push หน้า detail
/// - tablet: list | detail
class IssueMasterDetailPage extends StatelessWidget {
  const IssueMasterDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) =>
          IssueListViewModel(IssueRepositoryImpl(IssueRemoteDataSource())),
      child: Consumer<IssueListViewModel>(
        builder: (context, vm, _) {
          final selected = vm.selected;
          return AdaptiveScaffold(
            appBar: buildAppBar(title: 'Submitted Issues', context: context),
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
        },
      ),
    );
  }
}
