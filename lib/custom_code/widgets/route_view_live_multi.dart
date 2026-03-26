// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
// Imports other custom widgets
// Imports custom actions
// Imports custom functions
import 'package:flutter/material.dart';
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!


import 'package:flutter/foundation.dart';
import 'package:flutter_polyline_points/flutter_polyline_points.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart' hide LatLng;
import 'package:google_maps_flutter/google_maps_flutter.dart' as latlng;
// FIX 1: Added min and max to the import so _fitBounds works
import 'dart:async';
import 'package:geolocator/geolocator.dart';

class RouteViewLiveMulti extends StatefulWidget {
  const RouteViewLiveMulti({
    super.key,
    this.width,
    this.height,
    required this.coordinates,
    this.lineColor = Colors.black,
    required this.iOSGoogleMapsApiKey,
    required this.androidGoogleMapsApiKey,
    required this.webGoogleMapsApiKey,
    required this.rideDetailsReference,
    required this.addresses,
  });

  final double? height;
  final double? width;
  final List<LatLng> coordinates;
  final Color lineColor;
  final String iOSGoogleMapsApiKey;
  final String androidGoogleMapsApiKey;
  final String webGoogleMapsApiKey;
  final DocumentReference rideDetailsReference;
  final List<String> addresses;

  @override
  State<RouteViewLiveMulti> createState() => _RouteViewLiveMultiState();
}

class _RouteViewLiveMultiState extends State<RouteViewLiveMulti> {
  late CameraPosition _initialCameraPosition;
  GoogleMapController? mapController;
  Set<Marker> markers = {};
  Map<PolylineId, Polyline> polylines = {};

  Position? _currentDevicePosition;
  StreamSubscription<Position>? _locationSubscription;
  bool _isFirstLocationUpdate = true;

  String get googleMapsApiKey {
    if (kIsWeb) {
      return widget.webGoogleMapsApiKey;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
        return '';
      case TargetPlatform.iOS:
        return widget.iOSGoogleMapsApiKey;
      case TargetPlatform.android:
        return widget.androidGoogleMapsApiKey;
      default:
        return widget.webGoogleMapsApiKey;
    }
  }

  @override
  void initState() {
    super.initState();
    _initializeCamera();
    _initLocationService();
  }

  @override
  void dispose() {
    _locationSubscription?.cancel();
    super.dispose();
  }

  void _initializeCamera() {
    if (widget.coordinates.isNotEmpty) {
      _initialCameraPosition = CameraPosition(
        target: latlng.LatLng(
          widget.coordinates.first.latitude,
          widget.coordinates.first.longitude,
        ),
        zoom: 14,
      );
    } else {
      _initialCameraPosition = const CameraPosition(
        target: latlng.LatLng(0.0, 0.0),
        zoom: 2,
      );
    }
  }

