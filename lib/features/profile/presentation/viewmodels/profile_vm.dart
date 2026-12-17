import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';
import 'package:flutter/foundation.dart';

/// State + Controller ของหน้าข้อมูลส่วนตัว (ใช้ร่วมกันทั้ง user และ owner)
/// ฟังข้อมูลแบบ realtime → แก้ไขเสร็จแล้วกลับมาจะเห็นข้อมูลใหม่ทันที
class ProfileViewModel extends ChangeNotifier {
  ProfileViewModel({required this.userId, FirestoreServiceUser? dataSource})
      : _dataSource = dataSource ?? FirestoreServiceUser() {
    _subscription = _dataSource.getUserStream(userId).listen(
      (DocumentSnapshot doc) {
        final data = doc.data() as Map<String, dynamic>?;
        _profile = data == null ? null : UserProfile.fromMap(data);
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

  final String userId;
  final FirestoreServiceUser _dataSource;
  late final StreamSubscription<DocumentSnapshot> _subscription;

  UserProfile? _profile;
  bool _isLoading = true;
  Object? _error;

  UserProfile? get profile => _profile;
  bool get isLoading => _isLoading;
  Object? get error => _error;

  String? get avatarUrl {
    final url = _profile?.profilePictureURL;
    return (url != null && url.startsWith('http')) ? url : null;
  }

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
