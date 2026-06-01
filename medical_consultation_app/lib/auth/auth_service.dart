import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../services/firebase_service.dart';

class AuthService extends ChangeNotifier {
  User? get currentUser => FirebaseService.auth.currentUser;

  Future<UserCredential> signInWithEmail(String email, String password) {
    return FirebaseService.auth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<UserCredential> registerWithEmail(String email, String password) {
    return FirebaseService.auth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  Future<void> signOut() {
    return FirebaseService.auth.signOut();
  }
}