  Future<void> _initLocationService() async {
    bool serviceEnabled;
    LocationPermission permission;

    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      return;
    }

    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      return;
    }

    Position position = await Geolocator.getCurrentPosition();
    if (mounted) {
      setState(() {
        _currentDevicePosition = position;
      });
    }

    _locationSubscription = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 25, // OPTIMIZATION: Increased to 25m to save API calls
      ),
    ).listen((Position position) {
      if (mounted) {
        setState(() {
          _currentDevicePosition = position;
        });
        _updateMap();
      }
    });
  }

  Future<void> _updateMap() async {
    if (_currentDevicePosition == null || widget.coordinates.isEmpty) return;

    final devicePos = _currentDevicePosition!;

    // Logic: Route to the very first point in the list (The next stop)
    final nextStop = widget.coordinates.first;

    Set<Marker> newMarkers = {};
    Map<PolylineId, Polyline> newPolylines = {};
    List<latlng.LatLng> allPoints = [];

    // 1. Add Device Marker (The User)
    final deviceLatLng = latlng.LatLng(devicePos.latitude, devicePos.longitude);
    newMarkers.add(Marker(
      markerId: const MarkerId('current_device'),
      position: deviceLatLng,
      icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      infoWindow: const InfoWindow(title: 'My Location'),
    ));
    allPoints.add(deviceLatLng);

    // FIX 2: Loop through ALL coordinates to show all stops
    for (int i = 0; i < widget.coordinates.length; i++) {
      final point = widget.coordinates[i];
      final pointLatLng = latlng.LatLng(point.latitude, point.longitude);

      // Safety check for address list index
      String addressSnippet = '';
      if (i < widget.addresses.length) {
        addressSnippet = widget.addresses[i];
      }

      newMarkers.add(Marker(
        markerId: MarkerId('destination_$i'),
        position: pointLatLng,
        infoWindow: InfoWindow(
          title: i == 0 ? 'Next Stop' : 'Stop ${i + 1}',
          snippet: addressSnippet,
        ),
        icon: BitmapDescriptor
            .defaultMarker, // You can customize color per stop here
      ));
      allPoints.add(pointLatLng);
    }

    // 3. Create Live Route: Device -> Next Stop ONLY
    // We only route to the first point to save performance/cost.
    final route = await _createPolyline(
      devicePos.latitude,
      devicePos.longitude,
      nextStop.latitude,
      nextStop.longitude,
    );

    if (route.isNotEmpty) {
      const polylineId = PolylineId('route_device_to_next');
      newPolylines[polylineId] = Polyline(
        polylineId: polylineId,
        color: widget.lineColor,
        points: route,
        width: 5,
      );
      // We don't add route points to 'allPoints' for bounds
      // because it might zoom out too much if the route is twisty.
    }

    if (mounted) {
      setState(() {
        markers = newMarkers;
        polylines = newPolylines;
      });
    }

    if (_isFirstLocationUpdate &&
        mapController != null &&
        allPoints.isNotEmpty) {
      _isFirstLocationUpdate = false;
      _fitBounds(allPoints);
    }
  }

  void _fitBounds(List<latlng.LatLng> points) {
    if (points.isEmpty) return;
    double minLat = points.first.latitude;
    double minLng = points.first.longitude;
    double maxLat = points.first.latitude;
    double maxLng = points.first.longitude;

    for (final point in points) {
      minLat = min(minLat, point.latitude);
      minLng = min(minLng, point.longitude);
      maxLat = max(maxLat, point.latitude);
      maxLng = max(maxLng, point.longitude);
    }

    mapController?.animateCamera(CameraUpdate.newLatLngBounds(
      LatLngBounds(
        southwest: latlng.LatLng(minLat, minLng),
        northeast: latlng.LatLng(maxLat, maxLng),
      ),
      100,
    ));
  }

  Future<List<latlng.LatLng>> _createPolyline(
    double startLatitude,
    double startLongitude,
    double destinationLatitude,
    double destinationLongitude,
  ) async {
    // ADD THIS LINE: This defines the variable that was missing
    PolylinePoints polylinePoints = PolylinePoints();

    // Use the NEW version 2.0+ syntax for the request
    PolylineResult result = await polylinePoints.getRouteBetweenCoordinates(
      googleApiKey: googleMapsApiKey,
      request: PolylineRequest(
        origin: PointLatLng(startLatitude, startLongitude),
        destination: PointLatLng(destinationLatitude, destinationLongitude),
        mode: TravelMode.driving,
      ),
    );

    List<latlng.LatLng> polylineCoordinates = [];
    if (result.points.isNotEmpty) {
      for (final point in result.points) {
        polylineCoordinates.add(latlng.LatLng(point.latitude, point.longitude));
      }
    }
    return polylineCoordinates;
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: GoogleMap(
        markers: markers,
        polylines: Set<Polyline>.of(polylines.values),
        initialCameraPosition: _initialCameraPosition,
        mapType: MapType.normal,
        myLocationEnabled: true,
        myLocationButtonEnabled: true,
        zoomGesturesEnabled: true,
        zoomControlsEnabled: false,
        onMapCreated: (GoogleMapController controller) {
          mapController = controller;
          if (_currentDevicePosition != null) {
            _updateMap();
          }
        },
      ),
    );
  }
}
