import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/base/name_cache_mixin.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';

class DormReviewViewModel extends BaseViewModel with NameCacheMixin {
  DormReviewViewModel(this.dormId, {FirebaseServiceDorm? dormService})
      : _dorms = dormService ?? FirebaseServiceDorm();

  final String dormId;
  final FirebaseServiceDorm _dorms;

  List<Map<String, dynamic>> reviews = const [];

  @override
  Future<void> onInit() async {
    subscribe<List<Map<String, dynamic>>>(
        _dorms.watchReviews(dormId), (data) => reviews = data);
  }

  @override
  Future<String?> fetchName(String id) => _dorms.getUsername(id);
}
