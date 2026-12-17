import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:image_picker/image_picker.dart';

/// Live profile of the signed-in user, shared by the profile pages.
class ProfileViewModel extends BaseViewModel {
  ProfileViewModel({
    FirestoreServiceUser? dataSource,
    FirebaseAuth? auth,
    ImagePicker? picker,
  })  : _dataSource = dataSource ?? FirestoreServiceUser(),
        userId = (auth ?? FirebaseAuth.instance).currentUser?.uid,
        _picker = picker ?? ImagePicker();

  final FirestoreServiceUser _dataSource;
  final ImagePicker _picker;
  final String? userId;

  UserProfile? profile;

  String? get avatarUrl {
    final url = profile?.profilePictureURL;
    return (url != null && url.startsWith('http')) ? url : null;
  }

  @override
  Future<void> onInit() async {
    final uid = userId;
    if (uid == null) return;
    subscribe<DocumentSnapshot>(_dataSource.getUserStream(uid), (doc) {
      final data = doc.data() as Map<String, dynamic>?;
      profile = data == null ? null : UserProfile.fromMap(data);
    });
  }

  Future<File?> pickImage() async {
    final picked = await _picker.pickImage(source: ImageSource.gallery);
    return picked == null ? null : File(picked.path);
  }

  Future<void> changePhoto(File image) => runBusy(() async {
        final uid = userId;
        if (uid == null) throw StateError('Not signed in');
        await _dataSource.uploadProfileImage(uid, image);
      });
}
