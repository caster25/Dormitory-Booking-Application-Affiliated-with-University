import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';

class DormInfoViewModel extends BaseViewModel {
  DormInfoViewModel(this.tenantIds, {FirebaseServiceDorm? dormService})
      : _dorms = dormService ?? FirebaseServiceDorm();

  final List<String> tenantIds;
  final FirebaseServiceDorm _dorms;

  List<UserProfile> tenants = const [];

  @override
  Future<void> onInit() => load(() async {
        final users = await _dorms.getUsersByIds(tenantIds);
        tenants = users.map(UserProfile.fromMap).toList();
      });
}
