import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'q_r_code_widget.dart' show QRCodeWidget;
import 'package:flutter/material.dart';

class QRCodeModel extends FlutterFlowModel<QRCodeWidget> {
  ///  Local state fields for this page.

  QRDataStruct? parsedQRData;
  void updateParsedQRDataStruct(Function(QRDataStruct) updateFn) {
    updateFn(parsedQRData ??= QRDataStruct());
  }

  ///  State fields for stateful widgets in this page.

  final formKey = GlobalKey<FormState>();
  var qrcodesa = '';

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
