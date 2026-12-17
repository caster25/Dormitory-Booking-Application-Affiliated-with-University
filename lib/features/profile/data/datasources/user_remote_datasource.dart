import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/security/field_cipher.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:path/path.dart' as p;

class FirestoreServiceUser {
  Stream<DocumentSnapshot> getUserStream(String userId) {
    return FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .snapshots();
  }

  Future<DocumentSnapshot> getUserData(String userId) async {
    return await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get();
  }

  Future<void> updateUserData(String userId, Map<String, dynamic> data) async {
    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .update(data);
    } catch (e) {
      debugPrint('$e');
    }
  }

  Future<String> uploadProfileImage(String userId, File image) async {
    final ref =
        FirebaseStorage.instance.ref('profiles/${p.basename(image.path)}');
    final snapshot = await ref.putFile(image);
    final url = await snapshot.ref.getDownloadURL();
    await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .update({'profilePictureURL': url});
    return url;
  }

  Future<void> updateProfile(
    String userId, {
    required String username,
    required String fullname,
    required String phone,
  }) =>
      FirebaseFirestore.instance.collection('users').doc(userId).update({
        'username': username,
        'fullname': fullname,
        'numphone':
            FieldCipher.instance.encrypt(phone, field: EncryptedFields.phone),
      });

  Future<void> updateDormitoryBooking(
      String dormitoryId, String userId, String chatRoomId) async {
    final ref =
        FirebaseFirestore.instance.collection('dormitories').doc(dormitoryId);
    await FirebaseFirestore.instance.runTransaction((tx) async {
      final data = (await tx.get(ref)).data() ?? const {};
      final usersBooked = List<dynamic>.from(data['usersBooked'] ?? const []);
      if (usersBooked.contains(userId)) return;
      final available = (data['availableRooms'] as num?)?.toInt() ?? 0;
      if (available <= 0) throw const NoRoomsAvailableException();
      tx.update(ref, {
        'availableRooms': available - 1,
        'usersBooked': FieldValue.arrayUnion([userId]),
        'chatRoomId': FieldValue.arrayUnion([chatRoomId]),
      });
    });
  }

  // อัปเดตข้อมูลผู้ใช้หลังการจอง
  Future<void> updateUserBooking(String userId, String dormitoryId,
      String chatRoomId, String chatGroupId) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'bookedDormitory': dormitoryId,
        'chatRoomId': FieldValue.arrayUnion([chatRoomId]),
        'chatGroupId': chatGroupId,
      });
    } catch (e) {
      debugPrint('Error updating user booking: $e');
    }
  }

  // สร้างข้อมูลห้องแชทใน chatRooms
  Future<void> createChatRoom(
      String chatRoomId, String userId, String dormitoryId) async {
    try {
      await FirebaseFirestore.instance
          .collection('chatRooms')
          .doc(chatRoomId)
          .set({
        'participants': [userId, dormitoryId],
        'createdAt': FieldValue.serverTimestamp(),
        'lastMessage': '',
        'lastMessageAt': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      debugPrint('Error creating chat room: $e');
    }
  }

  // เพิ่มการแจ้งเตือนการจองใน notifications
  Future<void> addBookingNotification(String userId, String dormitoryId) async {
    try {
      await FirebaseFirestore.instance.collection('notifications').add({
        'userId': userId,
        'dormitoryId': dormitoryId,
        'type': 'booking',
        'message': 'การจองหอพักสำเร็จ',
        'timestamp': FieldValue.serverTimestamp(),
        'status': 'unread',
      });
    } catch (e) {
      debugPrint('Error adding notification: $e');
    }
  }

  // อัปเดตข้อมูลการแจ้งเตือนในผู้ใช้
  Future<void> updateUserNotifications(
      String userId, String dormitoryId) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(userId).update({
        'notifications': FieldValue.arrayUnion([
          {
            'dormitoryId': dormitoryId,
            'type': 'booking',
            'timestamp': FieldValue.serverTimestamp(),
          }
        ]),
      });
    } catch (e) {
      debugPrint('Error updating user notifications: $e');
    }
  }

  Future<void> addReview({
    required String dormitoryId,
    required String userId,
    required String text,
    required double rating,
  }) async {
    try {
      await FirebaseFirestore.instance.collection('reviews').add({
        'dormId': dormitoryId,
        'user': dormitoryId,
        'date': DateTime.now().toIso8601String(),
        'text': text,
        'rating': rating,
        'timestamp': FieldValue.serverTimestamp(),
      });
    } catch (e) {
      throw Exception('Error adding review: $e');
    }
  }

  // ignore: unused_element
  Future<void> updateDormitoryReviews(String dormId) async {
    try {
      // ดึงข้อมูลรีวิวของหอพัก
      QuerySnapshot reviewsSnapshot = await FirebaseFirestore.instance
          .collection('reviews')
          .where('dormId', isEqualTo: dormId)
          .get();

      int reviewCount = reviewsSnapshot.size;
      double totalRating = 0.0;

      for (var doc in reviewsSnapshot.docs) {
        totalRating +=
            (doc.data() as Map<String, dynamic>)['rating']?.toDouble() ?? 0.0;
      }

      // คำนวณค่าเฉลี่ยคะแนน (เก็บเป็น double)
      double averageRating = reviewCount > 0 ? totalRating / reviewCount : 0.0;

      // อัปเดตข้อมูลใน Firestore
      await FirebaseFirestore.instance
          .collection('dormitories')
          .doc(dormId)
          .update({
        'reviewCount': reviewCount,
        'rating': averageRating,
      });
    } catch (e) {
      debugPrint('Error updating dormitory reviews: $e');
      throw Exception('Failed to update dormitory reviews.');
    }
  }
}

class NoRoomsAvailableException implements Exception {
  const NoRoomsAvailableException();

  @override
  String toString() => 'หอพักนี้ไม่มีห้องว่างแล้ว';
}
