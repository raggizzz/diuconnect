import '/flutter_flow/flutter_flow_util.dart';
import 'e_inicial_config_widget.dart' show EInicialConfigWidget;
import 'package:flutter/material.dart';

class EInicialConfigModel extends FlutterFlowModel<EInicialConfigWidget> {
  ///  State fields for stateful widgets in this page.

  DateTime? datePicked1;
  // State field(s) for CountController widget.
  int? countControllerValue;
  // State field(s) for CountControllerBleeding widget.
  int? countControllerValue2;
  bool showAdvancedCycleSettings = false;
  DateTime? datePicked2;
  DateTime? datePicked3;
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
