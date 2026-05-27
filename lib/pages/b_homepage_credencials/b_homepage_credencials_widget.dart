import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/info_why_account/info_why_account_widget.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/onboarding/onboarding_widget.dart' show kOnboardingDataKey;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'b_homepage_credencials_model.dart';
export 'b_homepage_credencials_model.dart';

class BHomepageCredencialsWidget extends StatefulWidget {
  const BHomepageCredencialsWidget({super.key});

  @override
  State<BHomepageCredencialsWidget> createState() =>
      _BHomepageCredencialsWidgetState();
}

class _BHomepageCredencialsWidgetState extends State<BHomepageCredencialsWidget>
    with TickerProviderStateMixin {
  late BHomepageCredencialsModel _model;

  /// True when the user arrived here via the onboarding "Criar conta" button.
  /// Hides the "Explorar sem conta" option and pre-selects the signup tab.
  bool _fromOnboarding = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BHomepageCredencialsModel());
    _model.tabBarController = TabController(length: 2, vsync: this)
      ..addListener(() => safeSetState(() {}));
    _model.emailTextController ??= TextEditingController();
    _model.emailFocusNode ??= FocusNode();
    _model.senhaTextController ??= TextEditingController();
    _model.senhaFocusNode ??= FocusNode();
    _model.emailSignUpTextController ??= TextEditingController();
    _model.emailSignUpFocusNode ??= FocusNode();
    _model.senhaSignUpTextController ??= TextEditingController();
    _model.senhaSignUpFocusNode ??= FocusNode();
    _model.senhaConfirmedTextController ??= TextEditingController();
    _model.senhaConfirmedFocusNode ??= FocusNode();

    // Detect if we came from the onboarding "Criar conta" button
    _checkIfFromOnboarding();
  }

  Future<void> _checkIfFromOnboarding() async {
    final prefs = await SharedPreferences.getInstance();
    if (prefs.getBool('_ob_open_signup') ?? false) {
      await prefs.remove('_ob_open_signup');
      if (!mounted) return;
      safeSetState(() => _fromOnboarding = true);
      // Small delay so the TabController is fully attached before animating
      await Future.delayed(const Duration(milliseconds: 80));
      if (mounted) _model.tabBarController?.animateTo(1);
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final wide = screenWidth >= 980.0;
    final compact = screenWidth < 700.0;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F3FB),
        body: Stack(
          children: [
            const DecoratedBox(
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
            SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(
                    horizontal: compact ? 14.0 : 20.0,
                    vertical: compact ? 12.0 : 18.0,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 1120),
                    child: wide
                        ? Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (!_fromOnboarding)
                                const Expanded(flex: 5, child: _AuthShowcase()),
                              if (!_fromOnboarding)
                                const SizedBox(width: 24),
                              Expanded(
                                flex: _fromOnboarding ? 1 : 6,
                                child: _AuthCard(
                                  model: _model,
                                  fromOnboarding: _fromOnboarding,
                                  onBackTap: () =>
                                      context.goNamed('b_homepage'),
                                  onPreviewTap: _continueAsPreview,
                                  onWhyAccountTap: _showWhyAccountDialog,
                                  onForgotPasswordTap:
                                      _showForgotPasswordDialog,
                                  onLoginTap: _handleLogin,
                                  onSignUpTap: _handleSignUp,
                                  onToggleLoginPassword: () => safeSetState(
                                    () => _model.senhaVisibility =
                                        !_model.senhaVisibility,
                                  ),
                                  onToggleSignUpPassword: () => safeSetState(
                                    () => _model.senhaSignUpVisibility =
                                        !_model.senhaSignUpVisibility,
                                  ),
                                  onToggleConfirmPassword: () => safeSetState(
                                    () => _model.senhaConfirmedVisibility =
                                        !_model.senhaConfirmedVisibility,
                                  ),
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              if (!_fromOnboarding) ...[
                                const _AuthShowcase(compact: true),
                                const SizedBox(height: 18),
                              ],
                              _AuthCard(
                                model: _model,
                                fromOnboarding: _fromOnboarding,
                                onBackTap: () => context.goNamed('b_homepage'),
                                onPreviewTap: _continueAsPreview,
                                onWhyAccountTap: _showWhyAccountDialog,
                                onForgotPasswordTap: _showForgotPasswordDialog,
                                onLoginTap: _handleLogin,
                                onSignUpTap: _handleSignUp,
                                onToggleLoginPassword: () => safeSetState(
                                  () => _model.senhaVisibility =
                                      !_model.senhaVisibility,
                                ),
                                onToggleSignUpPassword: () => safeSetState(
                                  () => _model.senhaSignUpVisibility =
                                      !_model.senhaSignUpVisibility,
                                ),
                                onToggleConfirmPassword: () => safeSetState(
                                  () => _model.senhaConfirmedVisibility =
                                      !_model.senhaConfirmedVisibility,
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

  Future<void> _handleLogin() async {
    if (!_model.formKey1.currentState!.validate()) return;

    GoRouter.of(context).prepareAuthEvent();
    final user = await authManager.signInWithEmail(
      context,
      _model.emailTextController.text.trim(),
      _model.senhaTextController.text,
    );
    if (user == null || !mounted) return;

    // If onboarding data is cached (e.g. user went through onboarding
    // then logged into an existing account), save it to Firestore now.
    await _saveOnboardingDataToFirestore();

    if (!mounted) return;
    context.goNamed('c_main');
  }

  Future<void> _handleSignUp() async {
    if (!_model.formKey2.currentState!.validate()) return;
    if (_model.senhaSignUpTextController.text !=
        _model.senhaConfirmedTextController.text) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('As senhas precisam ser iguais.')),
      );
      return;
    }

    GoRouter.of(context).prepareAuthEvent();
    final user = await authManager.createAccountWithEmail(
      context,
      _model.emailSignUpTextController.text.trim(),
      _model.senhaSignUpTextController.text,
    );
    if (user == null || !mounted) return;

    // Auto-save onboarding data collected before account creation
    await _saveOnboardingDataToFirestore();

    // Send email verification
    try {
      await currentUser?.sendEmailVerification();
    } catch (_) {}

    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Conta criada! Verifique seu email para ativar a conta.'),
          duration: Duration(seconds: 5),
        ),
      );
    }

    if (!mounted) return;
    context.goNamed('c_main');
  }

  /// Reads the onboarding JSON saved by [OnboardingWidget._finishOnboarding]
  /// and persists the relevant fields to Firestore, then clears the cache.
  Future<void> _saveOnboardingDataToFirestore() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(kOnboardingDataKey);

    DateTime? lastPeriod;
    DateTime? placementDate;
    DateTime? removalDate;
    int cycleDays = 28;
    int bleedingDays = 5;
    String? manufacturer;
    String? lot;

    if (raw != null) {
      try {
        final data = jsonDecode(raw) as Map<String, dynamic>;
        if (data['lastPeriod'] != null) {
          lastPeriod = DateTime.tryParse(data['lastPeriod'] as String);
        }
        if (data['diuPlacementDate'] != null) {
          placementDate =
              DateTime.tryParse(data['diuPlacementDate'] as String);
        }
        if (data['diuRemovalDate'] != null) {
          removalDate = DateTime.tryParse(data['diuRemovalDate'] as String);
        }
        if (data['cycleDays'] is int) {
          cycleDays = data['cycleDays'] as int;
        }
        if (data['bleedingDays'] is int) {
          bleedingDays = data['bleedingDays'] as int;
        }
        final mfr = data['manufacturer'];
        if (mfr is String && mfr.trim().isNotEmpty) {
          manufacturer = mfr.trim();
        }
        final l = data['lot'];
        if (l is String && l.trim().isNotEmpty) {
          lot = l.trim();
        }
      } catch (_) {
        // Malformed JSON — proceed with defaults
      }
    }

    // Require at least the last period date to write anything useful
    if (lastPeriod == null || currentUserReference == null) return;

    try {
      await currentUserReference!.update(createUsersRecordData(
        clickInfo: true,
      ));

      await UserMainInformationsRecord.collection.doc().set({
        ...createUserMainInformationsRecordData(
          dataUltimaMenstruacao: lastPeriod,
          qtdDiasCiclo: cycleDays,
          duracaoMenstruacaoMedia: bleedingDays,
          dataColocacao: placementDate,
          dataPrevistaRemocao: removalDate,
          fabricante: manufacturer,
          historicoMenstruacoes: [lastPeriod],
          lote: lot,
        ),
        ...mapToFirestore({
          'referenciaUsuario': [currentUserReference],
        }),
      });
    } catch (_) {
      // Best-effort — don't block navigation if Firestore write fails
    }

    // Clear cached onboarding data; it's now in Firestore
    await prefs.remove(kOnboardingDataKey);
  }

  Future<void> _continueAsPreview() async {
    GoRouter.of(context).prepareAuthEvent();
    final user = await authManager.signInAnonymously(context);
    if (user == null || !mounted) return;
    context.goNamed('c_main');
  }

  Future<void> _showForgotPasswordDialog() async {
    final controller =
        TextEditingController(text: _model.emailTextController.text.trim());

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Recuperar senha'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Informe seu e-mail para receber o link de redefinição de senha.',
              ),
              const SizedBox(height: 14),
              TextFormField(
                controller: controller,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                  labelText: 'Email',
                  border: OutlineInputBorder(),
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: const Text('Cancelar'),
            ),
            FilledButton(
              onPressed: () async {
                final email = controller.text.trim();
                if (email.isEmpty) return;
                await authManager.resetPassword(email: email, context: context);
                if (!dialogContext.mounted) return;
                Navigator.of(dialogContext).pop();
              },
              child: const Text('Enviar'),
            ),
          ],
        );
      },
    );

    controller.dispose();
  }

  Future<void> _showWhyAccountDialog() async {
    await showDialog(
      barrierColor: const Color(0x6C14181B),
      context: context,
      builder: (dialogContext) {
        final size = MediaQuery.sizeOf(dialogContext);
        return Dialog(
          elevation: 0,
          insetPadding:
              const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
          backgroundColor: Colors.transparent,
          child: SizedBox(
            height: size.height * 0.46,
            width: size.width < 420 ? size.width - 36 : 340,
            child: const InfoWhyAccountWidget(),
          ),
        );
      },
    );
  }
}

