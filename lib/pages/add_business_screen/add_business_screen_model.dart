import '/flutter_flow/flutter_flow_util.dart';
import 'add_business_screen_widget.dart' show AddBusinessScreenWidget;
import 'package:flutter/material.dart';

class AddBusinessScreenModel extends FlutterFlowModel<AddBusinessScreenWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
