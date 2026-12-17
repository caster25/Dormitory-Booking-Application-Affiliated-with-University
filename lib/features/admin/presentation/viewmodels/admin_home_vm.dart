import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:firebase_auth/firebase_auth.dart';

class AdminHomeViewModel extends BaseViewModel {
  AdminHomeViewModel({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  Future<void> signOut() => runBusy(_auth.signOut);
}
