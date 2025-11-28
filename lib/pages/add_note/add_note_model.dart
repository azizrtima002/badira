import '/flutter_flow/flutter_flow_util.dart';
import 'add_note_widget.dart' show AddNotePage;
import 'package:flutter/material.dart';

class AddNoteModel extends FlutterFlowModel<AddNotePage> {
  FocusNode? noteFocusNode;
  TextEditingController? noteTextController;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    noteFocusNode?.dispose();
    noteTextController?.dispose();
  }
}
