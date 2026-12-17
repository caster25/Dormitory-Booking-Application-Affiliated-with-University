import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';

class DormFeedViewModel extends BaseViewModel {
  DormFeedViewModel({FirebaseServiceDorm? dormService})
      : _dorms = dormService ?? FirebaseServiceDorm();

  final FirebaseServiceDorm _dorms;

  List<DormDoc>? recommended;
  List<DormDoc>? all;

  @override
  Future<void> onInit() async {
    subscribe<List<DormDoc>>(_dorms.watchRecommended(), (docs) {
      recommended = docs;
    }, showLoading: false);
    subscribe<List<DormDoc>>(_dorms.watchAll(), (docs) => all = docs);
  }
}
