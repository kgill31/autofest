import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_model.dart';

class AuthService {

  final FirebaseAuth _auth = FirebaseAuth.instance;

  final FirebaseFirestore _firestore =
      FirebaseFirestore.instance;

  Future<UserModel?> login(
      String email,
      String password,
      ) async {

    UserCredential credential =
    await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );

    User firebaseUser = credential.user!;

    DocumentSnapshot doc=
        await _firestore
            .collection("users")
            .doc(firebaseUser.uid)
            .get();

    if(doc.exists){
      return UserModel.fromMap(doc.data() as Map<String,dynamic>, doc.id);
    }
    return null;
  }

  Future<UserModel?> signUp({
    required String name,
    required String email,
    required String phone,
    required String password,
    required String state,
    required String city,
  }) async{
    UserCredential credential = await _auth.createUserWithEmailAndPassword(
        email: email.trim(),
        password: password
    );
    User firebaseUser = credential.user!;

    UserModel user = UserModel(
      uid: firebaseUser.uid,
      name: name,
      email: email,
      phone: phone,
      state: state,
      city: city,
      profileImage: '',
    );
    await _firestore
        .collection("users")
        .doc(user.uid)
        .set(user.toMap());
    return user;
  }

  Future<UserModel?> getCurrentUser() async {

    User? firebaseUser = _auth.currentUser;

    if (firebaseUser == null) return null;

    DocumentSnapshot doc = await _firestore
        .collection("users")
        .doc(firebaseUser.uid)
        .get();

    if (doc.exists) {
      return UserModel.fromMap(
        doc.data() as Map<String, dynamic>,
        doc.id,
      );
    }

    return null;
  }
}