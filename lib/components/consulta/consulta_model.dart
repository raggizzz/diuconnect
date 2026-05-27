import '/flutter_flow/flutter_flow_util.dart';
import 'consulta_widget.dart' show ConsultaWidget;
import 'package:flutter/material.dart';

class ConsultaModel extends FlutterFlowModel<ConsultaWidget> {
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
