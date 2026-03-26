// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
// Imports other custom actions
// Imports custom functions
import 'package:flutter/material.dart';
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'dart:convert';
import 'package:http/http.dart' as http;

Future<List<LatLng>> getRoadRoute(
  LatLng start,
  LatLng end,
) async {
  // Token injected at build time via --dart-define=MAPBOX_TOKEN=pk.eyJ1...
  const String accessToken =
      String.fromEnvironment('MAPBOX_TOKEN', defaultValue: '');

  if (accessToken.isEmpty) {
    debugPrint('MAPBOX_TOKEN not configured — falling back to straight line.');
    return [start, end];
  }

  final url = Uri.parse(
      'https://api.mapbox.com/directions/v5/mapbox/driving/'
      '${start.longitude},${start.latitude};${end.longitude},${end.latitude}'
      '?geometries=geojson&access_token=$accessToken');

  try {
    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);

      if (data['routes'] == null || (data['routes'] as List).isEmpty) {
        return [start, end];
      }

      final geometry = data['routes'][0]['geometry'];
      if (geometry == null || geometry['coordinates'] == null) {
        return [start, end];
      }

      final List<dynamic> coords = geometry['coordinates'];

      // Mapbox gives [Long, Lat]. FlutterFlow needs LatLng(Lat, Long).
      List<LatLng> routePoints = coords.map((c) {
        return LatLng(c[1].toDouble(), c[0].toDouble());
      }).toList();

      return routePoints;
    } else {
      debugPrint('Mapbox API Error: ${response.statusCode}');
      return [start, end];
    }
  } catch (e) {
    debugPrint('Error fetching road route: $e');
    return [start, end];
  }
}
