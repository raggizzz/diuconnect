import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'a_acesso_adm_model.dart';
export 'a_acesso_adm_model.dart';

class AAcessoAdmWidget extends StatefulWidget {
  const AAcessoAdmWidget({super.key});

  @override
  State<AAcessoAdmWidget> createState() => _AAcessoAdmWidgetState();
}

class _AAcessoAdmWidgetState extends State<AAcessoAdmWidget> {
  late AAcessoAdmModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AAcessoAdmModel());
    _model.cpfTextController ??= TextEditingController();
    _model.cpfFocusNode ??= FocusNode();
    _model.passwordTextController ??= TextEditingController();
    _model.passwordFocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  Future<void> _handleAdminLogin() async {
    if (_model.formKey.currentState == null ||
        !_model.formKey.currentState!.validate()) {
      return;
    }

    GoRouter.of(context).prepareAuthEvent();

    final user = await authManager.signInWithEmail(
      context,
      _model.cpfTextController.text.trim(),
      _model.passwordTextController.text,
    );
    if (user == null) {
      return;
    }

    final userRef = currentUserReference;
    final userDoc =
        userRef != null ? await UsersRecord.getDocumentOnce(userRef) : null;
    currentUserDocument = userDoc;

    if (!(userDoc?.clickPermission ?? false)) {
      await authManager.signOut();
      if (!mounted) {
        return;
      }
      await showDialog(
        context: context,
        builder: (alertDialogContext) {
          return AlertDialog(
            title: const Text('Acesso negado'),
            content: const Text(
              'Essa conta não tem permissão administrativa liberada.',
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(alertDialogContext),
                child: const Text('Ok'),
              ),
            ],
          );
        },
      );
      return;
    }

    if (!mounted) {
      return;
    }
    context.goNamed('a_adm_main');
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 900.0;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F3FB),
        body: Stack(
          children: [
            const _AdminBackdrop(),
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 18.0,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1140.0),
                    child: compact
                        ? Column(
                            children: [
                              const _AdminAccessShowcase(compact: true),
                              const SizedBox(height: 18.0),
                              _AdminAccessCard(
                                model: _model,
                                onBackTap: () => context.safePop(),
                                onLoginTap: _handleAdminLogin,
                                onTogglePasswordVisibility: () => safeSetState(
                                  () => _model.passwordVisibility =
                                      !_model.passwordVisibility,
                                ),
                              ),
                            ],
                          )
                        : Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              const Expanded(
                                flex: 11,
                                child: _AdminAccessShowcase(),
                              ),
                              const SizedBox(width: 24.0),
                              Expanded(
                                flex: 10,
                                child: _AdminAccessCard(
                                  model: _model,
                                  onBackTap: () => context.safePop(),
                                  onLoginTap: _handleAdminLogin,
                                  onTogglePasswordVisibility: () =>
                                      safeSetState(
                                    () => _model.passwordVisibility =
                                        !_model.passwordVisibility,
                                  ),
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminBackdrop extends StatelessWidget {
  const _AdminBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        const Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFDFBFF),
                  Color(0xFFF5EEFB),
                  Color(0xFFFBEAF3),
                ],
              ),
            ),
          ),
        ),
        Positioned(
          top: -120.0,
          left: -60.0,
          child: _GlowBubble(
            size: 300.0,
            color: const Color(0x1DFF7DA0),
          ),
        ),
        Positioned(
          bottom: -140.0,
          right: -70.0,
          child: _GlowBubble(
            size: 340.0,
            color: const Color(0x149170FF),
          ),
        ),
      ],
    );
  }
}

