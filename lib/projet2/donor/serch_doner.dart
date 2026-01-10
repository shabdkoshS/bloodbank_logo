// // screens/acceptor_search.dart
// import 'package:blood_bank_logo/projet2/donor/acptr_service.dart';
// import 'package:blood_bank_logo/projet2/dps/locator.dart';
// import 'package:flutter/material.dart';

// class AcceptorSearchScreen extends StatefulWidget {
//   @override
//   State<AcceptorSearchScreen> createState() => _AcceptorSearchScreenState();
// }

// class _AcceptorSearchScreenState extends State<AcceptorSearchScreen> {
//   final _service = AcceptorService();
//   String bloodGroup = "A+";

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Find Donors")),
//       body: Column(
//         children: [
//           Padding(
//             padding: EdgeInsets.all(12),
//             child: DropdownButtonFormField(
//               value: bloodGroup,
//               items: ["A+","A-","B+","B-","O+","O-","AB+","AB-"]
//                   .map((g) => DropdownMenuItem(value: g, child: Text(g)))
//                   .toList(),
//               onChanged: (v) => setState(() => bloodGroup = v!),
//             ),
//           ),

//           Expanded(
//             child: StreamBuilder(
//               stream: _service.nearbyDonors(bloodGroup),
//               builder: (context, snapshot) {
//                 if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
//                 final donors = snapshot.data!;
//                 if (donors.isEmpty) return Center(child: Text("No donors found nearby"));

//                 return ListView.builder(
//                   itemCount: donors.length,
//                   itemBuilder: (_, i) {
//                     final d = donors[i];
//                     final profile = d["donorProfile"];

//                     return Card(
//                       child: ListTile(
//                         title: Text("Donor: ${d["name"] ?? "Anonymous"}"),
//                         subtitle: Text("Blood Group: ${d["bloodGroup"]}"),
//                         trailing: ElevatedButton(
//                           child: Text("Request"),
//                           onPressed: () async {
//                             final pos = await getLocation();
//                             await _service.sendRequest(
//                               donorId: d["uid"],
//                               bloodGroup: bloodGroup,
//                               lat: pos.latitude,
//                               lng: pos.longitude,
//                             );
//                             ScaffoldMessenger.of(context).showSnackBar(
//                               SnackBar(content: Text("Request sent")),
//                             );
//                           },
//                         ),
//                       ),
//                     );
//                   },
//                 );
//               },
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }
