import '/components/appbar_component_widget.dart';
import '/components/side_menu_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'doc_upload_widget.dart' show DocUploadWidget;
import 'package:flutter/material.dart';

class DocUploadModel extends FlutterFlowModel<DocUploadWidget> {
  ///  State fields for stateful widgets in this page.

  // Model for AppbarComponent component.
  late AppbarComponentModel appbarComponentModel;
  bool isDataUploading_uploadData4bwIDn = false;
  FFUploadedFile uploadedLocalFile_uploadData4bwIDn =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData4bwIDn = '';

  bool isDataUploading_uploadDataIaeLicensem = false;
  FFUploadedFile uploadedLocalFile_uploadDataIaeLicensem =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataIaeLicensem = '';

  bool isDataUploading_uploadDataDgyVehRegm = false;
  FFUploadedFile uploadedLocalFile_uploadDataDgyVehRegm =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDgyVehRegm = '';

  bool isDataUploading_uploadData14mInsCardm = false;
  FFUploadedFile uploadedLocalFile_uploadData14mInsCardm =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData14mInsCardm = '';

  bool isDataUploading_uploadData4bwID = false;
  FFUploadedFile uploadedLocalFile_uploadData4bwID =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData4bwID = '';

  bool isDataUploading_uploadDataIaeLicense = false;
  FFUploadedFile uploadedLocalFile_uploadDataIaeLicense =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataIaeLicense = '';

  bool isDataUploading_uploadDataDgyVehReg = false;
  FFUploadedFile uploadedLocalFile_uploadDataDgyVehReg =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataDgyVehReg = '';

  bool isDataUploading_uploadData14mInsCard = false;
  FFUploadedFile uploadedLocalFile_uploadData14mInsCard =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadData14mInsCard = '';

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
