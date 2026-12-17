import 'dart:async';

import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

/// 0 = filter chosen, 1 = descending, 2 = ascending.
enum SortStep { none, descending, ascending }

class DormSearchViewModel extends BaseViewModel {
  DormSearchViewModel({FirebaseServiceDorm? dormService, FirebaseAuth? auth})
      : _dorms = dormService ?? FirebaseServiceDorm(),
        _auth = auth ?? FirebaseAuth.instance;

  final FirebaseServiceDorm _dorms;
  final FirebaseAuth _auth;

  final searchController = TextEditingController();

  String query = '';
  DormSortField? sortBy;
  SortStep sortStep = SortStep.none;
  bool isSearching = false;
  bool isFiltering = false;

  List<DormDoc>? results;
  Set<String> favorites = {};

  StreamSubscription<List<DormDoc>>? _resultsSub;

  @override
  Future<void> onInit() async {
    final uid = _auth.currentUser?.uid;
    if (uid != null) {
      subscribe<List<String>>(_dorms.watchFavorites(uid),
          (ids) => favorites = ids.toSet(),
          showLoading: false);
    }
    _runSearch();
  }

  void _runSearch() {
    final previous = _resultsSub;
    if (previous != null) unsubscribe(previous);
    results = null;
    _resultsSub = subscribe<List<DormDoc>>(
      _dorms.search(
        query: query,
        sortBy: sortBy,
        descending: sortStep == SortStep.descending,
      ),
      (docs) => results = docs,
    );
  }

  void startSearching() {
    isSearching = true;
    isFiltering = false;
    notifyListeners();
  }

  void setQuery(String value) {
    query = value;
    _runSearch();
  }

  void clearSearch() {
    isSearching = false;
    searchController.clear();
    query = '';
    _runSearch();
  }

  void startFiltering() {
    isFiltering = true;
    isSearching = false;
    notifyListeners();
  }

  void setSortField(DormSortField? field) {
    sortBy = field;
    sortStep = SortStep.none;
    _runSearch();
  }

  void cycleSortStep() {
    sortStep = SortStep.values[(sortStep.index + 1) % SortStep.values.length];
    _runSearch();
  }

  void clearFilter() {
    isFiltering = false;
    sortBy = null;
    sortStep = SortStep.none;
    _runSearch();
  }

  bool isFavorite(String dormId) => favorites.contains(dormId);

  Future<void> toggleFavorite(String dormId) async {
    final uid = _auth.currentUser?.uid;
    if (uid == null) return;
    await _dorms.toggleFavorite(uid, dormId);
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }
}
