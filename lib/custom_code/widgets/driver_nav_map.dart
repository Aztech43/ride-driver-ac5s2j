// Automatic FlutterFlow imports
import '/backend/backend.dart';
// Imports other custom widgets
// Imports custom actions
// Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart' as latlng2;

/// --- Helper: Converts FlutterFlow LatLng to latlong2.LatLng ---
extension FFtoLL on LatLng {
  latlng2.LatLng get asLL => latlng2.LatLng(latitude, longitude);
}

List<latlng2.LatLng> _ffListToLL(List<LatLng>? list) {
  if (list == null) return [];
  return list.map((e) => e.asLL).toList();
}

class DriverNavMap extends StatefulWidget {
  const DriverNavMap({
    super.key,
    this.width,
    this.height,
    required this.driverLocation, // Current GPS from device
    required this.driverHeading, // Direction (0-360)
    required this.destinationLocation, // Final Drop-off point
    required this.routePoints, // The road-snapped polyline
    required this.routeColor, // Customizable route color
    this.zoomLevel = 17.0, // Default street-level zoom
  });

  final double? width;
  final double? height;
  final LatLng driverLocation;
  final double driverHeading;
  final LatLng destinationLocation;
  final List<LatLng>? routePoints;
  final Color routeColor;
  final double zoomLevel;

  @override
  State<DriverNavMap> createState() => _DriverNavMapState();
}

class _DriverNavMapState extends State<DriverNavMap> {
  late final MapController _mapController;

  @override
  void initState() {
    super.initState();
    _mapController = MapController();
  }

  @override
  void didUpdateWidget(DriverNavMap oldWidget) {
    super.didUpdateWidget(oldWidget);

    // AUTO-FOLLOW LOGIC
    // Whenever the driver moves or turns, re-center the camera
    if (widget.driverLocation != oldWidget.driverLocation ||
        widget.driverHeading != oldWidget.driverHeading) {
      _lockCameraToDriver();
    }
  }

  void _lockCameraToDriver() {
    // moveAndRotate ensures the car is centered and the map rotates with the driver
    _mapController.moveAndRotate(
      widget.driverLocation.asLL,
      widget.zoomLevel,
      widget.driverHeading,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: FlutterMap(
        mapController: _mapController,
        options: MapOptions(
          initialCenter: widget.driverLocation.asLL,
          initialZoom: widget.zoomLevel,
          initialRotation: widget.driverHeading,
          interactionOptions: const InteractionOptions(
            // Minimal interactions to keep driver focused
            flags: InteractiveFlag.pinchZoom | InteractiveFlag.drag,
          ),
        ),
        children: [
          // 1. Clean Light Mode Tiles
          TileLayer(
            urlTemplate:
                'https://{s}.basemaps.cartocdn.com/rastertiles/voyager/{z}/{x}/{y}{r}.png',
            subdomains: const ['a', 'b', 'c'],
          ),

          // 2. The Road Path
          if (widget.routePoints != null && widget.routePoints!.isNotEmpty)
            PolylineLayer(
              polylines: [
                Polyline(
                  points: _ffListToLL(widget.routePoints),
                  color: widget.routeColor,
                  strokeWidth: 6.0,
                ),
              ],
            ),

          // 3. Markers
          MarkerLayer(
            markers: [
              // DESTINATION MARKER
              Marker(
                point: widget.destinationLocation.asLL,
                width: 45,
                height: 45,
                child: const Icon(
                  Icons.location_on,
                  color: Colors.redAccent,
                  size: 45,
                ),
              ),

              // DRIVER MARKER — map is already rotated to [driverHeading]; keep
              // icon upright so it points to the top of the screen (direction of travel).
              Marker(
                point: widget.driverLocation.asLL,
                width: 60,
                height: 60,
                child: const Icon(
                  Icons.navigation,
                  color: Colors.blueAccent,
                  size: 45,
                ),
              ),
            ],
          ),

          const RichAttributionWidget(
            attributions: [TextSourceAttribution('OpenStreetMap contributors')],
          ),
        ],
      ),
    );
  }
}
// Set your widget name, define your parameter, and then add the
// boilerplate code using the green button on the right!
