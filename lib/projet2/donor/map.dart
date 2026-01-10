// // screens/acceptor_map_view.dart
// import 'package:blood_bank_logo/projet2/donor/acptr_service.dart';
// import 'package:flutter/material.dart';
// import 'package:google_maps_flutter/google_maps_flutter.dart';

// class AcceptorMapView extends StatelessWidget {
//   final String bloodGroup;
//   final _service = AcceptorService();

//   AcceptorMapView({required this.bloodGroup});

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text("Nearby Donors Map")),
//       body: StreamBuilder(
//         stream: _service.nearbyDonors(bloodGroup),
//         builder: (context, snapshot) {
//           if (!snapshot.hasData) return Center(child: CircularProgressIndicator());

//           final donors = snapshot.data!;
//           final markers = donors.map((d) {
//             final p = d["donorProfile"];
//             return Marker(
//               markerId: MarkerId(d["uid"]),
//               position: LatLng(p["latitude"], p["longitude"]),
//               infoWindow: InfoWindow(title: "Donor ${d["bloodGroup"]}"),
//             );
//           }).toSet();

//           return GoogleMap(
//             initialCameraPosition: CameraPosition(
//               target: markers.first.position,
//               zoom: 13,
//             ),
//             markers: markers,
//             myLocationEnabled: true,
//           );
//         },
//       ),
//     );
//   }
// }
