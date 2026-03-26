import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'more_orders_widget.dart' show MoreOrdersWidget;
import 'package:flutter/material.dart';

class MoreOrdersModel extends FlutterFlowModel<MoreOrdersWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  // Model for SideMenu component.
  late SideMenuModel sideMenuModel;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
    sideMenuModel = createModel(context, () => SideMenuModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    sideMenuModel.dispose();
  }
}
