// services/location_matching_service.dart
import 'package:blood_bank_logo/projet2/permission/distance.dart';
import 'package:cloud_firestore/cloud_firestore.dart';


class LocationMatchingService {
  final _db = FirebaseFirestore.instance;

  Future<List<Map<String, dynamic>>> donorsWithinRadius({
    required double userLat,
    required double userLng,
    required String bloodGroup,
    required double radiusKm,
  }) async {
    final snap = await _db
        .collection("users")
        .where("role", isEqualTo: "donor")
        .where("bloodGroup", isEqualTo: bloodGroup)
        .where("donorProfile.isAvailable", isEqualTo: true)
        .get();

    final results = <Map<String, dynamic>>[];

    for (var d in snap.docs) {
      final p = d["donorProfile"];
      final dist = distanceKm(
        userLat, userLng,
        p["latitude"], p["longitude"],
      );

      if (dist <= radiusKm) {
        results.add({...d.data(), "distanceKm": dist});
      }
    }

    results.sort((a, b) => (a["distanceKm"]).compareTo(b["distanceKm"]));
    return results;
  }
}
