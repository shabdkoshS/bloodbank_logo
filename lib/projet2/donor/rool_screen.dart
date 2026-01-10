// // screens/donor_enroll.dart
// import 'package:blood_bank_logo/projet2/donor/donor_colecor.dart';
// import 'package:blood_bank_logo/projet2/dps/locator.dart';
// import 'package:blood_bank_logo/projet2/model_user.dart';
// import 'package:flutter/material.dart';

// import 'package:firebase_auth/firebase_auth.dart';

// class DonorEnrollScreen extends StatefulWidget {
//   @override
//   State<DonorEnrollScreen> createState() => _DonorEnrollScreenState();
// }

// class _DonorEnrollScreenState extends State<DonorEnrollScreen> {
//   final _service = DonorService();
//   String bloodGroup = "A+";
//   bool isAvailable = true;

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Become a Donor")),
//       body: Padding(
//         padding: EdgeInsets.all(16),
//         child: Column(children: [
//           DropdownButtonFormField(
//             value: bloodGroup,
//             items: ["A+","A-","B+","B-","O+","O-","AB+","AB-"]
//                 .map((g) => DropdownMenuItem(value: g, child: Text(g)))
//                 .toList(),
//             onChanged: (v) => bloodGroup = v!,
//           ),
//           SwitchListTile(
//             value: isAvailable,
//             title: Text("Available to Donate"),
//             onChanged: (v) => setState(() => isAvailable = v),
//           ),
//           SizedBox(height: 16),
//           ElevatedButton(
//             onPressed: () async {
//               final pos = await getLocation();
//               final id = FirebaseAuth.instance.currentUser!.uid;

//               final donor = DonorProfile(
//                 id: id,
//                 bloodGroup: bloodGroup,
//                 isAvailable: isAvailable,
//                 latitude: pos.latitude,
//                 longitude: pos.longitude,
//               );

//               await _service.saveDonorProfile(donor);
//               ScaffoldMessenger.of(context).showSnackBar(
//                 SnackBar(content: Text("Donor profile saved")),
//               );
//             },
//             child: Text("Save"),
//           )
//         ]),
//       ),
//     );
//   }
// }
