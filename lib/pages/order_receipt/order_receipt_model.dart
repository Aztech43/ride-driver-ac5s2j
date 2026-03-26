import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'order_receipt_widget.dart' show OrderReceiptWidget;
import 'package:flutter/material.dart';

class OrderReceiptModel extends FlutterFlowModel<OrderReceiptWidget> {
  ///  Local state fields for this page.

  DocumentReference? ridereff;

  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  // State field(s) for amentities widget.
  FormFieldController<List<String>>? amentitiesValueController;
  List<String>? get amentitiesValues => amentitiesValueController?.value;
  set amentitiesValues(List<String>? val) =>
      amentitiesValueController?.value = val;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for RatingBar widget.
  double? ratingBarValue;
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
    textFieldFocusNode?.dispose();
    textController?.dispose();

    sideMenuModel.dispose();
  }
}
