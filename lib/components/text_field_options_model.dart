import '/flutter_flow/flutter_flow_util.dart';
import 'text_field_options_widget.dart' show TextFieldOptionsWidget;
import 'package:flutter/material.dart';

class TextFieldOptionsModel extends FlutterFlowModel<TextFieldOptionsWidget> {
  ///  State fields for stateful widgets in this component.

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