class _AuthShowcase extends StatelessWidget {
  const _AuthShowcase({this.compact = false});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 22 : 28),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFB3C7),
            Color(0xFFFF8FAE),
            Color(0xFFE2709B),
          ],
        ),
        borderRadius: BorderRadius.circular(36),
        boxShadow: const [
          BoxShadow(
            color: Color(0x24B63A74),
            blurRadius: 30,
            offset: Offset(0, 18),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DIU ConecTa',
            style: FlutterFlowTheme.of(context).headlineLarge.override(
                  fontFamily: 'Outfit',
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12),
          Text(
            'Acompanhe seu ciclo, leituras, exames e histórico em um só lugar.',
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: Colors.white.withValues(alpha: 0.92),
                  letterSpacing: 0.0,
                ),
          ),
          const SizedBox(height: 20),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: const [
              _ShowcaseStatChip(label: 'Ciclo', value: 'Adaptativo'),
              _ShowcaseStatChip(label: 'Histórico', value: 'Completo'),
              _ShowcaseStatChip(label: 'Conteúdo', value: 'Científico'),
            ],
          ),
          const SizedBox(height: 22),
          _ShowcasePreviewPanel(compact: compact),
          const SizedBox(height: 22),
          ...const [
            _ShowcasePoint('Previsão da próxima menstruação e período fértil'),
            _ShowcasePoint('Histórico de sintomas, exames e notificações'),
            _ShowcasePoint(
                'Conteúdos e orientações em linguagem clara e acessível'),
          ],
        ],
      ),
    );
  }
}

