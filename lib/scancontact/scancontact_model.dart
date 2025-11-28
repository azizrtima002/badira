import '/backend/api_requests/api_calls.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'scancontact_widget.dart' show ScancontactWidget;
import 'package:flutter/material.dart';

class ScancontactModel extends FlutterFlowModel<ScancontactWidget> {
  ///  Local state fields for this page.

  String? reponse;

  FFUploadedFile? img;

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  bool isDataUploading_uploadDataZt0 = false;
  FFUploadedFile uploadedLocalFile_uploadDataZt0 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Backend Call - API (cartevisite)] action in Container widget.
  ApiCallResponse? apiResultmzf;
  // Stores action output result for [Backend Call - API (imgbb)] action in Container widget.
  ApiCallResponse? apiResulte2l;
  // Stores action output result for [Backend Call - Create Document] action in Container widget.
  ContactRecord? hawess;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
