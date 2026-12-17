import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dorm_app/core/security/field_cipher.dart';

class AdminUserRemoteDataSource {
  AdminUserRemoteDataSource({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  Stream<List<QueryDocumentSnapshot<Map<String, dynamic>>>> watchByRole(
      String role) {
    return _users
        .where('role', isEqualTo: role)
        .snapshots()
        .map((snapshot) => snapshot.docs);
  }

  Stream<DocumentSnapshot<Map<String, dynamic>>> watchUser(String userId) {
    return _users.doc(userId).snapshots();
  }

  Future<void> deleteUser(String userId) => _users.doc(userId).delete();

  Future<void> blockUser(String userId) =>
      _users.doc(userId).update({'isBlocked': true});

  Future<void> updateUser(
    String userId, {
    required String fullname,
    required String phone,
    required String username,
  }) {
    return _users.doc(userId).update({
      'fullname': fullname,
      'numphone':
          FieldCipher.instance.encrypt(phone, field: EncryptedFields.phone),
      'username': username,
    });
  }
}