class _ShowcaseStatChip extends StatelessWidget {
  const _ShowcaseStatChip({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        '$value  $label',
        style: FlutterFlowTheme.of(context).labelLarge.override(
              fontFamily: 'Readex Pro',
              color: Colors.white,
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _ShowcasePreviewPanel extends StatelessWidget {
  const _ShowcasePreviewPanel({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 16 : 18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: Colors.white.withValues(alpha: 0.18)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: const Icon(
                  Icons.favorite_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'Seu cuidado em um só lugar.',
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        fontFamily: 'Readex Pro',
                        color: Colors.white,
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: _ShowcaseMiniCard(
                  title: 'Próxima menstruação',
                  value: '09 Abr',
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _ShowcaseMiniCard(
                  title: 'Período fértil',
                  value: '22-28 Abr',
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          _ShowcaseMiniCard(
            title: 'Histórico inteligente',
            value: 'Quanto mais você registra, mais precisa fica a previsão.',
            wide: true,
          ),
        ],
      ),
    );
  }
}

class _ShowcaseMiniCard extends StatelessWidget {
  const _ShowcaseMiniCard({
    required this.title,
    required this.value,
    this.wide = false,
  });

  final String title;
  final String value;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFFC03C77),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF382B46),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                  lineHeight: wide ? 1.35 : null,
                ),
          ),
        ],
      ),
    );
  }
}

