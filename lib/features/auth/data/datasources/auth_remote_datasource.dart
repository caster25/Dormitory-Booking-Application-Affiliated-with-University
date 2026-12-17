import 'package:dorm_app/features/auth/domain/entities/user_role.dart';
import 'package:dorm_app/features/profile/data/models/user_profile_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class AuthService {
  AuthService({FirebaseAuth? auth, FirebaseFirestore? firestore})
      : _auth = auth ?? FirebaseAuth.instance,
        _usersCollection =
            (firestore ?? FirebaseFirestore.instance).collection('users');

  final FirebaseAuth _auth;
  final CollectionReference _usersCollection;

  User? get currentUser => _auth.currentUser;

  Stream<User?> authStateChanges() => _auth.authStateChanges();

  Future<User?> signIn({required String email, required String password}) async {
    final credential = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
    return credential.user;
  }

  Future<void> signOut() => _auth.signOut();

  Future<bool> reauthenticate(String password) async {
    final user = _auth.currentUser;
    final email = user?.email;
    if (user == null || email == null) return false;
    try {
      await user.reauthenticateWithCredential(
        EmailAuthProvider.credential(email: email, password: password),
      );
      return true;
    } on FirebaseAuthException {
      return false;
    }
  }

  Future<void> sendPasswordResetEmail(String email) =>
      _auth.sendPasswordResetEmail(email: email);

  Future<String?> getUserRole(String userId) async {
    final doc = await _usersCollection.doc(userId).get();
    if (!doc.exists) return null;
    final data = doc.data() as Map<String, dynamic>?;
    return data?['role'] as String?;
  }

  // User Registration
  Future<void> registerUser({
    required String email,
    required String password,
    required String username,
    required String fullname,
    required String numphone,
    UserRole role = UserRole.user,
  }) async {
    try {
      await _auth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      );

      var currentUser = _auth.currentUser;
      if (currentUser != null) {
        // Create a UserProfile instance
        UserProfile userProfile = UserProfile(
          idusers: currentUser.uid,
          email: email,
          username: username,
          fullname: fullname,
          numphone: numphone,
          role: role.name,
        );

        // Save user data to Firestore using UserProfile's toMap method
        await _usersCollection.doc(currentUser.uid).set(userProfile.toMap());
      }
    } on FirebaseAuthException {
      rethrow;
    }
  }
}
