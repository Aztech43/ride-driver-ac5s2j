import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/instant_timer.dart';
import '/index.dart';
import 'user_location_page_widget.dart' show UserLocationPageWidget;
import 'package:flutter/material.dart';

class UserLocationPageModel extends FlutterFlowModel<UserLocationPageWidget> {
  ///  Local state fields for this page.

  bool reportButton = false;

  dynamic currentSelectedOrder;

  List<LatLng> currentRoute = [];
  void addToCurrentRoute(LatLng item) => currentRoute.add(item);
  void removeFromCurrentRoute(LatLng item) => currentRoute.remove(item);
  void removeAtIndexFromCurrentRoute(int index) => currentRoute.removeAt(index);
  void insertAtIndexInCurrentRoute(int index, LatLng item) =>
      currentRoute.insert(index, item);
  void updateCurrentRouteAtIndex(int index, Function(LatLng) updateFn) =>
      currentRoute[index] = updateFn(currentRoute[index]);

  String photo = 'n/a';

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - Read Document] action in UserLocationPage widget.
  OrdersRecord? rideDetails;
  InstantTimer? heartBeat;
  // Stores action output result for [Custom Action - getRoadRoute] action in UserLocationPage widget.
  List<LatLng>? snappingPoints;
  // Stores action output result for [Custom Action - getRouteDistance] action in UserLocationPage widget.
  double? routeDist;

  // Concurrency guard for the heartbeat timer
  bool heartbeatRunning = false;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    heartBeat?.cancel();
  }
}