class _ShowcasePoint extends StatelessWidget {
  const _ShowcasePoint(this.text);
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4),
            width: 10,
            height: 10,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: Colors.white.withValues(alpha: 0.92),
                    letterSpacing: 0.0,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AuthCard extends StatelessWidget {
  const _AuthCard({
    required this.model,
    required this.onBackTap,
    required this.onPreviewTap,
    required this.onWhyAccountTap,
    required this.onForgotPasswordTap,
    required this.onLoginTap,
    required this.onSignUpTap,
    required this.onToggleLoginPassword,
    required this.onToggleSignUpPassword,
    required this.onToggleConfirmPassword,
    this.fromOnboarding = false,
  });

  final BHomepageCredencialsModel model;
  final VoidCallback onBackTap;
  final Future<void> Function() onPreviewTap;
  final Future<void> Function() onWhyAccountTap;
  final Future<void> Function() onForgotPasswordTap;
  final Future<void> Function() onLoginTap;
  final Future<void> Function() onSignUpTap;
  final VoidCallback onToggleLoginPassword;
  final VoidCallback onToggleSignUpPassword;
  final VoidCallback onToggleConfirmPassword;
  final bool fromOnboarding;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 620.0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(36),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 24,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (compact) ...[
            if (!fromOnboarding)
              OutlinedButton.icon(
                onPressed: onBackTap,
                icon: const Icon(Icons.arrow_back_rounded, size: 18),
                label: const Text('Voltar'),
              ),
            if (!fromOnboarding) const SizedBox(height: 10),
            Align(
              alignment: Alignment.centerLeft,
              child: TextButton(
                onPressed: onWhyAccountTap,
                child: const Text('Por que criar conta?'),
              ),
            ),
          ] else ...[
            Row(
              children: [
                if (!fromOnboarding)
                  OutlinedButton.icon(
                    onPressed: onBackTap,
                    icon: const Icon(Icons.arrow_back_rounded, size: 18),
                    label: const Text('Voltar'),
                  ),
                const Spacer(),
                TextButton(
                  onPressed: onWhyAccountTap,
                  child: const Text('Por que criar conta?'),
                ),
              ],
            ),
          ],
          const SizedBox(height: 18),
          // When coming from onboarding, show confirmation that data was saved
          if (fromOnboarding) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFEDF7ED),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: const Color(0xFF81C784)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.check_circle_rounded,
                      color: Color(0xFF388E3C), size: 20),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      'Suas respostas do onboarding foram salvas e serão vinculadas à conta.',
                      style: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 13,
                        color: Color(0xFF2E7D32),
                        fontWeight: FontWeight.w600,
                        height: 1.4,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
          ],
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFFFEEF4),
              borderRadius: BorderRadius.circular(999),
            ),
            child: Text(
              'Conta segura',
              style: FlutterFlowTheme.of(context).labelLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFFC8347D),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            fromOnboarding ? 'Quase lá! Crie sua conta' : 'Entre ou crie sua conta',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF2E2439),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            fromOnboarding
                ? 'Crie a conta para salvar tudo que você respondeu no onboarding.'
                : 'Seu histórico e suas previsões ficam salvos com segurança e continuidade.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6A6178),
                  letterSpacing: 0.0,
                ),
          ),
          const SizedBox(height: 18),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FA),
              borderRadius: BorderRadius.circular(22),
            ),
            child: Text(
              'Com sua conta você libera previsão menstrual, período fértil, histórico vivo e edição das informações do DIU.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF6A6178),
                    letterSpacing: 0.0,
                    lineHeight: 1.45,
                  ),
            ),
          ),
          const SizedBox(height: 18),
          Container(
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FA),
              borderRadius: BorderRadius.circular(22),
            ),
            child: TabBar(
              controller: model.tabBarController,
              dividerColor: Colors.transparent,
              indicator: BoxDecoration(
                color: const Color(0xFFFF6F93),
                borderRadius: BorderRadius.circular(18),
              ),
              labelColor: Colors.white,
              unselectedLabelColor: const Color(0xFF6A6178),
              tabs: const [
                Tab(text: 'Entrar'),
                Tab(text: 'Criar conta'),
              ],
            ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: compact ? 490 : 458,
            child: TabBarView(
              controller: model.tabBarController,
              children: [
                _LoginForm(
                  model: model,
                  onLoginTap: onLoginTap,
                  onForgotPasswordTap: onForgotPasswordTap,
                  onTogglePassword: onToggleLoginPassword,
                ),
                _SignUpForm(
                  model: model,
                  onSignUpTap: onSignUpTap,
                  onTogglePassword: onToggleSignUpPassword,
                  onToggleConfirmPassword: onToggleConfirmPassword,
                ),
              ],
            ),
          ),
          // Hide "Explorar sem conta" when coming from onboarding —
          // the user already made that choice there.
          if (!fromOnboarding) ...[
            const SizedBox(height: 6),
            Row(
              children: [
                const Expanded(
                  child: Divider(
                    color: Color(0xFFE7DFF1),
                    thickness: 1,
                    endIndent: 12,
                  ),
                ),
                Text(
                  'Sem conta agora?',
                  style: FlutterFlowTheme.of(context).labelLarge.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF827A93),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const Expanded(
                  child: Divider(
                    color: Color(0xFFE7DFF1),
                    thickness: 1,
                    indent: 12,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: onPreviewTap,
              style: OutlinedButton.styleFrom(
                minimumSize: const Size.fromHeight(52),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
              ),
              icon: const Icon(Icons.remove_red_eye_outlined),
              label: const Text('Explorar sem criar conta'),
            ),
          ],
        ],
      ),
    );
  }
}

