import 'package:dorm_app/features/admin/data/datasources/issue_remote_datasource.dart';
import 'package:dorm_app/features/admin/domain/entities/issue.dart';
import 'package:dorm_app/features/admin/domain/repositories/issue_repository.dart';

class IssueRepositoryImpl implements IssueRepository {
  IssueRepositoryImpl(this._remote);

  final IssueRemoteDataSource _remote;

  @override
  Stream<List<Issue>> watchIssues() => _remote.watchIssues();
}
