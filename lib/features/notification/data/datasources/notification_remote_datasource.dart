import 'package:cloud_firestore/cloud_firestore.dart';

enum NotificationKind { booking, cancellation, confirmBooking, rejectBooking }

class AppNotification {
  const AppNotification({
    required this.kind,
    required this.dormitoryName,
    required this.userName,
    required this.time,
  });

  final NotificationKind kind;
  final String dormitoryName;
  final String userName;
  final DateTime time;
}

class NotificationRemoteDataSource {
  NotificationRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;
  final Map<String, String?> _dormNames = {};
  final Map<String, String?> _userNames = {};

  CollectionReference<Map<String, dynamic>> get _notifications =>
      _firestore.collection('notifications');

  /// Booking confirmations/rejections addressed to a tenant.
  Stream<List<AppNotification>> watchForUser(String userId) => _notifications
      .where('userId', isEqualTo: userId)
      .where('type', whereIn: const ['confirmBooking', 'rejectBooking'])
      .snapshots()
      .asyncMap((s) => _resolve(s.docs));

  /// New bookings and cancellations across every dormitory the owner has.
  Future<List<AppNotification>> getForOwner(String ownerId) async {
    final dorms = await _firestore
        .collection('dormitories')
        .where('submittedBy', isEqualTo: ownerId)
        .get();
    final ids = dorms.docs.map((d) => d.id).toList();
    final docs = <QueryDocumentSnapshot<Map<String, dynamic>>>[];
    for (var i = 0; i < ids.length; i += 30) {
      final chunk = ids.sublist(i, i + 30 > ids.length ? ids.length : i + 30);
      final snapshot = await _notifications
          .where('dormitoryId', whereIn: chunk)
          .where('type', whereIn: const ['booking', 'cancellation'])
          .get();
      docs.addAll(snapshot.docs);
    }
    return _resolve(docs);
  }

  Future<List<AppNotification>> _resolve(
      List<QueryDocumentSnapshot<Map<String, dynamic>>> docs) async {
    final result = <AppNotification>[];
    for (final doc in docs) {
      final data = doc.data();
      final dormId = data['dormitoryId'] as String?;
      final userId = data['userId'] as String?;
      final kind = NotificationKind.values
          .where((k) => k.name == data['type'])
          .firstOrNull;
      final timestamp = data['timestamp'];
      if (dormId == null || userId == null || kind == null) continue;
      if (timestamp is! Timestamp) continue;

      final dormName = await _lookup(_dormNames, 'dormitories', dormId, 'name');
      final userName = await _lookup(_userNames, 'users', userId, 'username');
      if (dormName == null || userName == null) continue;

      result.add(AppNotification(
        kind: kind,
        dormitoryName: dormName,
        userName: userName,
        time: timestamp.toDate(),
      ));
    }
    result.sort((a, b) => b.time.compareTo(a.time));
    return result;
  }

  Future<String?> _lookup(Map<String, String?> cache, String collection,
      String id, String field) async {
    if (cache.containsKey(id)) return cache[id];
    final data = (await _firestore.collection(collection).doc(id).get()).data();
    return cache[id] = data == null ? null : (data[field] as String? ?? '');
  }
}