class _LoginForm extends StatelessWidget {
  const _LoginForm({
    required this.model,
    required this.onLoginTap,
    required this.onForgotPasswordTap,
    required this.onTogglePassword,
  });

  final BHomepageCredencialsModel model;
  final Future<void> Function() onLoginTap;
  final Future<void> Function() onForgotPasswordTap;
  final VoidCallback onTogglePassword;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: model.formKey1,
      child: Column(
        children: [
          _AuthField(
            label: 'Email',
            controller: model.emailTextController!,
            focusNode: model.emailFocusNode!,
            validator: model.emailTextControllerValidator.asValidator(context),
            keyboardType: TextInputType.emailAddress,
            hintText: 'voce@exemplo.com',
            prefixIcon: const Icon(Icons.mail_outline_rounded),
            autofillHints: const [AutofillHints.email],
          ),
          const SizedBox(height: 14),
          _AuthField(
            label: 'Senha',
            controller: model.senhaTextController!,
            focusNode: model.senhaFocusNode!,
            validator: model.senhaTextControllerValidator.asValidator(context),
            obscureText: !model.senhaVisibility,
            hintText: 'Digite sua senha',
            prefixIcon: const Icon(Icons.lock_outline_rounded),
            autofillHints: const [AutofillHints.password],
            suffixIcon: IconButton(
              onPressed: onTogglePassword,
              icon: Icon(
                model.senhaVisibility
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          const SizedBox(height: 12),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: onForgotPasswordTap,
              child: const Text('Esqueci minha senha'),
            ),
          ),
          const Spacer(),
          FilledButton(
            onPressed: onLoginTap,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF6F93),
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text('Entrar agora'),
          ),
        ],
      ),
    );
  }
}

class _SignUpForm extends StatelessWidget {
  const _SignUpForm({
    required this.model,
    required this.onSignUpTap,
    required this.onTogglePassword,
    required this.onToggleConfirmPassword,
  });

  final BHomepageCredencialsModel model;
  final Future<void> Function() onSignUpTap;
  final VoidCallback onTogglePassword;
  final VoidCallback onToggleConfirmPassword;

