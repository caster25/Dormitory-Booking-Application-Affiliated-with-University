import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';

class UserNotFoundException implements Exception {
  const UserNotFoundException();
}

class IssueReportDataSource {
  IssueReportDataSource({FirebaseFirestore? firestore, FirebaseStorage? storage})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  final FirebaseFirestore _firestore;
  final FirebaseStorage _storage;

  Future<void> submit({
    required String userId,
    required String issue,
    required String description,
    required List<File> images,
  }) async {
    final user = (await _firestore.collection('users').doc(userId).get()).data();
    if (user == null) throw const UserNotFoundException();

    final imageUrls = <String>[];
    for (final image in images) {
      final name =
          '${DateTime.now().millisecondsSinceEpoch}_${image.path.split('/').last}';
      final snapshot =
          await _storage.ref().child('issue_images/$name').putFile(image);
      imageUrls.add(await snapshot.ref.getDownloadURL());
    }

    await _firestore.collection('issues').add({
      'userId': userId,
      'username': user['username'] ?? 'Unknown',
      'fullname': user['fullname'] ??
          '${user['firstname'] ?? ''} ${user['lastname'] ?? ''}'.trim(),
      'role': user['role'] ?? 'User',
      'issue': issue,
      'description': description,
      'images': imageUrls,
      'timestamp': FieldValue.serverTimestamp(),
    });
  }
}
