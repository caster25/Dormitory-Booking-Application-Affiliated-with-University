import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

/// Streams the dormitories owned by the signed-in user.
class OwnerDormsViewModel extends BaseViewModel {
  OwnerDormsViewModel({FirebaseServiceDorm? dormService, FirebaseAuth? auth})
      : _dorms = dormService ?? FirebaseServiceDorm(),
        ownerId = (auth ?? FirebaseAuth.instance).currentUser?.uid;

  final FirebaseServiceDorm _dorms;
  final String? ownerId;

  List<DormDoc> dorms = const [];

  @override
  Future<void> onInit() async {
    subscribe<List<DormDoc>>(
        _dorms.watchByOwner(ownerId), (docs) => dorms = docs);
  }
}
