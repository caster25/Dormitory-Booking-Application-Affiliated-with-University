import 'package:cloud_firestore/cloud_firestore.dart';

enum BookingError { dormitoryNotFound, userNotInBookings }

class BookingException implements Exception {
  const BookingException(this.reason);
  final BookingError reason;

  @override
  String toString() => 'BookingException(${reason.name})';
}

class BookingRemoteDataSource {
  BookingRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');
  CollectionReference<Map<String, dynamic>> get _dormitories =>
      _firestore.collection('dormitories');
  CollectionReference<Map<String, dynamic>> get _notifications =>
      _firestore.collection('notifications');

  Stream<List<Map<String, dynamic>>> watchBookedUsers(String dormitoryId) {
    return _dormitories.doc(dormitoryId).snapshots().asyncMap((snapshot) async {
      final usersBooked = snapshot.data()?['usersBooked'] as List?;
      if (usersBooked == null) return [];

      final bookings = <Map<String, dynamic>>[];
      for (final userId in usersBooked.cast<String>()) {
        final userSnapshot = await _users.doc(userId).get();
        final userData = userSnapshot.data();
        if (userSnapshot.exists && userData != null) {
          bookings.add({...userData, 'userId': userId});
        }
      }
      return bookings;
    });
  }

  Stream<List<Map<String, dynamic>>> watchTenants(String dormitoryId) {
    return _dormitories.doc(dormitoryId).snapshots().asyncMap((snapshot) async {
      final tenants = snapshot.data()?['tenants'] as List?;
      if (tenants == null) return [];

      final tenantsList = <Map<String, dynamic>>[];
      for (final tenantId in tenants.cast<String>()) {
        final userSnapshot = await _users.doc(tenantId).get();
        final userData = userSnapshot.data();
        if (userSnapshot.exists && userData != null) {
          tenantsList.add({'iduser': userSnapshot.id, ...userData});
        }
      }
      return tenantsList;
    });
  }

  Future<void> confirmBooking({
    required String dormitoryId,
    required String userId,
  }) async {
    final dormitoryRef = _dormitories.doc(dormitoryId);
    final dormitorySnapshot = await dormitoryRef.get();
    final dormitoryData = dormitorySnapshot.data();
    if (!dormitorySnapshot.exists || dormitoryData == null) {
      throw const BookingException(BookingError.dormitoryNotFound);
    }

    if (!dormitoryData.containsKey('tenants')) {
      await dormitoryRef.update({'tenants': []});
    }

    if (dormitoryData.containsKey('usersBooked')) {
      final usersBooked = dormitoryData['usersBooked'] as List<dynamic>;
      if (!usersBooked.contains(userId)) {
        throw const BookingException(BookingError.userNotInBookings);
      }
      await dormitoryRef.update({
        'tenants': FieldValue.arrayUnion([userId]),
        'usersBooked': FieldValue.arrayRemove([userId]),
      });
    }

    await _users.doc(userId).update({
      'isStaying': dormitoryId,
      'currentDormitoryId': dormitoryId,
      'bookedDormitory': null,
    });

    await _addNotification(
      userId: userId,
      dormitoryId: dormitoryId,
      type: 'confirmBooking',
      message: 'การจองหอพักสำเร็จ',
    );
  }

  Future<void> rejectBooking({
    required String dormitoryId,
    required String userId,
  }) async {
    await _dormitories.doc(dormitoryId).update({
      'usersBooked': FieldValue.arrayRemove([userId]),
    });

    await _users.doc(userId).update({
      'bookedDormitory': null,
      'currentDormitoryId': null,
    });

    await _addNotification(
      userId: userId,
      dormitoryId: dormitoryId,
      type: 'rejectBooking',
      message: 'ถูกปฏิเสธการจอง',
    );

    await _dormitories
        .doc(dormitoryId)
        .update({'availableRooms': FieldValue.increment(1)});
  }

  Future<void> cancelBooking({
    required String userId,
    required String dormitoryId,
  }) async {
    await _users.doc(userId).update({'bookedDormitory': null});
    await _dormitories.doc(dormitoryId).update({
      'availableRooms': FieldValue.increment(1),
      'usersBooked': FieldValue.arrayRemove([userId]),
    });
    await _addNotification(
      userId: userId,
      dormitoryId: dormitoryId,
      type: 'cancellation',
      message: 'คุณได้ยกเลิกการจองหอพัก',
    );
  }

  Future<void> removeTenant({
    required String dormitoryId,
    required String tenantId,
  }) async {
    await _users
        .doc(tenantId)
        .update({'currentDormitoryId': null, 'isStaying': null});

    await _dormitories.doc(dormitoryId).update({
      'tenants': FieldValue.arrayRemove([tenantId]),
    });

    await _dormitories
        .doc(dormitoryId)
        .update({'availableRooms': FieldValue.increment(1)});
  }

  Future<void> submitReview({
    required String dormitoryId,
    required String userId,
    required String reviewText,
    required double rating,
  }) async {
    await _firestore.collection('reviews').doc(userId).set({
      'dormitoryId': dormitoryId,
      'reviewText': reviewText,
      'rating': rating,
      'userId': userId,
      'timestamp': FieldValue.serverTimestamp(),
    }, SetOptions(merge: true));

    await _updateDormitoryRating(dormitoryId);
  }

  Future<void> _updateDormitoryRating(String dormitoryId) async {
    final reviewsSnapshot = await _firestore
        .collection('reviews')
        .where('dormitoryId', isEqualTo: dormitoryId)
        .get();

    final reviewCount = reviewsSnapshot.docs.length;
    double totalRating = 0;
    for (final review in reviewsSnapshot.docs) {
      totalRating += (review['rating'] as num).toDouble();
    }
    final averageRating = reviewCount > 0 ? totalRating / reviewCount : 0.0;

    await _dormitories.doc(dormitoryId).update({
      'reviewCount': reviewCount,
      'rating': averageRating,
    });
  }

  Future<void> _addNotification({
    required String userId,
    required String dormitoryId,
    required String type,
    required String message,
  }) {
    return _notifications.add({
      'userId': userId,
      'dormitoryId': dormitoryId,
      'type': type,
      'message': message,
      'timestamp': FieldValue.serverTimestamp(),
      'status': 'unread',
    });
  }
}
