import '/backend/backend.dart';
import '/components/appbar_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'profile_create_widget.dart' show ProfileCreateWidget;
import 'package:flutter/material.dart';

class ProfileCreateModel extends FlutterFlowModel<ProfileCreateWidget> {
  ///  Local state fields for this page.

  String? idCard;

  String? vehicleReg;

  String? insuranceCard;

  String? driversLicense;

  String? vehiclePhoto;

  String? plateNo;

  String? vehicleSize;

  String? vehicleType;

  String? makeModel;

  String? vehicleYear;

  String? insuranceProvider;

  String? insurancePolicy;

  String? insuranceExpiration;

  String? prefDelivery;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  bool isDataUploading_uploadData8ss2552 = false;
  FFUploadedFile uploadedLocalFile_uploadData8ss2552 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData8ss2552 = '';

  // State field(s) for yourDislayName widget.
  FocusNode? yourDislayNameFocusNode;
  TextEditingController? yourDislayNameTextController;
  String? Function(BuildContext, String?)?
      yourDislayNameTextControllerValidator;
  String? _yourDislayNameTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'uwlc7wpi' /* Display Name is required */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        '4qcxw45p' /* Display name needs to be longe... */,
      );
    }

    if (!RegExp(kTextValidatorUsernameRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'ed8famd4' /* Incorrect Format */,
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
  // State field(s) for ChoiceChipsPM widget.
  FormFieldController<List<String>>? choiceChipsPMValueController;
  String? get choiceChipsPMValue =>
      choiceChipsPMValueController?.value?.firstOrNull;
  set choiceChipsPMValue(String? val) =>
      choiceChipsPMValueController?.value = val != null ? [val] : [];
  // Stores action output result for [Validate Form] action in Button-Create widget.
  bool? formValidate;
  // Stores action output result for [Backend Call - Create Document] action in Button-Create widget.
  TrucksRecord? truckref;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
    yourDislayNameTextControllerValidator =
        _yourDislayNameTextControllerValidator;
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    yourDislayNameFocusNode?.dispose();
    yourDislayNameTextController?.dispose();

    yourEmailFocusNode?.dispose();

    yourNumberFocusNode?.dispose();
    yourNumberTextController?.dispose();
  }
}
