// // screens/request_status.dart
// import 'package:blood_bank_logo/projet2/donor/acptr_service.dart';
// import 'package:flutter/material.dart';

// class RequestStatusScreen extends StatelessWidget {
//   final _service = AcceptorService();

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("My Requests")),
//       body: StreamBuilder(
//         stream: _service.myRequests(),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return Center(child: CircularProgressIndicator());
//           final req = snapshot.data!;
//           if (req.isEmpty) return Center(child: Text("No active requests"));

//           return ListView.builder(
//             itemCount: req.length,
//             itemBuilder: (_, i) {
//               final r = req[i];
//               return ListTile(
//                 title: Text("Blood Group: ${r["bloodGroup"]}"),
//                 subtitle: Text("Status: ${r["status"].toUpperCase()}"),
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
