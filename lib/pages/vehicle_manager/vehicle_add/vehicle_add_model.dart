import '/components/appbar_component_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'vehicle_add_widget.dart' show VehicleAddWidget;
import 'package:flutter/material.dart';

class VehicleAddModel extends FlutterFlowModel<VehicleAddWidget> {
  ///  Local state fields for this page.

  List<String> heavyVehicleList = [
    'Flatbed Truck',
    'Box truck',
    'Semi-Trailer Truck',
    'Refridgerated Truck',
    'Tanker',
    'Dump Truck',
    'Car Carrier',
    'Livestock'
  ];
  void addToHeavyVehicleList(String item) => heavyVehicleList.add(item);
  void removeFromHeavyVehicleList(String item) => heavyVehicleList.remove(item);
  void removeAtIndexFromHeavyVehicleList(int index) =>
      heavyVehicleList.removeAt(index);
  void insertAtIndexInHeavyVehicleList(int index, String item) =>
      heavyVehicleList.insert(index, item);
  void updateHeavyVehicleListAtIndex(int index, Function(String) updateFn) =>
      heavyVehicleList[index] = updateFn(heavyVehicleList[index]);

  List<String> lightVehicleList = ['Still'];
  void addToLightVehicleList(String item) => lightVehicleList.add(item);
  void removeFromLightVehicleList(String item) => lightVehicleList.remove(item);
  void removeAtIndexFromLightVehicleList(int index) =>
      lightVehicleList.removeAt(index);
  void insertAtIndexInLightVehicleList(int index, String item) =>
      lightVehicleList.insert(index, item);
  void updateLightVehicleListAtIndex(int index, Function(String) updateFn) =>
      lightVehicleList[index] = updateFn(lightVehicleList[index]);

  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  bool isDataUploading_uploadData1krVEh1 = false;
  FFUploadedFile uploadedLocalFile_uploadData1krVEh1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData1krVEh1 = '';

  // State field(s) for plateNumber widget.
  FocusNode? plateNumberFocusNode1;
  TextEditingController? plateNumberTextController1;
  String? Function(BuildContext, String?)? plateNumberTextController1Validator;
  // State field(s) for vehicleSize widget.
  String? vehicleSizeValue1;
  FormFieldController<String>? vehicleSizeValueController1;
  // State field(s) for vehicleType widget.
  String? vehicleTypeValue1;
  FormFieldController<String>? vehicleTypeValueController1;
  // State field(s) for makeModel widget.
  FocusNode? makeModelFocusNode1;
  TextEditingController? makeModelTextController1;
  String? Function(BuildContext, String?)? makeModelTextController1Validator;
  // State field(s) for vehicleYear widget.
  FocusNode? vehicleYearFocusNode1;
  TextEditingController? vehicleYearTextController1;
  String? Function(BuildContext, String?)? vehicleYearTextController1Validator;
  // State field(s) for insuranceProvider widget.
  FocusNode? insuranceProviderFocusNode1;
  TextEditingController? insuranceProviderTextController1;
  String? Function(BuildContext, String?)?
      insuranceProviderTextController1Validator;
  // State field(s) for insurancePolicy widget.
  FocusNode? insurancePolicyFocusNode1;
  TextEditingController? insurancePolicyTextController1;
  String? Function(BuildContext, String?)?
      insurancePolicyTextController1Validator;
  // State field(s) for insuranceExpiry widget.
  FocusNode? insuranceExpiryFocusNode1;
  TextEditingController? insuranceExpiryTextController1;
  String? Function(BuildContext, String?)?
      insuranceExpiryTextController1Validator;
  bool isDataUploading_uploadData1krVEh = false;
  FFUploadedFile uploadedLocalFile_uploadData1krVEh =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData1krVEh = '';

  // State field(s) for plateNumber widget.
  FocusNode? plateNumberFocusNode2;
  TextEditingController? plateNumberTextController2;
  String? Function(BuildContext, String?)? plateNumberTextController2Validator;
  // State field(s) for vehicleSize widget.
  String? vehicleSizeValue2;
  FormFieldController<String>? vehicleSizeValueController2;
  // State field(s) for vehicleType widget.
  String? vehicleTypeValue2;
  FormFieldController<String>? vehicleTypeValueController2;
  // State field(s) for makeModel widget.
  FocusNode? makeModelFocusNode2;
  TextEditingController? makeModelTextController2;
  String? Function(BuildContext, String?)? makeModelTextController2Validator;
  // State field(s) for vehicleYear widget.
  FocusNode? vehicleYearFocusNode2;
  TextEditingController? vehicleYearTextController2;
  String? Function(BuildContext, String?)? vehicleYearTextController2Validator;
  // State field(s) for insuranceProvider widget.
  FocusNode? insuranceProviderFocusNode2;
  TextEditingController? insuranceProviderTextController2;
  String? Function(BuildContext, String?)?
      insuranceProviderTextController2Validator;
  // State field(s) for insurancePolicy widget.
  FocusNode? insurancePolicyFocusNode2;
  TextEditingController? insurancePolicyTextController2;
  String? Function(BuildContext, String?)?
      insurancePolicyTextController2Validator;
  // State field(s) for insuranceExpiry widget.
  FocusNode? insuranceExpiryFocusNode2;
  TextEditingController? insuranceExpiryTextController2;
  String? Function(BuildContext, String?)?
      insuranceExpiryTextController2Validator;

  @override
  void initState(BuildContext context) {
    appbarComponentModel = createModel(context, () => AppbarComponentModel());
  }

  @override
  void dispose() {
    appbarComponentModel.dispose();
    plateNumberFocusNode1?.dispose();
    plateNumberTextController1?.dispose();

    makeModelFocusNode1?.dispose();
    makeModelTextController1?.dispose();

    vehicleYearFocusNode1?.dispose();
    vehicleYearTextController1?.dispose();

    insuranceProviderFocusNode1?.dispose();
    insuranceProviderTextController1?.dispose();

    insurancePolicyFocusNode1?.dispose();
    insurancePolicyTextController1?.dispose();

    insuranceExpiryFocusNode1?.dispose();
    insuranceExpiryTextController1?.dispose();

    plateNumberFocusNode2?.dispose();
    plateNumberTextController2?.dispose();

    makeModelFocusNode2?.dispose();
    makeModelTextController2?.dispose();

    vehicleYearFocusNode2?.dispose();
    vehicleYearTextController2?.dispose();

    insuranceProviderFocusNode2?.dispose();
    insuranceProviderTextController2?.dispose();

    insurancePolicyFocusNode2?.dispose();
    insurancePolicyTextController2?.dispose();

    insuranceExpiryFocusNode2?.dispose();
    insuranceExpiryTextController2?.dispose();
  }
}
