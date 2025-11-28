import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'sign_widget.dart' show SignWidget;
import 'package:flutter/material.dart';

class SignModel extends FlutterFlowModel<SignWidget> {
  ///  Local state fields for this page.

  String? name;

  String? addmail;

  String? mdp;

  ///  State fields for stateful widgets in this page.

  final formKey3 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  final formKey4 = GlobalKey<FormState>();
  final formKey1 = GlobalKey<FormState>();
  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode1;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;
  // State field(s) for mdp widget.
  FocusNode? mdpFocusNode;
  TextEditingController? mdpTextController;
  late bool mdpVisibility;
  String? Function(BuildContext, String?)? mdpTextControllerValidator;
  // State field(s) for mdpp widget.
  FocusNode? mdppFocusNode;
  TextEditingController? mdppTextController;
  late bool mdppVisibility;
  String? Function(BuildContext, String?)? mdppTextControllerValidator;

  @override
  void initState(BuildContext context) {
    mdpVisibility = false;
    mdppVisibility = false;
  }

  @override
  void dispose() {
    textFieldFocusNode1?.dispose();
    textController1?.dispose();

    textFieldFocusNode2?.dispose();
    textController2?.dispose();

    mdpFocusNode?.dispose();
    mdpTextController?.dispose();

    mdppFocusNode?.dispose();
    mdppTextController?.dispose();
  }
}
