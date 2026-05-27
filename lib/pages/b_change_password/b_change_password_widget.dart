import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'b_change_password_model.dart';
export 'b_change_password_model.dart';

class BChangePasswordWidget extends StatefulWidget {
  const BChangePasswordWidget({super.key});

  @override
  State<BChangePasswordWidget> createState() => _BChangePasswordWidgetState();
}

class _BChangePasswordWidgetState extends State<BChangePasswordWidget> {
  late BChangePasswordModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BChangePasswordModel());
    _model.emailTextController ??= TextEditingController(text: currentUserEmail);
    _model.emailFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFFFF7FB),
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFFBFD),
                Color(0xFFFFE7F1),
                Color(0xFFF8D5E5),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -110.0,
                left: -80.0,
                child: _GlowCircle(
                  size: 280.0,
                  color: const Color(0x28C8347D),
                ),
              ),
              Positioned(
                bottom: -150.0,
                right: -70.0,
                child: _GlowCircle(
                  size: 320.0,
                  color: const Color(0x18A61D62),
                ),
              ),
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18.0,
                      vertical: 18.0,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760.0),
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(24.0),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.84),
                          borderRadius: BorderRadius.circular(32.0),
                          border: Border.all(
                            color: Colors.white.withValues(alpha: 0.72),
                          ),
                          boxShadow: const [
                            BoxShadow(
                              color: Color(0x14B41E65),
                              blurRadius: 26.0,
                              offset: Offset(0.0, 14.0),
                            ),
                          ],
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            OutlinedButton.icon(
                              onPressed: () => context.safePop(),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: const Color(0xFF574651),
                                backgroundColor:
                                    Colors.white.withValues(alpha: 0.66),
                                side: const BorderSide(
                                  color: Color(0x24C8347D),
                                ),
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 16.0,
                                  vertical: 12.0,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(18.0),
                                ),
                              ),
                              icon: const Icon(
                                Icons.arrow_back_ios_new_rounded,
                                size: 16.0,
                              ),
                              label: const Text('Voltar'),
                            ),
                            const SizedBox(height: 20.0),
                            Text(
                              'Recuperar senha',
                              style: theme.headlineMedium.override(
                                fontFamily: 'Outfit',
                                color: const Color(0xFF4A3140),
                                letterSpacing: -0.3,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 8.0),
                            Text(
                              'Informe seu email para receber o link de redefinição. Isso não altera a senha imediatamente, apenas envia as instruções para o endereço informado.',
                              style: theme.bodyLarge.override(
                                fontFamily: 'Readex Pro',
                                color: const Color(0xFF6C5160),
                                letterSpacing: 0.0,
                                lineHeight: 1.5,
                              ),
                            ),
                            const SizedBox(height: 20.0),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(18.0),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFDF0F5),
                                borderRadius: BorderRadius.circular(24.0),
                              ),
                              child: Form(
                                key: _model.formKey,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Email da conta',
                                      style: theme.titleMedium.override(
                                        fontFamily: 'Readex Pro',
                                        color: const Color(0xFF4A3140),
                                        letterSpacing: 0.0,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 12.0),
                                    TextFormField(
                                      controller: _model.emailTextController,
                                      focusNode: _model.emailFocusNode,
                                      keyboardType: TextInputType.emailAddress,
                                      autofillHints: const [AutofillHints.email],
                                      validator: _model.emailTextControllerValidator
                                          .asValidator(context),
                                      decoration: InputDecoration(
                                        hintText: 'seuemail@exemplo.com',
                                        filled: true,
                                        fillColor:
                                            Colors.white.withValues(alpha: 0.82),
                                        border: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(18.0),
                                          borderSide: const BorderSide(
                                            color: Color(0x1FC8347D),
                                          ),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(18.0),
                                          borderSide: const BorderSide(
                                            color: Color(0x1FC8347D),
                                          ),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius:
                                              BorderRadius.circular(18.0),
                                          borderSide: const BorderSide(
                                            color: Color(0xFFC8347D),
                                            width: 1.5,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 18.0),
                                    SizedBox(
                                      width: double.infinity,
                                      child: FilledButton(
                                        onPressed: _handleResetPassword,
                                        style: FilledButton.styleFrom(
                                          backgroundColor:
                                              const Color(0xFFC8347D),
                                          minimumSize:
                                              const Size.fromHeight(54.0),
                                          shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(18.0),
                                          ),
                                        ),
                                        child: const Text(
                                          'Enviar link de redefinição',
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(height: 18.0),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(18.0),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.72),
                                borderRadius: BorderRadius.circular(24.0),
                                border: Border.all(
                                  color: const Color(0x1FC8347D),
                                ),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    width: 42.0,
                                    height: 42.0,
                                    decoration: BoxDecoration(
                                      color: const Color(0x14C8347D),
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                    child: const Icon(
                                      Icons.mark_email_read_outlined,
                                      color: Color(0xFFC8347D),
                                    ),
                                  ),
                                  const SizedBox(width: 12.0),
                                  Expanded(
                                    child: Text(
                                      'Se você não encontrar o email, vale conferir a caixa de spam e confirmar se o endereço digitado está correto.',
                                      style: theme.bodyMedium.override(
                                        fontFamily: 'Readex Pro',
                                        color: const Color(0xFF6C5160),
                                        letterSpacing: 0.0,
                                        lineHeight: 1.45,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _handleResetPassword() async {
    if (_model.formKey.currentState == null ||
        !_model.formKey.currentState!.validate()) {
      return;
    }

    await authManager.resetPassword(
      email: _model.emailTextController.text.trim(),
      context: context,
    );
    if (!mounted) {
      return;
    }

    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Email enviado'),
          content: const Text(
            'Se a conta existir, você receberá as instruções de redefinição no email informado.',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Ok'),
            ),
          ],
        );
      },
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}
