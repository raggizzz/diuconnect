import '/flutter_flow/flutter_flow_util.dart';
import 'b_homepage_credencials_widget.dart' show BHomepageCredencialsWidget;
import 'package:flutter/material.dart';

class BHomepageCredencialsModel
    extends FlutterFlowModel<BHomepageCredencialsWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for TabBar widget.
  TabController? tabBarController;
  int get tabBarCurrentIndex =>
      tabBarController != null ? tabBarController!.index : 0;

  // State field(s) for email widget.
  FocusNode? emailFocusNode;
  TextEditingController? emailTextController;
  String? Function(BuildContext, String?)? emailTextControllerValidator;
  String? _emailTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'yc3qwtka' /* Campo obrigatório. */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        '1swr597y' /* Insira um email válido. */,
      );
    }
    return null;
  }

  // State field(s) for senha widget.
  FocusNode? senhaFocusNode;
  TextEditingController? senhaTextController;
  late bool senhaVisibility;
  String? Function(BuildContext, String?)? senhaTextControllerValidator;
  String? _senhaTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'cdytjrtx' /* Campo obrigatório */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        '2k0ymvu3' /* Mínimo de 6 (letras, números o... */,
      );
    }

    return null;
  }

  // State field(s) for emailSignUp widget.
  FocusNode? emailSignUpFocusNode;
  TextEditingController? emailSignUpTextController;
  String? Function(BuildContext, String?)? emailSignUpTextControllerValidator;
  String? _emailSignUpTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'n11hqri2' /* Campo obrigatório. */,
      );
    }

    if (!RegExp(kTextValidatorEmailRegex).hasMatch(val)) {
      return FFLocalizations.of(context).getText(
        'lmm97ied' /* Insira um email válido. */,
      );
    }
    return null;
  }

  // State field(s) for senhaSignUp widget.
  FocusNode? senhaSignUpFocusNode;
  TextEditingController? senhaSignUpTextController;
  late bool senhaSignUpVisibility;
  String? Function(BuildContext, String?)? senhaSignUpTextControllerValidator;
  String? _senhaSignUpTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        't1l0bhlo' /* Campo obrigatório. */,
      );
    }

    if (val.length < 8 ||
        !RegExp(r'[a-zA-Z]').hasMatch(val) ||
        !RegExp(r'[0-9]').hasMatch(val)) {
      return 'Senha fraca: mínima 8 caracteres com letra e número';
    }

    return null;
  }

  // State field(s) for senhaConfirmed widget.
  FocusNode? senhaConfirmedFocusNode;
  TextEditingController? senhaConfirmedTextController;
  late bool senhaConfirmedVisibility;
  String? Function(BuildContext, String?)?
      senhaConfirmedTextControllerValidator;
  String? _senhaConfirmedTextControllerValidator(
      BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return FFLocalizations.of(context).getText(
        'isyn05su' /* Campo obrigatório. */,
      );
    }

    if (val.length < 6) {
      return FFLocalizations.of(context).getText(
        'ylwhtvr7' /* Mínimo de 6 (letras, números o... */,
      );
    }

    return null;
  }

  @override
  void initState(BuildContext context) {
    emailTextControllerValidator = _emailTextControllerValidator;
    senhaVisibility = false;
    senhaTextControllerValidator = _senhaTextControllerValidator;
    emailSignUpTextControllerValidator = _emailSignUpTextControllerValidator;
    senhaSignUpVisibility = false;
    senhaSignUpTextControllerValidator = _senhaSignUpTextControllerValidator;
    senhaConfirmedVisibility = false;
    senhaConfirmedTextControllerValidator =
        _senhaConfirmedTextControllerValidator;
  }

  @override
  void dispose() {
    tabBarController?.dispose();
    emailFocusNode?.dispose();
    emailTextController?.dispose();

    senhaFocusNode?.dispose();
    senhaTextController?.dispose();

    emailSignUpFocusNode?.dispose();
    emailSignUpTextController?.dispose();

    senhaSignUpFocusNode?.dispose();
    senhaSignUpTextController?.dispose();

    senhaConfirmedFocusNode?.dispose();
    senhaConfirmedTextController?.dispose();
  }
}
