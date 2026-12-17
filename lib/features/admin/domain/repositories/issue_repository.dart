import 'package:dorm_app/features/admin/domain/entities/issue.dart';

abstract interface class IssueRepository {
  Stream<List<Issue>> watchIssues();
}
