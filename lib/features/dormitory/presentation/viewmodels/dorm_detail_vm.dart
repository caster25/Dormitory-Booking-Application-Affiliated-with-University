import 'package:dorm_app/core/base/base_view_model.dart';
import 'package:dorm_app/core/base/name_cache_mixin.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:dorm_app/core/security/hash_service.dart';
import 'package:dorm_app/features/dormitory/data/datasources/dormitory_remote_datasource.dart';
import 'package:dorm_app/features/profile/data/datasources/user_remote_datasource.dart';
import 'package:firebase_auth/firebase_auth.dart';

enum BookingEligibility {
  ok,
  notLoggedIn,
  dormNotFound,
  roomsFull,
  userNotFound,
  alreadyBooked,
  alreadyStaying,
}

class DormDetailViewModel extends BaseViewModel with NameCacheMixin {
  DormDetailViewModel(
    this.dormId, {
    FirebaseServiceDorm? dormService,
    FirestoreServiceUser? userService,
    FirebaseAuth? auth,
  })  : _dorms = dormService ?? FirebaseServiceDorm(),
        _users = userService ?? FirestoreServiceUser(),
        _auth = auth ?? FirebaseAuth.instance;

  final String dormId;
  final FirebaseServiceDorm _dorms;
  final FirestoreServiceUser _users;
  final FirebaseAuth _auth;

  Map<String, dynamic>? dormitory;
  Map<String, dynamic>? ownerData;
  List<Map<String, dynamic>> reviews = const [];
  bool ownerLoaded = false;

  String? get ownerEmail => ownerData?['email'] as String?;
  String? get ownerPhone => FieldCipher.instance
      .decrypt(ownerData?['numphone'], field: EncryptedFields.phone);

  @override
  Future<void> onInit() async {
    await load(() async {
      dormitory = await _dorms.getDormitory(dormId);
      reviews = await _dorms.getReviews(dormId);
    });
    await _loadOwner();
  }

  Future<void> _loadOwner() async {
    final ownerId = dormitory?['submittedBy'] as String? ?? '';
    try {
      if (ownerId.isNotEmpty) ownerData = await _dorms.getUser(ownerId);
    } finally {
      ownerLoaded = true;
      notifyListeners();
    }
  }

  @override
  Future<String?> fetchName(String id) => _dorms.getUsername(id);

  Future<BookingEligibility> checkEligibility() async {
    final user = _auth.currentUser;
    if (user == null) return BookingEligibility.notLoggedIn;

    final dorm = await _dorms.getDormitory(dormId);
    if (dorm == null) return BookingEligibility.dormNotFound;
    if (((dorm['availableRooms'] as num?) ?? 0) <= 0) {
      return BookingEligibility.roomsFull;
    }

    final userData = await _dorms.getUser(user.uid);
    if (userData == null) return BookingEligibility.userNotFound;
    if ((userData['bookedDormitory'] as String? ?? '').isNotEmpty) {
      return BookingEligibility.alreadyBooked;
    }
    if ((userData['currentDormitoryId'] as String? ?? '').isNotEmpty) {
      return BookingEligibility.alreadyStaying;
    }
    return BookingEligibility.ok;
  }

  Future<void> book() => runBusy(() async {
        final userId = _auth.currentUser!.uid;
        final dorm = await _dorms.getDormitory(dormId);
        final chatGroupId = dorm?['chatGroupId'] as String? ?? '';
        final chatRoomId = HashService.sha256Hex('$userId$dormId');

        await _users.updateDormitoryBooking(dormId, userId, chatRoomId);
        await _users.updateUserBooking(userId, dormId, chatRoomId, chatGroupId);
        await _users.createChatRoom(chatRoomId, userId, dormId);
        await _users.addBookingNotification(userId, dormId);
        await _users.updateUserNotifications(userId, dormId);
      });
}
