import '/flutter_flow/flutter_flow_util.dart';
import 'autoexame_widget.dart' show AutoexameWidget;
import 'package:flutter/material.dart';

class AutoexameModel extends FlutterFlowModel<AutoexameWidget> {
  ///  State fields for stateful widgets in this component.

  DateTime? datePicked;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController1;
  String? Function(BuildContext, String?)? textController1Validator;
  // State field(s) for TextFieldComment widget.
  FocusNode? textFieldCommentFocusNode;
  TextEditingController? textFieldCommentTextController;
  String? Function(BuildContext, String?)?
      textFieldCommentTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController1?.dispose();

    textFieldCommentFocusNode?.dispose();
    textFieldCommentTextController?.dispose();
  }
}
