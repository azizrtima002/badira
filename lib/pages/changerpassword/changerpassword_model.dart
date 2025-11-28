import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'changerpassword_widget.dart' show ChangerpasswordWidget;
import 'package:flutter/material.dart';

class ChangerpasswordModel extends FlutterFlowModel<ChangerpasswordWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for ancien widget.
  FocusNode? ancienFocusNode;
  TextEditingController? ancienTextController;
  late bool ancienVisibility;
  String? Function(BuildContext, String?)? ancienTextControllerValidator;
  // State field(s) for nouveau widget.
  FocusNode? nouveauFocusNode;
  TextEditingController? nouveauTextController;
  late bool nouveauVisibility;
  String? Function(BuildContext, String?)? nouveauTextControllerValidator;
  // State field(s) for az widget.
  FocusNode? azFocusNode;
  TextEditingController? azTextController;
  late bool azVisibility;
  String? Function(BuildContext, String?)? azTextControllerValidator;

  @override
  void initState(BuildContext context) {
    ancienVisibility = false;
    nouveauVisibility = false;
    azVisibility = false;
  }

  @override
  void dispose() {
    ancienFocusNode?.dispose();
    ancienTextController?.dispose();

    nouveauFocusNode?.dispose();
    nouveauTextController?.dispose();

    azFocusNode?.dispose();
    azTextController?.dispose();
  }
}
