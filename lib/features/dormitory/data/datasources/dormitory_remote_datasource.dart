import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/security/hash_service.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';

typedef DormDoc = QueryDocumentSnapshot<Map<String, dynamic>>;

enum DormSortField { price, rating }

class FirebaseServiceDorm {
  FirebaseServiceDorm({FirebaseFirestore? firestore, FirebaseStorage? storage})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  CollectionReference<Map<String, dynamic>> get _dormitories =>
      _firestore.collection('dormitories');
  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Future<DocumentSnapshot> getOwnerDataOnce(String dormId) =>
      _dormitories.doc(dormId).get();

  Future<Map<String, dynamic>?> getDormitory(String dormId) async =>
      (await _dormitories.doc(dormId).get()).data();

  Future<void> updateDormitory(String dormId, Map<String, dynamic> data) =>
      _dormitories.doc(dormId).update(data);

  Stream<DocumentSnapshot> getDormData(String dormId) =>
      _dormitories.doc(dormId).snapshots();

  Stream<List<DormDoc>> watchAll() =>
      _dormitories.snapshots().map((s) => s.docs);

  Stream<List<DormDoc>> watchRecommended() => _dormitories
      .where('rating', isGreaterThan: 4.5)
      .limit(8)
      .snapshots()
      .map((s) => s.docs);

  Stream<List<DormDoc>> watchByOwner(String? ownerId) => _dormitories
      .where('submittedBy', isEqualTo: ownerId)
      .snapshots()
      .map((s) => s.docs);

  Stream<List<DormDoc>> search({
    String query = '',
    DormSortField? sortBy,
    bool descending = false,
  }) {
    Query<Map<String, dynamic>> q = _dormitories;
    if (query.isNotEmpty) {
      q = q
          .where('name', isGreaterThanOrEqualTo: query)
          .where('name', isLessThanOrEqualTo: '$query\uf8ff');
    }
    if (sortBy != null) q = q.orderBy(sortBy.name, descending: descending);
    return q.snapshots().map((s) => s.docs);
  }

  /// Firestore caps `whereIn` at 30 values, so larger lists are chunked.
  Future<List<DormDoc>> getByIds(List<String> ids) async {
    final docs = <DormDoc>[];
    for (var i = 0; i < ids.length; i += 30) {
      final chunk = ids.sublist(i, i + 30 > ids.length ? ids.length : i + 30);
      final snapshot =
          await _dormitories.where(FieldPath.documentId, whereIn: chunk).get();
      docs.addAll(snapshot.docs);
    }
    return docs;
  }

  Future<Map<String, dynamic>?> getUser(String userId) async =>
      (await _users.doc(userId).get()).data();

  Future<String?> getUsername(String userId) async =>
      (await getUser(userId))?['username'] as String?;

  Future<List<Map<String, dynamic>>> getUsersByIds(List<String> ids) async {
    if (ids.isEmpty) return const [];
    final snapshot = await _users.where('iduser', whereIn: ids).get();
    return snapshot.docs.map((d) => d.data()).toList();
  }

  Stream<List<String>> watchFavorites(String userId) =>
      _users.doc(userId).snapshots().map(
          (s) => List<String>.from(s.data()?['favorites'] ?? const []));

  Future<List<String>> getFavorites(String userId) async =>
      List<String>.from((await getUser(userId))?['favorites'] ?? const []);

  Future<bool> toggleFavorite(String userId, String dormId) async {
    final userDoc = _users.doc(userId);
    final userSnapshot = await userDoc.get();
    if (!userSnapshot.exists) return false;
    final favorites =
        List<dynamic>.from(userSnapshot.data()?['favorites'] ?? const []);
    final added = !favorites.contains(dormId);
    added ? favorites.add(dormId) : favorites.remove(dormId);
    await userDoc.update({'favorites': favorites});
    return added;
  }

  Future<List<Map<String, dynamic>>> getReviews(String dormId) async {
    final snapshot = await _firestore
        .collection('reviews')
        .where('dormitoryId', isEqualTo: dormId)
        .get();
    return snapshot.docs.map((doc) => {...doc.data(), 'id': doc.id}).toList();
  }

  Stream<List<Map<String, dynamic>>> watchReviews(String dormId) => _firestore
      .collection('reviews')
      .where('dormitoryId', isEqualTo: dormId)
      .snapshots()
      .map((s) => s.docs.map((doc) => {...doc.data(), 'id': doc.id}).toList());

  Future<String> uploadDormImage(File image) async {
    try {
      final fileName = image.path.split('/').last;
      final ref = _storage.ref().child('dormitory_images/$fileName');
      final snapshot = await ref.putFile(image);
      return await snapshot.ref.getDownloadURL();
    } catch (e) {
      debugPrint('Error uploading image: $e');
      return '';
    }
  }

  Future<String> createDormitory({
    required String ownerId,
    required Map<String, dynamic> data,
    required String welcomeMessage,
  }) async {
    final dormitoryRef = await _dormitories.add({
      ...data,
      'rating': 0,
      'submittedBy': ownerId,
    });
    final dormitoryId = dormitoryRef.id;

    final chatRoomId = HashService.sha256Hex('$ownerId$dormitoryId-room');
    await dormitoryRef.update({'chatRoomId': chatRoomId});
    await _firestore.collection('chatRooms').doc(chatRoomId).set({
      'chatRoomId': chatRoomId,
      'dormitoryId': dormitoryId,
      'ownerId': ownerId,
      'lastMessageTime': FieldValue.serverTimestamp(),
    });

    final chatGroupId = HashService.sha256Hex('$ownerId$dormitoryId-group');
    await dormitoryRef.update({'chatGroupId': chatGroupId});
    await _firestore.collection('chatGroups').doc(chatGroupId).set({
      'chatGroupId': chatGroupId,
      'dormitoryId': dormitoryId,
      'ownerId': ownerId,
      'lastMessageTime': FieldValue.serverTimestamp(),
    });

    await _firestore.collection('messages').add({
      'chatRoomId': chatRoomId,
      'chatGroupId': chatGroupId,
      'senderId': ownerId,
      'message': welcomeMessage,
      'timestamp': FieldValue.serverTimestamp(),
    });

    await _users.doc(ownerId).update({
      'chatRoomId': FieldValue.arrayUnion([chatRoomId]),
      'chatGroupId': chatGroupId,
    });
    return dormitoryId;
  }

  Future<DocumentSnapshot> getDormCurrent(String currentDormitoryId) async {
    try {
      final dormitoryDoc = await _dormitories.doc(currentDormitoryId).get();
      if (dormitoryDoc.exists) return dormitoryDoc;
      throw Exception('Dormitory not found!');
    } catch (e) {
      debugPrint('Error fetching dormitory data: $e');
      throw Exception('Failed to load dormitory data');
    }
  }
}
