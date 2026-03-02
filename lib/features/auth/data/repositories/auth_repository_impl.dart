import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/user_model.dart';

class AuthRepositoryImpl implements AuthRepository {
  final FirebaseAuth _auth;
  final FirebaseFirestore _firestore;

  AuthRepositoryImpl(this._auth) : _firestore = FirebaseFirestore.instance;

  @override
  Future<UserEntity> signup(
    String email,
    String password,
    String role,
  ) async {
    final cred = await _auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = cred.user;

    if (user == null) {
      throw Exception("Signup failed");
    }

    await _firestore.collection('users').doc(user.uid).set({
      'email': email,
      'role': role,
      'createdAt': FieldValue.serverTimestamp(),
    });

    return UserModel(
      uid: user.uid,
      email: email,
      role: role,
    );
  }

  @override
  Future<UserEntity> login(
    String email,
    String password,
  ) async {
    final cred = await _auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );

    final user = cred.user;

    if (user == null) {
      throw Exception("Login failed");
    }

    final doc = await _firestore.collection('users').doc(user.uid).get();

    final data = doc.data();

    if (data == null) {
      throw Exception("User data not found in Firestore");
    }

    return UserModel.fromMap(doc.id, data);
  }

  @override
  Future<List<UserEntity>> getAllUsers() async {
    final snapshot = await _firestore.collection('users').get();

    return snapshot.docs.map((doc) {
      final data = doc.data();

      return UserModel.fromMap(doc.id, data);
    }).toList();
  }
}