class _AdminAccessShowcase extends StatelessWidget {
  const _AdminAccessShowcase({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 22.0 : 28.0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF9F4FF),
            Color(0xFFFDECF4),
          ],
        ),
        borderRadius: BorderRadius.circular(38.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 28.0,
            offset: Offset(0.0, 16.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 58.0,
            height: 58.0,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFFFF93B0), Color(0xFFFF6F93)],
              ),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: const Icon(Icons.shield_rounded, color: Colors.white),
          ),
          const SizedBox(height: 18.0),
          Text(
            'Acesso administrativo',
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF241A33),
                  letterSpacing: -0.8,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10.0),
          Text(
            'Entre com a conta autorizada para revisar textos, atualizar posts e acompanhar o que está publicado na home, nos guias e nas leituras do app.',
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6B637F),
                  letterSpacing: 0.0,
                  lineHeight: 1.55,
                ),
          ),
          const SizedBox(height: 20.0),
          Wrap(
            spacing: 10.0,
            runSpacing: 10.0,
            children: const [
              _AdminPill(label: 'Posts publicados'),
              _AdminPill(label: 'Controle de acesso'),
              _AdminPill(label: 'Revisão editorial'),
            ],
          ),
          const SizedBox(height: 24.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(22.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(28.0),
            ),
            child: Column(
              children: const [
                _AdminFeatureLine(
                  title: 'Gestão de conteúdo',
                  description:
                      'Abra um post, ajuste título, texto e imagens e confira como ele aparece nas áreas principais do app.',
                ),
                SizedBox(height: 12.0),
                _AdminFeatureLine(
                  title: 'Publicação com contexto',
                  description:
                      'Veja rapidamente o que está publicado, abra o editor dos posts e acompanhe a base editorial do app.',
                ),
                SizedBox(height: 12.0),
                _AdminFeatureLine(
                  title: 'Acesso autorizado',
                  description:
                      'Somente contas com permissão administrativa entram aqui para manter a base editorial do app organizada.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminAccessCard extends StatelessWidget {
  const _AdminAccessCard({
    required this.model,
    required this.onBackTap,
    required this.onLoginTap,
    required this.onTogglePasswordVisibility,
  });

  final AAcessoAdmModel model;
  final VoidCallback onBackTap;
  final Future<void> Function() onLoginTap;
  final VoidCallback onTogglePasswordVisibility;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(28.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(36.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.96)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140E0A1F),
            blurRadius: 28.0,
            offset: Offset(0.0, 18.0),
          ),
        ],
      ),
      child: Form(
        key: model.formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            OutlinedButton.icon(
              onPressed: onBackTap,
              style: OutlinedButton.styleFrom(
                foregroundColor: const Color(0xFF4E455D),
                side: const BorderSide(color: Color(0xFFE8DFF2)),
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 12.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16.0),
                ),
              ),
              icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16.0),
              label: const Text('Voltar'),
            ),
            const SizedBox(height: 22.0),
            Text(
              'Entrar como administrador',
              style: FlutterFlowTheme.of(context).headlineSmall.override(
                    fontFamily: 'Outfit',
                    color: const Color(0xFF241A33),
                    letterSpacing: -0.5,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 8.0),
            Text(
              'Use o email autorizado e a senha da conta para abrir o painel administrativo.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF6B637F),
                    letterSpacing: 0.0,
                    lineHeight: 1.5,
                  ),
            ),
            const SizedBox(height: 24.0),
            _AdminTextField(
              controller: model.cpfTextController!,
              focusNode: model.cpfFocusNode!,
              label: 'Email do administrador',
              hint: 'voce@exemplo.com',
              keyboardType: TextInputType.emailAddress,
              validator: model.cpfTextControllerValidator.asValidator(context),
            ),
            const SizedBox(height: 16.0),
            _AdminTextField(
              controller: model.passwordTextController!,
              focusNode: model.passwordFocusNode!,
              label: 'Senha',
              hint: 'Digite sua senha',
              obscureText: !model.passwordVisibility,
              validator:
                  model.passwordTextControllerValidator.asValidator(context),
              suffixIcon: IconButton(
                onPressed: onTogglePasswordVisibility,
                icon: Icon(
                  model.passwordVisibility
                      ? Icons.visibility_off_outlined
                      : Icons.visibility_outlined,
                ),
              ),
            ),
            const SizedBox(height: 22.0),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onLoginTap,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFF241A33),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                child: const Text('Entrar no painel'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AdminTextField extends StatelessWidget {
  const _AdminTextField({
    required this.controller,
    required this.focusNode,
    required this.label,
    required this.hint,
    this.keyboardType,
    this.obscureText = false,
    this.validator,
    this.suffixIcon,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final String label;
  final String hint;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: FlutterFlowTheme.of(context).labelLarge.override(
                fontFamily: 'Readex Pro',
                color: const Color(0xFF4A425A),
                letterSpacing: 0.0,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 8.0),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(color: Color(0xFF9A90AB)),
            filled: true,
            fillColor: const Color(0xFFF8F4FB),
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 18.0,
              vertical: 18.0,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.0),
              borderSide: const BorderSide(color: Color(0xFFEADFF2)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.0),
              borderSide: const BorderSide(color: Color(0xFFEADFF2)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(18.0),
              borderSide:
                  const BorderSide(color: Color(0xFFFF6F93), width: 1.5),
            ),
            suffixIcon: suffixIcon,
          ),
        ),
      ],
    );
  }
}

class _AdminPill extends StatelessWidget {
  const _AdminPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF60576F),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _AdminFeatureLine extends StatelessWidget {
  const _AdminFeatureLine({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 10.0,
          height: 10.0,
          margin: const EdgeInsets.only(top: 6.0),
          decoration: const BoxDecoration(
            color: Color(0xFFFF6F93),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 12.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  color: Color(0xFF2F273B),
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                description,
                style: const TextStyle(
                  color: Color(0xFF6A617B),
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GlowBubble extends StatelessWidget {
  const _GlowBubble({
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

