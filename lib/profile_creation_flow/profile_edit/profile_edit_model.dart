import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'profile_edit_widget.dart' show ProfileEditWidget;
import 'package:flutter/material.dart';

class ProfileEditModel extends FlutterFlowModel<ProfileEditWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  bool isDataUploading_uploadData8ss255 = false;
  FFUploadedFile uploadedLocalFile_uploadData8ss255 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData8ss255 = '';

  // State field(s) for yourDislayName widget.
  FocusNode? yourDislayNameFocusNode;
  TextEditingController? yourDislayNameTextController;
  String? Function(BuildContext, String?)?
      yourDislayNameTextControllerValidator;
  String? _yourDislayNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'k6ntvmcc' /* Display Name is required */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'jskvccah' /* Display name needs to be longe... */,
      );
    }

    return null;
  }

  // State field(s) for yourEmail widget.
  final yourEmailKey = GlobalKey();
  FocusNode? yourEmailFocusNode;
  TextEditingController? yourEmailTextController;
  String? yourEmailSelectedOption;
  String? Function(BuildContext, String?)? yourEmailTextControllerValidator;
  // State field(s) for yourNumber widget.
  FocusNode? yourNumberFocusNode;
  TextEditingController? yourNumberTextController;
  String? Function(BuildContext, String?)? yourNumberTextControllerValidator;
  // Stores action output result for [Validate Form] action in Button-Create widget.
  bool? formValidate;
  // Model for SideMenu component.
  late SideMenuModel sideMenuModel;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
    yourDislayNameTextControllerValidator =
        _yourDislayNameTextControllerValidator;
    sideMenuModel = createModel(context, () => SideMenuModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    yourDislayNameFocusNode?.dispose();
    yourDislayNameTextController?.dispose();

    yourEmailFocusNode?.dispose();

    yourNumberFocusNode?.dispose();
    yourNumberTextController?.dispose();

    sideMenuModel.dispose();
  }
}
