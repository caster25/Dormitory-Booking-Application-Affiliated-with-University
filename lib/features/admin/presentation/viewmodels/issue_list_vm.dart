import 'dart:async';

import 'package:dorm_app/features/admin/domain/entities/issue.dart';
import 'package:dorm_app/features/admin/domain/repositories/issue_repository.dart';
import 'package:flutter/foundation.dart';

/// State + Controller ของหน้า Issue (ใช้ร่วมกันทั้งฝั่ง list และ detail)
class IssueListViewModel extends ChangeNotifier {
  IssueListViewModel(this._repository) {
    _subscription = _repository.watchIssues().listen(
      (issues) {
        _issues = issues;
        _isLoading = false;
        _error = null;
        notifyListeners();
      },
      onError: (Object e) {
        _isLoading = false;
        _error = e;
        notifyListeners();
      },
    );
  }

  final IssueRepository _repository;
  late final StreamSubscription<List<Issue>> _subscription;

  List<Issue> _issues = const [];
  bool _isLoading = true;
  Object? _error;
  String? _selectedId;

  List<Issue> get issues => _issues;
  bool get isLoading => _isLoading;
  Object? get error => _error;
  String? get selectedId => _selectedId;

  Issue? get selected {
    for (final issue in _issues) {
      if (issue.id == _selectedId) return issue;
    }
    return null;
  }

  void select(String id) {
    if (_selectedId == id) return;
    _selectedId = id;
    notifyListeners();
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
