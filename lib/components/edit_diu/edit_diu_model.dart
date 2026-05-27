import '/flutter_flow/flutter_flow_util.dart';
import 'edit_diu_widget.dart' show EditDiuWidget;
import 'package:flutter/material.dart';

class EditDiuModel extends FlutterFlowModel<EditDiuWidget> {
  ///  State fields for stateful widgets in this component.

  DateTime? datePicked1;
  DateTime? datePicked2;
  DateTime? datePicked3;
  int? countControllerValue;
  int? countControllerValue2;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for TextFieldLote widget.
  FocusNode? textFieldFocusNode2;
  TextEditingController? textController2;
  String? Function(BuildContext, String?)? textController2Validator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
    textFieldFocusNode2?.dispose();
    textController2?.dispose();
  }
}
