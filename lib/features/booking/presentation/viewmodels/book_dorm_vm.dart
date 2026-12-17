import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/features/booking/data/datasources/booking_remote_datasource.dart';
import 'package:dorm_app/features/chat/data/datasources/chat_remote_datasource.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';

class BookDormViewModel extends BaseViewModel {
  BookDormViewModel({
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

  StreamSubscription<DocumentSnapshot>? _dormSubscription;

  bool _userExists = false;
  String? _bookedDormId;
  bool _dormLoading = false;
  Object? _dormError;
  Map<String, dynamic>? _dorm;
  bool _isBookingCanceled = false;

  bool get userExists => _userExists;
  String? get bookedDormId => _bookedDormId;
  bool get dormLoading => _dormLoading;
  Object? get dormError => _dormError;
  Map<String, dynamic>? get dorm => _dorm;
  bool get isBookingCanceled => _isBookingCanceled;

  String? get dormName => _dorm?['name'] as String?;
  double get price => (_dorm?['price'] as num?)?.toDouble() ?? 0;
  String get ownerId => _dorm?['submittedBy'] ?? '';
  String get imageUrl {
    final urls = _dorm?['imageUrl'] as List? ?? const [];
    return urls.isNotEmpty ? urls.first as String : '';
  }

  @override
  Future<void> onInit() async {
    subscribe(_userDataSource.getUserStream(userId), _onUser);
  }

  void _onUser(DocumentSnapshot snapshot) {
    _userExists = snapshot.exists;
    final data = snapshot.data() as Map<String, dynamic>?;
    final bookedDormId = data?['bookedDormitory'] as String?;
    if (bookedDormId == _bookedDormId) return;
    _bookedDormId = bookedDormId;
    _watchDorm(bookedDormId);
  }

  void _watchDorm(String? dormId) {
    unsubscribe(_dormSubscription);
    _dormSubscription = null;
    _dorm = null;
    _dormError = null;
    if (dormId == null || dormId.isEmpty) {
      _dormLoading = false;
      return;
    }
    _dormLoading = true;
    _dormSubscription = _dormDataSource.getDormData(dormId).listen(
      (snapshot) {
        _dormLoading = false;
        _dormError = null;
        _dorm = snapshot.exists ? snapshot.data() as Map<String, dynamic>? : null;
        notifyListeners();
      },
      onError: (Object e) {
        _dormLoading = false;
        _dormError = e;
        notifyListeners();
      },
    );
  }

  Future<String> findChatRoomId() => _chatDataSource.findChatRoomId(
      userId: userId, dormitoryId: _bookedDormId!);

  Future<void> cancelBooking() {
    return runBusy(() async {
      await _bookingDataSource.cancelBooking(
          userId: userId, dormitoryId: _bookedDormId!);
      _isBookingCanceled = true;
    });
  }

  @override
  void dispose() {
    _dormSubscription?.cancel();
    super.dispose();
  }
}
