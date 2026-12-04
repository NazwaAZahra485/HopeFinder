import 'dart:math' as math;
import '../models/gempa_bumi.dart';

class checkNearBandung {
  static const double bandungLat = -6.9175;
  static const double bandungLon = 107.6191;
  static const double radiusBumiKM = 6371.0;

  /// Returns jarak dari 2 koordinat
  static double jarakKM({
    required double lat1,
    required double lon1,
    required double lat2,
    required double lon2,
  }) {
    final dLat = _toRadians(lat2 - lat1);
    final dLon = _toRadians(lon2 - lon1);

    final a = math.sin(dLat / 2) * math.sin(dLat / 2) +
        math.cos(_toRadians(lat1)) *
            math.cos(_toRadians(lat2)) *
            math.sin(dLon / 2) *
            math.sin(dLon / 2);

    final c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));
    return radiusBumiKM * c;
  }

  // Menghitung jarak antara bandung dan lokasi gempa bumi
  static double jarakDariBandung(gempa_bumi quake) {
    return jarakKM(
      lat1: bandungLat,
      lon1: bandungLon,
      lat2: quake.latitude,
      lon2: quake.longitude,
    );
  }

  // Menghitung radian
  static double _toRadians(double degrees) => degrees * (math.pi / 180.0);

  // Notice nyala kalo gempa di sekitar, terasa, atau ada di dalam daerah Bandung
  static bool alertIfBandung(
    gempa_bumi quake, {
    double maxRadiusKm = 150.0,
    double minMagnitude = 4.5,
  }) {
    if (quake.isBandung) return true;
    final dist = jarakDariBandung(quake);
    return dist <= maxRadiusKm && quake.magnitude >= minMagnitude;
  }
}