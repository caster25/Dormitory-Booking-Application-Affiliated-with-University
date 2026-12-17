import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/admin/domain/entities/issue.dart';
import 'package:dorm_app/features/admin/domain/repositories/issue_repository.dart';

class IssueListViewModel extends BaseViewModel {
  IssueListViewModel(this._repository);

  final IssueRepository _repository;

  List<Issue> _issues = const [];
  String? _selectedId;

  List<Issue> get issues => _issues;
  String? get selectedId => _selectedId;

  Issue? get selected {
    for (final issue in _issues) {
      if (issue.id == _selectedId) return issue;
    }
    return null;
  }

  @override
  Future<void> onInit() async {
    subscribe(_repository.watchIssues(), (issues) => _issues = issues);
  }

  void select(String id) {
    if (_selectedId == id) return;
    _selectedId = id;
    notifyListeners();
  }
}
