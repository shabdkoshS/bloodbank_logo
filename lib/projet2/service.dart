// // services/auth_service.dart
// import 'package:blood_bank_logo/projet2/model_user.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AuthService {
//   final _auth = FirebaseAuth.instance;
//   final _db = FirebaseFirestore.instance;

//   Future<void> registerUser({
//     required String email,
//     required String password,
//     required AppUser user,
//   }) async {
//     final cred = await _auth.createUserWithEmailAndPassword(
//       email: email,
//       password: password,
//     );

//     await _db.collection("users").doc(cred.user!.uid).set(user.toMap());
//   }

//   Future<AppUser?> getCurrentUserProfile() async {
//     final id = _auth.currentUser?.uid;
//     if (id == null) return null;

//     final doc = await _db.collection("users").doc(id).get();
//     return AppUser.fromMap(doc.data()!);
//   }

//   Future<UserCredential> login(String email, String password) {
//     return _auth.signInWithEmailAndPassword(email: email, password: password);
//   }

//   Future<void> logout() => _auth.signOut();
// }
