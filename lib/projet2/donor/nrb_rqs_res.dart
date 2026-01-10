// // screens/donor_requests.dart
// import 'package:blood_bank_logo/projet2/donor/donor_colecor.dart';
// import 'package:flutter/material.dart';

// class DonorRequestsScreen extends StatelessWidget {
//   final String bloodGroup;
//   DonorRequestsScreen({required this.bloodGroup});

//   final _service = DonorService();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Nearby Blood Requests")),
//       body: StreamBuilder(
//         stream: _service.nearbyRequests(bloodGroup),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

//           final requests = snapshot.data!;
//           if (requests.isEmpty) return Center(child: Text("No nearby requests"));

//           return ListView.builder(
//             itemCount: requests.length,
//             itemBuilder: (_, i) {
//               final r = requests[i];
//               return Card(
//                 child: ListTile(
//                   title: Text("Needed: ${r["bloodGroup"]}"),
//                   subtitle: Text("Location: ${r["location"]}"),
//                   trailing: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       IconButton(
//                         icon: Icon(Icons.check),
//                         onPressed: () => _service.respondToRequest(r["id"], "accepted"),
//                       ),
//                       IconButton(
//                         icon: Icon(Icons.close),
//                         onPressed: () => _service.respondToRequest(r["id"], "declined"),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
