import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<UserModel?> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String state,
    required String city,
  }) async {
    final UserCredential credential =
    await _auth.createUserWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final User firebaseUser = credential.user!;

    final UserModel user = UserModel(
      uid: firebaseUser.uid,
      name: name.trim(),
      email: email.trim(),
      phone: phone.trim(),
      state: state,
      city: city,
      profileImage: '',
    );

    await _firestore
        .collection('users')
        .doc(user.uid)
        .set(user.toMap());

    return user;
  }

  Future<UserModel?> login({
    required String email,
    required String password,
  }) async {
    final UserCredential credential =
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    final User? firebaseUser = credential.user;

    if (firebaseUser == null) {
      return null;
    }

    return getCurrentUser();
  }

  Future<UserModel?> getCurrentUser() async {
    final User? firebaseUser = _auth.currentUser;

    if (firebaseUser == null) {
      return null;
    }

    final DocumentSnapshot<Map<String, dynamic>> document =
    await _firestore
        .collection('users')
        .doc(firebaseUser.uid)
        .get();

    if (!document.exists || document.data() == null) {
      return null;
    }

    return UserModel.fromMap(
      document.data()!,
      document.id,
    );
  }

  Future<void> logout() async {
    await _auth.signOut();
  }
}