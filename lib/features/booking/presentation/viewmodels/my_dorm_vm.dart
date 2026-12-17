import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class MyDormViewModel extends BaseViewModel {
  MyDormViewModel({
    required this.userId,
    FirestoreServiceUser? userDataSource,
    FirebaseServiceDorm? dormDataSource,
    BookingRemoteDataSource? bookingDataSource,
    ChatRemoteDataSource? chatDataSource,
  })  : _userDataSource = userDataSource ?? FirestoreServiceUser(),
        _dormDataSource = dormDataSource ?? FirebaseServiceDorm(),
        _bookingDataSource = bookingDataSource ?? BookingRemoteDataSource(),
        _chatDataSource = chatDataSource ?? ChatRemoteDataSource();

  final String userId;
  final FirestoreServiceUser _userDataSource;
  final FirebaseServiceDorm _dormDataSource;
  final BookingRemoteDataSource _bookingDataSource;
  final ChatRemoteDataSource _chatDataSource;

  String? _currentDormitoryId;
  String? _currentDormName;
  bool _currentDormFound = false;
  String? _previousDormitoryName;

  String? get currentDormitoryId => _currentDormitoryId;
  String? get currentDormName => _currentDormName;
  String? get previousDormitoryName => _previousDormitoryName;

  bool get hasCurrentDorm => _currentDormitoryId != null && _currentDormFound;

  String? get signedInUserId => FirebaseAuth.instance.currentUser?.uid;

  @override
  Future<void> onInit() async {
    setLoading(true);
    try {
      final userDoc = await _userDataSource.getUserData(userId);
      final userData = userDoc.data() as Map<String, dynamic>?;
      if (userDoc.exists && userData != null) {
        _currentDormitoryId = userData['currentDormitoryId'];
        _previousDormitoryName = userData['previousDormitory'];

        if (_currentDormitoryId != null) {
          final dormitoryDoc =
              await _dormDataSource.getOwnerDataOnce(_currentDormitoryId!);
          final dormitoryData = dormitoryDoc.data() as Map<String, dynamic>?;
          if (dormitoryDoc.exists && dormitoryData != null) {
            _currentDormFound = true;
            _currentDormName = dormitoryData['name'] as String?;
          }
        }
      }
    } catch (e) {
      debugPrint('Error fetching dormitory details: $e');
    } finally {
      setLoading(false);
    }
  }

  Future<String> findChatId({required bool isGroupChat}) {
    final dormitoryId = _currentDormitoryId!;
    return isGroupChat
        ? _chatDataSource.findGroupChatId(
            userId: userId, dormitoryId: dormitoryId)
        : _chatDataSource.findChatRoomId(
            userId: userId, dormitoryId: dormitoryId);
  }

  Future<Map<String, dynamic>?> fetchDormitory(String dormitoryId) async {
    final snapshot = await _dormDataSource.getOwnerDataOnce(dormitoryId);
    return snapshot.exists ? snapshot.data() as Map<String, dynamic>? : null;
  }

  Future<void> submitReview({
    required String dormitoryId,
    required String reviewText,
    required double rating,
    required String reviewerId,
  }) {
    return runBusy(() => _bookingDataSource.submitReview(
          dormitoryId: dormitoryId,
          userId: reviewerId,
          reviewText: reviewText,
          rating: rating,
        ));
  }
}
