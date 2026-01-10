// // services/acceptor_service.dart
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';

// class AcceptorService {
//   final _db = FirebaseFirestore.instance;
//   final _auth = FirebaseAuth.instance;

//   Stream<List<Map<String, dynamic>>> nearbyDonors(String bloodGroup) {
//     return _db
//         .collection("users")
//         .where("role", isEqualTo: "donor")
//         .where("bloodGroup", isEqualTo: bloodGroup)
//         .where("donorProfile.isAvailable", isEqualTo: true)
//         .snapshots()
//         .map((s) => s.docs.map((d) => d.data()).toList());
//   }

//   Future<void> sendRequest({
//     required String donorId,
//     required String bloodGroup,
//     required double lat,
//     required double lng,
//   }) async {
//     final id = _db.collection("donor_requests").doc().id;

//     await _db.collection("donor_requests").doc(id).set({
//       "id": id,
//       "donorId": donorId,
//       "acceptorId": _auth.currentUser!.uid,
//       "bloodGroup": bloodGroup,
//       "status": "pending",
//       "latitude": lat,
//       "longitude": lng,
//       "createdAt": DateTime.now(),
//     });
//   }

//   Stream<List<Map<String, dynamic>>> myRequests() {
//     final id = _auth.currentUser!.uid;
//     return _db
//         .collection("donor_requests")
//         .where("acceptorId", isEqualTo: id)
//         .snapshots()
//         .map((s) => s.docs.map((d) => d.data()).toList());
//   }
// }
