// utils/distance_util.dart
import 'dart:math';

double distanceKm(lat1, lon1, lat2, lon2) {
  const R = 6371; // Earth radius in km
  final dLat = (lat2 - lat1) * pi / 180;
  final dLon = (lon2 - lon1) * pi / 180;

  final a = sin(dLat/2) * sin(dLat/2) +
      cos(lat1*pi/180) * cos(lat2*pi/180) *
      sin(dLon/2) * sin(dLon/2);

  final c = 2 * atan2(sqrt(a), sqrt(1-a));
  return R * c;
}
