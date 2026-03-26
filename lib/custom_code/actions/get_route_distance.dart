// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
// Imports other custom actions
// Imports custom functions
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:math' as math;

import 'package:ff_commons/flutter_flow/lat_lng.dart';

double? getRouteDistance(
  LatLng? pickUpLocation,
  LatLng? dropOffLocation,
) {
  /// MODIFY CODE ONLY BELOW THIS LINE

  if (pickUpLocation == null || dropOffLocation == null) {
    return null;
  }

  const double earthRadius = 6371.0; // in kilometers

  // MATCHING SOLUTION 1: Add the tortuosity factor
  const double roadFactor = 1.4;

  double lat1 = pickUpLocation.latitude;
  double lon1 = pickUpLocation.longitude;
  double lat2 = dropOffLocation.latitude;
  double lon2 = dropOffLocation.longitude;

  double dLat = (lat2 - lat1) * (math.pi / 180);
  double dLon = (lon2 - lon1) * (math.pi / 180);

  double a = math.sin(dLat / 2) * math.sin(dLat / 2) +
      math.cos(lat1 * (math.pi / 180)) *
          math.cos(lat2 * (math.pi / 180)) *
          math.sin(dLon / 2) *
          math.sin(dLon / 2);

  double c = 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

  // Calculate straight distance
  double straightDistance = earthRadius * c;

  // Apply road factor
  double finalDistance = straightDistance * roadFactor;

  // Round to 2 decimal places (e.g., 12.56)
  return double.parse(finalDistance.toStringAsFixed(2));

  /// MODIFY CODE ONLY ABOVE THIS LINE
}
// Set your action name, define your arguments and return parameter,
// and then add the boilerplate code using the green button on the right!
