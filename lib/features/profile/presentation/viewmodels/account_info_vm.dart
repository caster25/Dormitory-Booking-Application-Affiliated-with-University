import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/widgets.dart';

class AccountInfoViewModel extends BaseViewModel {
  AccountInfoViewModel({FirestoreServiceUser? dataSource, FirebaseAuth? auth})
      : _dataSource = dataSource ?? FirestoreServiceUser(),
        _auth = auth ?? FirebaseAuth.instance;

  final FirestoreServiceUser _dataSource;
  final FirebaseAuth _auth;

  UserProfile? profile;

  @override
  Future<void> onInit() => load(() async {
        final uid = _auth.currentUser?.uid;
        if (uid == null) throw StateError('Not signed in');
        final data = (await _dataSource.getUserData(uid)).data()
            as Map<String, dynamic>?;
        profile = data == null ? null : UserProfile.fromMap(data);
      });
}

class ChangePasswordViewModel extends BaseViewModel {
  ChangePasswordViewModel({FirebaseAuth? auth})
      : _auth = auth ?? FirebaseAuth.instance;

  final FirebaseAuth _auth;

  final formKey = GlobalKey<FormState>();
  final current = TextEditingController();
  final next = TextEditingController();
  final confirm = TextEditingController();

  /// Throws [FirebaseAuthException] on failure.
  Future<bool> submit() async {
    if (!(formKey.currentState?.validate() ?? false)) return false;
    final user = _auth.currentUser;
    final email = user?.email;
    if (user == null || email == null) return false;
    await runBusy(() async {
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: email, password: current.text),
      );
      await user.updatePassword(next.text);
    });
    return true;
  }

  @override
  void dispose() {
    current.dispose();
    next.dispose();
    confirm.dispose();
    super.dispose();
  }
}
