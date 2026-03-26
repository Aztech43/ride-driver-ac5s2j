import '/components/appbar_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'gatepass_widget.dart' show GatepassWidget;
import 'package:flutter/material.dart';

class GatepassModel extends FlutterFlowModel<GatepassWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
  }
}
