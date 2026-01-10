// // services/donor_service.dart
// import 'package:blood_bank_logo/projet2/model_user.dart';
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class DonorService {
//   final _db = FirebaseFirestore.instance;
//   final _auth = FirebaseAuth.instance;

//   Future<void> saveDonorProfile(DonorProfile donor) async {
//     await _db.collection("users").doc(donor.id).update({
//       "bloodGroup": donor.bloodGroup,
//       "role": "donor",
//       "donorProfile": donor.toMap(),
//     });
//   }

//   Future<void> updateAvailability(bool status) async {
//     final id = _auth.currentUser!.uid;
//     await _db.collection("users").doc(id).update({
//       "donorProfile.isAvailable": status,
//     });
//   }

//   Stream<List<Map<String, dynamic>>> nearbyRequests(String bloodGroup) {
//     return _db
//         .collection("donor_requests")
//         .where("bloodGroup", isEqualTo: bloodGroup)
//         .where("status", isEqualTo: "pending")
//         .snapshots()
//         .map((s) => s.docs.map((d) => d.data()).toList());
//   }

//   Future<void> respondToRequest(String requestId, String response) async {
//     final id = _auth.currentUser!.uid;

//     await _db.collection("donor_requests").doc(requestId).update({
//       "status": response,
//       "donorId": id,
//     });
//   }
// }