  /// Returns 0–3 representing password strength:
  /// 0 = empty or <6 chars
  /// 1 = 6–7 chars or only letters / only digits
  /// 2 = 8+ chars with letters AND digits
  /// 3 = 10+ chars with letters, digits, AND special char
  int _passwordStrength(String p) {
    if (p.length < 6) return 0;
    final hasLetter = RegExp(r'[a-zA-Z]').hasMatch(p);
    final hasDigit = RegExp(r'[0-9]').hasMatch(p);
    final hasSpecial = RegExp(r'[^a-zA-Z0-9]').hasMatch(p);
    if (p.length < 8 || !(hasLetter && hasDigit)) return 1;
    if (p.length >= 10 && hasSpecial) return 3;
    return 2;
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: model.formKey2,
      child: Column(
        children: [
          _AuthField(
            label: 'Email',
            controller: model.emailSignUpTextController!,
            focusNode: model.emailSignUpFocusNode!,
            validator:
                model.emailSignUpTextControllerValidator.asValidator(context),
            keyboardType: TextInputType.emailAddress,
            hintText: 'voce@exemplo.com',
            prefixIcon: const Icon(Icons.mail_outline_rounded),
            autofillHints: const [AutofillHints.newUsername],
          ),
          const SizedBox(height: 14),
          // Password field wrapped with strength indicator
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _AuthField(
                label: 'Senha',
                controller: model.senhaSignUpTextController!,
                focusNode: model.senhaSignUpFocusNode!,
                validator:
                    model.senhaSignUpTextControllerValidator.asValidator(context),
                obscureText: !model.senhaSignUpVisibility,
                hintText: 'Crie uma senha segura',
                prefixIcon: const Icon(Icons.lock_outline_rounded),
                autofillHints: const [AutofillHints.newPassword],
                suffixIcon: IconButton(
                  onPressed: onTogglePassword,
                  icon: Icon(
                    model.senhaSignUpVisibility
                        ? Icons.visibility_off_outlined
                        : Icons.visibility_outlined,
                  ),
                ),
              ),
              const SizedBox(height: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: model.senhaSignUpTextController!,
                builder: (context, value, _) {
                  final text = value.text;
                  final strength = _passwordStrength(text);
                  if (text.isEmpty) return const SizedBox.shrink();

                  final labels = ['Fraca', 'Fraca', 'Razoável', 'Forte'];
                  final label = strength == 3
                      ? 'Muito forte'
                      : labels[strength];

                  final seg1Color = strength > 0
                      ? const Color(0xFFE53935)
                      : const Color(0xFFE0D8ED);
                  final seg2Color = strength >= 2
                      ? const Color(0xFFFF9800)
                      : const Color(0xFFE0D8ED);
                  final seg3Color = strength == 3
                      ? const Color(0xFF43A047)
                      : const Color(0xFFE0D8ED);

                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: seg1Color,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: seg2Color,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Container(
                                height: 4,
                                decoration: BoxDecoration(
                                  color: seg3Color,
                                  borderRadius: BorderRadius.circular(999),
                                ),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Text(
                          label,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            color: strength == 3
                                ? const Color(0xFF43A047)
                                : strength == 2
                                    ? const Color(0xFFFF9800)
                                    : const Color(0xFFE53935),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 14),
          _AuthField(
            label: 'Confirmar senha',
            controller: model.senhaConfirmedTextController!,
            focusNode: model.senhaConfirmedFocusNode!,
            validator: model.senhaConfirmedTextControllerValidator
                .asValidator(context),
            obscureText: !model.senhaConfirmedVisibility,
            hintText: 'Repita a senha',
            prefixIcon: const Icon(Icons.verified_user_outlined),
            autofillHints: const [AutofillHints.newPassword],
            suffixIcon: IconButton(
              onPressed: onToggleConfirmPassword,
              icon: Icon(
                model.senhaConfirmedVisibility
                    ? Icons.visibility_off_outlined
                    : Icons.visibility_outlined,
              ),
            ),
          ),
          const Spacer(),
          FilledButton(
            onPressed: onSignUpTap,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF6F93),
              minimumSize: const Size.fromHeight(52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
            ),
            child: const Text('Criar conta'),
          ),
        ],
      ),
    );
  }
}

class _AuthField extends StatelessWidget {
  const _AuthField({
    required this.label,
    required this.controller,
    required this.focusNode,
    required this.validator,
    this.keyboardType,
    this.obscureText = false,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.autofillHints,
  });

  final String label;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final bool obscureText;
  final String? hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final Iterable<String>? autofillHints;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      validator: validator,
      keyboardType: keyboardType,
      obscureText: obscureText,
      autofillHints: autofillHints,
      decoration: InputDecoration(
        labelText: label,
        hintText: hintText,
        prefixIcon: prefixIcon,
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: const Color(0xFFF8F3FA),
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        labelStyle: const TextStyle(
          color: Color(0xFF766F88),
          fontWeight: FontWeight.w600,
        ),
        hintStyle: const TextStyle(
          color: Color(0xFFAEA6BE),
          fontWeight: FontWeight.w500,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: const BorderSide(color: Color(0xFFFF6F93), width: 1.4),
        ),
      ),
    );
  }
}

