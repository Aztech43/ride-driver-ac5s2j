import '/flutter_flow/flutter_flow_util.dart';
import 'pick_up_confirm_widget.dart' show PickUpConfirmWidget;
import 'package:flutter/material.dart';

class PickUpConfirmModel extends FlutterFlowModel<PickUpConfirmWidget> {
  ///  Local state fields for this component.

  List<String> photos = [];
  void addToPhotos(String item) => photos.add(item);
  void removeFromPhotos(String item) => photos.remove(item);
  void removeAtIndexFromPhotos(int index) => photos.removeAt(index);
  void insertAtIndexInPhotos(int index, String item) =>
      photos.insert(index, item);
  void updatePhotosAtIndex(int index, Function(String) updateFn) =>
      photos[index] = updateFn(photos[index]);

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_uploadDataUqa = false;
  FFUploadedFile uploadedLocalFile_uploadDataUqa =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataUqa = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
