import '/flutter_flow/flutter_flow_util.dart';
import 'a_adm_edit_page_widget.dart' show AAdmEditPageWidget;
import 'package:flutter/material.dart';

class AAdmEditPageModel extends FlutterFlowModel<AAdmEditPageWidget> {
  FocusNode? titleFocusNode;
  TextEditingController? titleController;
  String? Function(BuildContext, String?)? titleControllerValidator;

  FocusNode? body1FocusNode;
  TextEditingController? body1Controller;
  String? Function(BuildContext, String?)? body1ControllerValidator;

  FocusNode? body2FocusNode;
  TextEditingController? body2Controller;
  String? Function(BuildContext, String?)? body2ControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    titleFocusNode?.dispose();
    titleController?.dispose();
    body1FocusNode?.dispose();
    body1Controller?.dispose();
    body2FocusNode?.dispose();
    body2Controller?.dispose();
  }
}
