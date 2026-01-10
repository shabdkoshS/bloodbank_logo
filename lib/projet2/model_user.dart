// // models/user_model.dart
// class AppUser {
//   final String id;
//   final String name;
//   final String phone;
//   final String bloodGroup;
//   final String location;
//   final String role;
//    // donor | acceptor | admin

//   AppUser({
//     required this.id,
//     required this.name,
//     required this.phone,
//     required this.bloodGroup,
//     required this.location,
//     required this.role,
//   });

//   Map<String, dynamic> toMap() => {
//         "id": id,
//         "name": name,
//         "contact": phone,
//         "bloodGroup": bloodGroup,
//         "location": location,
//         "role": role,
//       };

//   factory AppUser.fromMap(Map<String, dynamic> m) => AppUser(
//         id: m["id"],
//         name: m["name"],
//         phone: m["phone"],
//         bloodGroup: m["bloodGroup"],
//         location: m["location"],
//         role: m["role"],
//       );

//   copyWith({required String id}) {}
// }
// // models/donor_model.dart
// class DonorProfile {
//   final String id;
//   final String bloodGroup;
//   final bool isAvailable;
//   final double latitude;
//   final double longitude;

//   DonorProfile({
//     required this.id,
//     required this.bloodGroup,
//     required this.isAvailable,
//     required this.latitude,
//     required this.longitude,
//   });

//   Map<String, dynamic> toMap() => {
//         "id": id,
//         "bloodGroup": bloodGroup,
//         "isAvailable": isAvailable,
//         "latitude": latitude,
//         "longitude": longitude,
//       };

//   factory DonorProfile.fromMap(Map<String, dynamic> m) => DonorProfile(
//         id: m["id"],
//         bloodGroup: m["bloodGroup"],
//         isAvailable: m["isAvailable"],
//         latitude: (m["latitude"] ?? 0).toDouble(),
//         longitude: (m["longitude"] ?? 0).toDouble(),
//       );
// }
// // models/request_model.dart
// class BloodRequest {
//   final String id;
//   final String donorId;
//   final String acceptorId;
//   final String bloodGroup;
//   final String status; // pending | accepted | declined
//   final double latitude;
//   final double longitude;

//   BloodRequest({
//     required this.id,
//     required this.donorId,
//     required this.acceptorId,
//     required this.bloodGroup,
//     required this.status,
//     required this.latitude,
//     required this.longitude,
//   });

//   Map<String, dynamic> toMap() => {
//         "id": id,
//         "donorId": donorId,
//         "acceptorId": acceptorId,
//         "bloodGroup": bloodGroup,
//         "status": status,
//         "latitude": latitude,
//         "longitude": longitude,
//       };
// }
