import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';


abstract class AuthRemoteDataSource {
  /// Calls Firebase [signInWithEmailAndPassword]
  Future<UserCredential> login(String email, String password);

  /// Calls Firebase [createUserWithEmailAndPassword]
  Future<void> register(String email, String password, String name, String phone);

  /// Calls Firebase [signOut]
  Future<void> logout();

  /// Exposes the Firebase [authStateChanges] stream
  Stream<bool> get authStateChanges;
}

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final FirebaseAuth firebaseAuth;
  final FirebaseFirestore firestore;

  AuthRemoteDataSourceImpl({required this.firebaseAuth, required this.firestore});

  @override
  Future<UserCredential> login(String email, String password) async {
    return await firebaseAuth.signInWithEmailAndPassword(
      email: email,
      password: password,
    );
  }

  @override
  Future<void> register(String email, String password, String name, String phoneNumber) async {
    // 1. Create the user in Firebase Auth
    final credential = await firebaseAuth.createUserWithEmailAndPassword(
      email: email,
      password: password,
    );

    // 2. Add extra data to Firestore
    if (credential.user != null) {
      await firestore.collection('users').doc(credential.user!.uid).set({
        'uid': credential.user!.uid,
        'email': email,
        'name': name,
        'phoneNumber': phoneNumber,
        "role":'user',
        'createdAt': FieldValue.serverTimestamp(),
      });
    }
  }



  @override
  Future<void> logout() async {
    await firebaseAuth.signOut();
  }

  @override
  Stream<bool> get authStateChanges =>
      firebaseAuth.authStateChanges().map((user) => user != null);
}