import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/appbar_component_widget.dart';
import '/components/empty/empty_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'home_widget.dart' show HomeWidget;
import 'package:flutter/material.dart';

class HomeModel extends FlutterFlowModel<HomeWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;

  /// Cached so [FutureBuilder] does not restart the query on every rebuild.
  Future<int>? _completedOrdersCountFuture;
  Future<int>? _todayCompletedOrdersCountFuture;
  Future<int>? _activeUnassignedOrdersCountFuture;

  Future<int> get completedOrdersCountFuture =>
      _completedOrdersCountFuture ??= queryOrdersRecordCount(
        queryBuilder: (ordersRecord) => ordersRecord
            .where(
              'assigned_driver_id',
              isEqualTo: currentUserReference,
            )
            .where(
              'status',
              isEqualTo: 'Complete',
            ),
      );

  Future<int> get todayCompletedOrdersCountFuture {
    return _todayCompletedOrdersCountFuture ??= () {
      final now = DateTime.now();
      final startOfToday = DateTime(now.year, now.month, now.day);
      return queryOrdersRecordCount(
        queryBuilder: (ordersRecord) => ordersRecord
            .where(
              'completed_on',
              isGreaterThanOrEqualTo: startOfToday,
            )
            .where(
              'completed_on',
              isLessThanOrEqualTo: getCurrentTimestamp,
            )
            .where(
              'assigned_driver_id',
              isEqualTo: currentUserReference,
            )
            .where(
              'status',
              isEqualTo: 'Complete',
            ),
      );
    }();
  }

  Future<int> get activeUnassignedOrdersCountFuture =>
      _activeUnassignedOrdersCountFuture ??= queryOrdersRecordCount(
        queryBuilder: (ordersRecord) => ordersRecord
            .where(
              'status',
              isEqualTo: 'Active',
            )
            .where(
              'is_driver_assigned',
              isEqualTo: false,
            ),
      );
  // Model for empty component.
  late EmptyModel emptyModel;
  // Model for SideMenu component.
  late SideMenuModel sideMenuModel;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
    emptyModel = createModel(context, () => EmptyModel());
    sideMenuModel = createModel(context, () => SideMenuModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    emptyModel.dispose();
    sideMenuModel.dispose();
  }
}
