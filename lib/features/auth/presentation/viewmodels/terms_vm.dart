import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:flutter/widgets.dart';

class TermsViewModel extends BaseViewModel {
  final scrollController = ScrollController();

  bool _hasReachedEnd = false;
  bool get hasReachedEnd => _hasReachedEnd;

  @override
  Future<void> onInit() async {
    scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_hasReachedEnd) return;
    final position = scrollController.position;
    if (position.pixels >= position.maxScrollExtent) {
      _hasReachedEnd = true;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    scrollController.dispose();
    super.dispose();
  }
}
