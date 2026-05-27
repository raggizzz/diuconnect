import 'dart:math' as math;

import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_model.dart';
export 'onboarding_model.dart';

// ─── Public key used by other parts of the app ──────────────────────────────
const String kOnboardingCompleteKey = 'onboarding_complete';
const String kOnboardingDataKey = 'onboarding_data';
const String kOnboardingVersionKey = 'onboarding_version';
const int kOnboardingFlowVersion = 1;

class OnboardingWidget extends StatefulWidget {
  const OnboardingWidget({super.key});

  @override
  State<OnboardingWidget> createState() => _OnboardingWidgetState();
}

class _OnboardingWidgetState extends State<OnboardingWidget>
    with TickerProviderStateMixin {
  late OnboardingModel _model;

  // ── Navigation ──────────────────────────────────────────────────────────
  final PageController _pageController = PageController();
  int _currentPage = 0;

  // ── Intro slides (pages 0-2) ─────────────────────────────────────────────
  static const int _introSlides = 3;

  // ── Question pages (pages 3+) ────────────────────────────────────────────
  // Page 3  = goals
  // Page 4  = DIU status
  // Page 5  = DIU type          (skip if diuStatus != 0 && != 2)
  // Page 6  = DIU info          (skip if diuStatus != 0 && != 2)
  // Page 7  = last period
  // Page 8  = bleeding duration
  // Page 9  = cycle regularity
  // Page 10 = cycle length
  // Page 11 = symptoms
  // Page 12 = progress animation
  // Page 13 = done
  static const int _totalPages = 14;
  static const int _progressStart = 3;
  static const int _progressEnd = 11;

  // ── User answers ─────────────────────────────────────────────────────────
  final Set<int> _goals = {};
  int _diuStatus = -1; // 0=uses, 1=thinking, 2=just placed
  int _diuType = -1; // 0=copper, 1=hormonal, 2=dunno
  DateTime? _diuPlacementDate;
  DateTime? _diuRemovalDate;
  final TextEditingController _manufacturerController = TextEditingController();
  final TextEditingController _lotController = TextEditingController();
  DateTime? _lastPeriod;
  int _bleedingDays = 5;
  int _cycleRegularity = -1; // 0=regular, 1=varies, 2=irregular, 3=dunno
  int _cycleDays = 28;
  final Set<int> _symptoms = {};

  // ── Progress animation ───────────────────────────────────────────────────
  late AnimationController _progressController;
  late Animation<double> _progressAnimation;
  bool _progressDone = false;

  // ── Page transition anim ─────────────────────────────────────────────────
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => OnboardingModel());

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2400),
    );
    _progressAnimation = CurvedAnimation(
      parent: _progressController,
      curve: Curves.easeInOut,
    );

    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
      value: 1.0,
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _model.dispose();
    _pageController.dispose();
    _progressController.dispose();
    _fadeController.dispose();
    _manufacturerController.dispose();
    _lotController.dispose();
    super.dispose();
  }

  // ── Helpers ───────────────────────────────────────────────────────────────

  double get _questionProgress {
    if (_currentPage < _progressStart) return 0;
    if (_currentPage > _progressEnd) return 1;
    return (_currentPage - _progressStart) /
        (_progressEnd - _progressStart + 1);
  }

  bool get _isIntroPage => _currentPage < _introSlides;
  bool get _isProgressPage => _currentPage == 12;
  bool get _isDonePage => _currentPage == 13;

  bool get _canAdvance {
    switch (_currentPage) {
      case 3:
        return _goals.isNotEmpty;
      case 4:
        return _diuStatus >= 0;
      case 5:
        return _diuType >= 0;
      case 6:
        return true; // DIU info optional
      case 7:
        return _lastPeriod != null;
      case 8:
        return true; // bleeding has default
      case 9:
        return _cycleRegularity >= 0;
      case 10:
        return true; // cycle length has default
      case 11:
        return true; // symptoms optional
      default:
        return true;
    }
  }

  Future<void> _goNext() async {
    if (_currentPage >= _totalPages - 1) return;

    // Skip DIU type (5) and DIU info (6) if user doesn't use DIU
    int nextPage = _currentPage + 1;
    if (_currentPage == 4 && _diuStatus != 0 && _diuStatus != 2) {
      nextPage = 7; // skip pages 5 and 6
    }

    if (nextPage == 12) {
      _startProgress();
    }

    await _fadeController.reverse();
    _pageController.jumpToPage(nextPage);
    setState(() => _currentPage = nextPage);
    _fadeController.forward();
  }

  Future<void> _goBack() async {
    if (_currentPage == 0) return;

    int prevPage = _currentPage - 1;
    // Skip DIU type (5) and DIU info (6) going back if they were skipped
    if (_currentPage == 7 && _diuStatus != 0 && _diuStatus != 2) {
      prevPage = 4;
    }

    await _fadeController.reverse();
    _pageController.jumpToPage(prevPage);
    setState(() => _currentPage = prevPage);
    _fadeController.forward();
  }

  void _startProgress() {
    _progressController.forward().then((_) {
      if (mounted) {
        setState(() => _progressDone = true);
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) _goNext();
        });
      }
    });
  }

  Future<void> _finishOnboarding({bool createAccount = true}) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(kOnboardingCompleteKey, true);
    await prefs.setInt(kOnboardingVersionKey, kOnboardingFlowVersion);

    // Save collected data — read by b_homepage_credencials after signup
    final data = {
      'goals': _goals.toList(),
      'diuStatus': _diuStatus,
      'diuType': _diuType,
      'lastPeriod': _lastPeriod?.toIso8601String(),
      'cycleRegularity': _cycleRegularity,
      'cycleDays': _cycleDays,
      'symptoms': _symptoms.toList(),
      'diuPlacementDate': _diuPlacementDate?.toIso8601String(),
      'diuRemovalDate': _diuRemovalDate?.toIso8601String(),
      'manufacturer': _manufacturerController.text.trim(),
      'lot': _lotController.text.trim(),
      'bleedingDays': _bleedingDays,
    };
    await prefs.setString(kOnboardingDataKey, jsonEncode(data));
    setOnboardingCompleteState(true);

    if (!mounted) return;
    if (createAccount) {
      // Flag tells the auth page to open on the "Criar conta" tab
      await prefs.setBool('_ob_open_signup', true);
      if (mounted) context.goNamed('b_homepageCredencials');
    } else {
      // Sign in anonymously so the user goes straight to the main app
      if (mounted) await authManager.signInAnonymously(context);
      if (mounted) context.goNamed('c_main');
    }
  }

  // ── Build ─────────────────────────────────────────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8FF),
      body: Stack(
        children: [
          // Gradient background
          const _OBBackground(),

          // Pages
          FadeTransition(
            opacity: _fadeAnimation,
            child: PageView(
              controller: _pageController,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                // ── Intro slides ──────────────────────────────────────────
                _IntroSlide(
                  index: 0,
                  onNext: _goNext,
                ),
                _IntroSlide(
                  index: 1,
                  onNext: _goNext,
                ),
                _IntroSlide(
                  index: 2,
                  onNext: _goNext,
                ),

                // ── Question: Goals ───────────────────────────────────────
                _QuestionPage(
                  question: 'O que você quer fazer com o app?',
                  subtitle: 'Escolha quantas opções quiser.',
                  child: _GoalsGrid(
                    selected: _goals,
                    onToggle: (i) => setState(() {
                      _goals.contains(i) ? _goals.remove(i) : _goals.add(i);
                    }),
                  ),
                ),

                // ── Question: DIU status ──────────────────────────────────
                _QuestionPage(
                  question: 'Qual é a sua situação com o DIU?',
                  child: _OptionList(
                    options: const [
                      'Já uso DIU',
                      'Estou pensando em usar',
                      'Acabei de colocar',
                    ],
                    icons: const [
                      Icons.check_circle_rounded,
                      Icons.search_rounded,
                      Icons.new_releases_rounded,
                    ],
                    selected: _diuStatus,
                    onSelect: (i) => setState(() => _diuStatus = i),
                  ),
                ),

                // ── Question: DIU type ────────────────────────────────────
                _QuestionPage(
                  question: 'Que tipo de DIU você usa?',
                  child: _OptionList(
                    options: const [
                      'DIU de cobre (não hormonal)',
                      'DIU hormonal (Mirena, Kyleena…)',
                      'Não sei ao certo',
                    ],
                    icons: const [
                      Icons.healing_rounded,
                      Icons.science_rounded,
                      Icons.help_outline_rounded,
                    ],
                    selected: _diuType,
                    onSelect: (i) => setState(() => _diuType = i),
                  ),
                ),

                // ── Question: DIU info (placement, removal, manufacturer) ─
                _QuestionPage(
                  question: 'Informações do seu DIU',
                  subtitle:
                      'Opcional — ajuda a acompanhar datas e o dispositivo.',
                  child: _DIUInfoCard(
                    placementDate: _diuPlacementDate,
                    removalDate: _diuRemovalDate,
                    manufacturerController: _manufacturerController,
                    lotController: _lotController,
                    onPlacementChanged: (d) =>
                        setState(() => _diuPlacementDate = d),
                    onRemovalChanged: (d) =>
                        setState(() => _diuRemovalDate = d),
                  ),
                ),

                // ── Question: Last period ─────────────────────────────────
                _QuestionPage(
                  question: 'Quando foi sua última menstruação?',
                  subtitle: 'Informe o primeiro dia do último ciclo.',
                  child: _DatePickerCard(
                    selected: _lastPeriod,
                    onChanged: (d) => setState(() => _lastPeriod = d),
                  ),
                ),

                // ── Question: Bleeding duration ───────────────────────────
                _QuestionPage(
                  question: 'Quantos dias dura seu sangramento?',
                  subtitle: 'Duração média durante a menstruação.',
                  child: _BleedingPicker(
                    value: _bleedingDays,
                    onChanged: (v) => setState(() => _bleedingDays = v),
                  ),
                ),

                // ── Question: Cycle regularity ────────────────────────────
                _QuestionPage(
                  question: 'Seu ciclo costuma ser regular?',
                  child: _OptionList(
                    options: const [
                      'Sim, bastante regular',
                      'Às vezes varia um pouco',
                      'É bem irregular',
                      'Não sei dizer',
                    ],
                    icons: const [
                      Icons.calendar_month_rounded,
                      Icons.swap_horiz_rounded,
                      Icons.shuffle_rounded,
                      Icons.question_mark_rounded,
                    ],
                    selected: _cycleRegularity,
                    onSelect: (i) => setState(() => _cycleRegularity = i),
                  ),
                ),

                // ── Question: Cycle length ────────────────────────────────
                _QuestionPage(
                  question: 'Em média, quantos dias dura seu ciclo?',
                  subtitle:
                      'Conta desde o 1º dia da menstruação até o dia anterior à próxima.',
                  child: _CycleLengthPicker(
                    value: _cycleDays,
                    onChanged: (v) => setState(() => _cycleDays = v),
                  ),
                ),

                // ── Question: Symptoms ────────────────────────────────────
                _QuestionPage(
                  question: 'O que você quer monitorar?',
                  subtitle: 'Pode selecionar vários.',
                  child: _SymptomsGrid(
                    selected: _symptoms,
                    onToggle: (i) => setState(() {
                      _symptoms.contains(i)
                          ? _symptoms.remove(i)
                          : _symptoms.add(i);
                    }),
                  ),
                ),

                // ── Progress ──────────────────────────────────────────────
                _ProgressPage(
                  animation: _progressAnimation,
                  done: _progressDone,
                ),

                // ── Done ──────────────────────────────────────────────────
                _DonePage(
                  onCreateAccount: () => _finishOnboarding(createAccount: true),
                  onExplore: () => _finishOnboarding(createAccount: false),
                ),
              ],
            ),
          ),

          // Top bar (back button + progress)
          if (!_isIntroPage && !_isProgressPage && !_isDonePage)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: _OBTopBar(
                  progress: _questionProgress,
                  onBack: _goBack,
                ),
              ),
            ),

          // Bottom next button
          if (!_isIntroPage && !_isProgressPage && !_isDonePage)
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: SafeArea(
                child: _OBNextButton(
                  enabled: _canAdvance,
                  onTap: _goNext,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// BACKGROUND
// ═══════════════════════════════════════════════════════════════════════════

class _OBBackground extends StatelessWidget {
  const _OBBackground();

  @override
  Widget build(BuildContext context) {
    return Positioned.fill(
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFFEFBFF),
              Color(0xFFF8F0FB),
              Color(0xFFFBEDF5),
            ],
          ),
        ),
        child: Stack(
          children: [
            Positioned(
              top: -80,
              right: -80,
              child: _Blob(color: const Color(0x18C8347D), size: 280),
            ),
            Positioned(
              bottom: -60,
              left: -60,
              child: _Blob(color: const Color(0x12A066CC), size: 220),
            ),
          ],
        ),
      ),
    );
  }
}

class _Blob extends StatelessWidget {
  const _Blob({required this.color, required this.size});
  final Color color;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// TOP BAR
// ═══════════════════════════════════════════════════════════════════════════

class _OBTopBar extends StatelessWidget {
  const _OBTopBar({required this.progress, required this.onBack});
  final double progress;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Row(
        children: [
          InkWell(
            onTap: onBack,
            borderRadius: BorderRadius.circular(16),
            child: Container(
              width: 42,
              height: 42,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFEADEF5)),
              ),
              child: const Icon(
                Icons.arrow_back_ios_new_rounded,
                size: 18,
                color: Color(0xFF4E455D),
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 6,
                backgroundColor: const Color(0xFFEDE5F5),
                valueColor:
                    const AlwaysStoppedAnimation<Color>(Color(0xFFC8347D)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// NEXT BUTTON
// ═══════════════════════════════════════════════════════════════════════════

class _OBNextButton extends StatelessWidget {
  const _OBNextButton({required this.enabled, required this.onTap});
  final bool enabled;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 12, 24, 24),
      child: AnimatedOpacity(
        opacity: enabled ? 1.0 : 0.45,
        duration: const Duration(milliseconds: 200),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: FilledButton(
            onPressed: enabled ? onTap : null,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC8347D),
              disabledBackgroundColor: const Color(0xFFD48DAE),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Continuar',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.2,
                  ),
                ),
                SizedBox(width: 8),
                Icon(Icons.arrow_forward_rounded, size: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// INTRO SLIDES
// ═══════════════════════════════════════════════════════════════════════════

class _IntroSlide extends StatelessWidget {
  const _IntroSlide({required this.index, required this.onNext});
  final int index;
  final VoidCallback onNext;

  static const _slides = [
    _SlideData(
      icon: Icons.favorite_rounded,
      color: Color(0xFFC8347D),
      title: 'DIU ConecTa',
      body:
          'O app feito para quem usa DIU — acompanhe seu ciclo, registre sintomas e acesse conteúdo científico em um só lugar.',
      isFirst: true,
    ),
    _SlideData(
      icon: Icons.auto_graph_rounded,
      color: Color(0xFF9B59B6),
      title: 'Ciclo inteligente',
      body:
          'Previsões do ciclo que aprendem a cada menstruação registrada, ficando mais precisas com o tempo e adaptadas ao seu corpo.',
      isFirst: false,
    ),
    _SlideData(
      icon: Icons.local_library_rounded,
      color: Color(0xFF5E9ED6),
      title: 'Conteúdo de qualidade',
      body:
          'Material científico sobre o DIU desenvolvido com apoio de instituições de saúde e pesquisa do Distrito Federal.',
      isFirst: false,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final slide = _slides[index];
    final size = MediaQuery.sizeOf(context);

    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            SizedBox(height: size.height * 0.08),

            // Logo / illustration area
            _IntroIllustration(slide: slide),

            SizedBox(height: size.height * 0.06),

            // Text
            Text(
              slide.title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: index == 0 ? 38 : 30,
                fontWeight: FontWeight.w800,
                color: const Color(0xFF241E31),
                letterSpacing: -0.8,
                height: 1.1,
              ),
            ),
            const SizedBox(height: 16),
            Text(
              slide.body,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 16,
                color: Color(0xFF6B637F),
                height: 1.55,
              ),
            ),

            const Spacer(),

            // Dots
            _SlideDots(current: index, total: 3),
            const SizedBox(height: 20),

            // Button
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: onNext,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC8347D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: Text(
                  index == 2 ? 'Começar' : 'Próximo',
                  style: const TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),

            if (index == 0) ...[
              const SizedBox(height: 12),
              TextButton(
                onPressed: () async {
                  final prefs = await SharedPreferences.getInstance();
                  await prefs.setBool(kOnboardingCompleteKey, true);
                  await prefs.setInt(
                    kOnboardingVersionKey,
                    kOnboardingFlowVersion,
                  );
                  await prefs.setString(kOnboardingDataKey, '{}');
                  setOnboardingCompleteState(true);
                  if (context.mounted) {
                    context.goNamed('b_homepage');
                  }
                },
                child: const Text(
                  'Pular introdução',
                  style: TextStyle(
                    color: Color(0xFF9E8BAF),
                    fontFamily: 'Readex Pro',
                    fontSize: 14,
                  ),
                ),
              ),
            ],
            const SizedBox(height: 12),
          ],
        ),
      ),
    );
  }
}

class _SlideData {
  const _SlideData({
    required this.icon,
    required this.color,
    required this.title,
    required this.body,
    required this.isFirst,
  });
  final IconData icon;
  final Color color;
  final String title;
  final String body;
  final bool isFirst;
}

class _IntroIllustration extends StatelessWidget {
  const _IntroIllustration({required this.slide});
  final _SlideData slide;

  @override
  Widget build(BuildContext context) {
    if (slide.isFirst) {
      // App logo
      return Image.asset(
        'assets/images/Beige_Minimal_Company_Logo_.png',
        width: 210,
        fit: BoxFit.contain,
      );
    }

    return Container(
      width: 120,
      height: 120,
      decoration: BoxDecoration(
        color: slide.color.withValues(alpha: 0.12),
        shape: BoxShape.circle,
      ),
      child: Icon(
        slide.icon,
        color: slide.color,
        size: 58,
      ),
    );
  }
}

class _SlideDots extends StatelessWidget {
  const _SlideDots({required this.current, required this.total});
  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(total, (i) {
        final active = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          width: active ? 24 : 8,
          height: 8,
          decoration: BoxDecoration(
            color: active ? const Color(0xFFC8347D) : const Color(0xFFDDD0E8),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// QUESTION PAGE WRAPPER
// ═══════════════════════════════════════════════════════════════════════════

class _QuestionPage extends StatelessWidget {
  const _QuestionPage({
    required this.question,
    required this.child,
    this.subtitle,
  });
  final String question;
  final String? subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 80, 24, 120),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              question,
              style: const TextStyle(
                fontFamily: 'Outfit',
                fontSize: 26,
                fontWeight: FontWeight.w800,
                color: Color(0xFF241E31),
                letterSpacing: -0.5,
                height: 1.2,
              ),
            ),
            if (subtitle != null) ...[
              const SizedBox(height: 8),
              Text(
                subtitle!,
                style: const TextStyle(
                  fontFamily: 'Readex Pro',
                  fontSize: 14,
                  color: Color(0xFF7A6F8E),
                  height: 1.45,
                ),
              ),
            ],
            const SizedBox(height: 28),
            child,
          ],
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// GOALS GRID (multi-select)
// ═══════════════════════════════════════════════════════════════════════════

class _GoalsGrid extends StatelessWidget {
  const _GoalsGrid({required this.selected, required this.onToggle});
  final Set<int> selected;
  final ValueChanged<int> onToggle;

  static const _goals = [
    ('Acompanhar o ciclo', Icons.loop_rounded),
    ('Monitorar meu DIU de cobre', Icons.track_changes_rounded),
    ('Registrar sintomas', Icons.edit_note_rounded),
    ('Consultar exames', Icons.assignment_rounded),
    ('Aprender sobre DIU de cobre', Icons.local_library_rounded),
    ('Inserir o DIU de cobre', Icons.add_circle_outline_rounded),
    ('Receber lembretes', Icons.notifications_active_rounded),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: List.generate(_goals.length, (i) {
        final (label, icon) = _goals[i];
        final active = selected.contains(i);
        return GestureDetector(
          onTap: () => onToggle(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFFC8347D)
                  : Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color:
                    active ? const Color(0xFFC8347D) : const Color(0xFFE4D8F0),
                width: 1.5,
              ),
              boxShadow: active
                  ? [
                      BoxShadow(
                        color: const Color(0xFFC8347D).withValues(alpha: 0.25),
                        blurRadius: 16,
                        offset: const Offset(0, 6),
                      ),
                    ]
                  : null,
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  icon,
                  size: 20,
                  color: active ? Colors.white : const Color(0xFFC8347D),
                ),
                const SizedBox(width: 10),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: active ? Colors.white : const Color(0xFF3D2F52),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// OPTION LIST (single select)
// ═══════════════════════════════════════════════════════════════════════════

class _OptionList extends StatelessWidget {
  const _OptionList({
    required this.options,
    required this.icons,
    required this.selected,
    required this.onSelect,
  });
  final List<String> options;
  final List<IconData> icons;
  final int selected;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(options.length, (i) {
        final active = selected == i;
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: GestureDetector(
            onTap: () => onSelect(i),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: active
                    ? const Color(0xFFFFF0F6)
                    : Colors.white.withValues(alpha: 0.92),
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: active
                      ? const Color(0xFFC8347D)
                      : const Color(0xFFE4D8F0),
                  width: active ? 2 : 1,
                ),
                boxShadow: active
                    ? [
                        BoxShadow(
                          color:
                              const Color(0xFFC8347D).withValues(alpha: 0.12),
                          blurRadius: 16,
                          offset: const Offset(0, 6),
                        ),
                      ]
                    : const [
                        BoxShadow(
                          color: Color(0x08000000),
                          blurRadius: 8,
                          offset: Offset(0, 4),
                        ),
                      ],
              ),
              child: Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: active
                          ? const Color(0xFFC8347D)
                          : const Color(0xFFF3EDF9),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Icon(
                      icons[i],
                      size: 22,
                      color: active ? Colors.white : const Color(0xFFC8347D),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      options[i],
                      style: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 15,
                        fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                        color: active
                            ? const Color(0xFF8E1652)
                            : const Color(0xFF3D2F52),
                      ),
                    ),
                  ),
                  if (active)
                    const Icon(
                      Icons.check_circle_rounded,
                      color: Color(0xFFC8347D),
                      size: 22,
                    ),
                ],
              ),
            ),
          ),
        );
      }),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// DATE PICKER CARD
// ═══════════════════════════════════════════════════════════════════════════

class _DatePickerCard extends StatelessWidget {
  const _DatePickerCard({required this.selected, required this.onChanged});
  final DateTime? selected;
  final ValueChanged<DateTime> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Quick options
        ..._quickOptions(context),
        const SizedBox(height: 16),
        // Custom date button
        GestureDetector(
          onTap: () => _pickDate(context),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: selected != null
                  ? const Color(0xFFFFF0F6)
                  : Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(
                color: selected != null
                    ? const Color(0xFFC8347D)
                    : const Color(0xFFE4D8F0),
                width: selected != null ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: selected != null
                        ? const Color(0xFFC8347D)
                        : const Color(0xFFF3EDF9),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Icon(
                    Icons.calendar_today_rounded,
                    size: 20,
                    color: selected != null
                        ? Colors.white
                        : const Color(0xFFC8347D),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        selected != null
                            ? 'Data selecionada'
                            : 'Escolher outra data',
                        style: const TextStyle(
                          fontFamily: 'Readex Pro',
                          fontSize: 13,
                          color: Color(0xFF9E8BAF),
                        ),
                      ),
                      if (selected != null)
                        Text(
                          '${selected!.day.toString().padLeft(2, '0')}/${selected!.month.toString().padLeft(2, '0')}/${selected!.year}',
                          style: const TextStyle(
                            fontFamily: 'Readex Pro',
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF8E1652),
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16,
                  color: Color(0xFFC8347D),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _quickOptions(BuildContext context) {
    final now = DateTime.now();
    final options = [
      ('Hoje', now),
      ('Há 1 semana', now.subtract(const Duration(days: 7))),
      ('Há 2 semanas', now.subtract(const Duration(days: 14))),
      ('Há 3 semanas', now.subtract(const Duration(days: 21))),
    ];

    return options.map((opt) {
      final (label, date) = opt;
      final active = selected != null &&
          selected!.year == date.year &&
          selected!.month == date.month &&
          selected!.day == date.day;
      return Padding(
        padding: const EdgeInsets.only(bottom: 10),
        child: GestureDetector(
          onTap: () => onChanged(
            DateTime(date.year, date.month, date.day),
          ),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 14),
            decoration: BoxDecoration(
              color: active
                  ? const Color(0xFFFFF0F6)
                  : Colors.white.withValues(alpha: 0.88),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color:
                    active ? const Color(0xFFC8347D) : const Color(0xFFE4D8F0),
                width: active ? 2 : 1,
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: TextStyle(
                      fontFamily: 'Readex Pro',
                      fontSize: 15,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                      color: active
                          ? const Color(0xFF8E1652)
                          : const Color(0xFF3D2F52),
                    ),
                  ),
                ),
                Text(
                  '${date.day.toString().padLeft(2, '0')}/${date.month.toString().padLeft(2, '0')}',
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 13,
                    color: active
                        ? const Color(0xFFC8347D)
                        : const Color(0xFF9E8BAF),
                    fontWeight: FontWeight.w600,
                  ),
                ),
                if (active) ...[
                  const SizedBox(width: 8),
                  const Icon(Icons.check_circle_rounded,
                      color: Color(0xFFC8347D), size: 18),
                ],
              ],
            ),
          ),
        ),
      );
    }).toList();
  }

  Future<void> _pickDate(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: selected ?? now,
      firstDate: DateTime(now.year - 2),
      lastDate: now,
      locale: const Locale('pt', 'BR'),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFFC8347D),
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      onChanged(DateTime(picked.year, picked.month, picked.day));
    }
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// CYCLE LENGTH PICKER
// ═══════════════════════════════════════════════════════════════════════════

class _CycleLengthPicker extends StatelessWidget {
  const _CycleLengthPicker({required this.value, required this.onChanged});
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final phaseName = _phaseName(value);
    return Column(
      children: [
        // Visual display
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFF0F6), Color(0xFFF8F0FB)],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFE8D5F0)),
          ),
          child: Column(
            children: [
              Text(
                '$value',
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFC8347D),
                  height: 1,
                ),
              ),
              const Text(
                'dias',
                style: TextStyle(
                  fontFamily: 'Readex Pro',
                  fontSize: 18,
                  color: Color(0xFF9E8BAF),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFC8347D).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  phaseName,
                  style: const TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 13,
                    color: Color(0xFF8E1652),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        // Slider
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: const Color(0xFFC8347D),
            inactiveTrackColor: const Color(0xFFEDD8F0),
            thumbColor: const Color(0xFFC8347D),
            overlayColor: const Color(0x20C8347D),
            trackHeight: 6,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            value: value.toDouble(),
            min: 20,
            max: 45,
            divisions: 25,
            onChanged: (v) => onChanged(v.round()),
          ),
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('20 dias',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 12,
                    color: Color(0xFF9E8BAF))),
            Text('45 dias',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 12,
                    color: Color(0xFF9E8BAF))),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Text(
            '💡 O ciclo médio é de 28 dias. Com o DIU de cobre, alguns ciclos ficam um pouco mais longos — isso é normal.',
            style: TextStyle(
              fontFamily: 'Readex Pro',
              fontSize: 13,
              color: Color(0xFF7A6F8E),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  String _phaseName(int days) {
    if (days <= 24) return 'Ciclo curto';
    if (days <= 31) return 'Ciclo dentro do esperado';
    if (days <= 38) return 'Ciclo um pouco longo';
    return 'Ciclo longo';
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// SYMPTOMS GRID (multi-select)
// ═══════════════════════════════════════════════════════════════════════════

class _SymptomsGrid extends StatelessWidget {
  const _SymptomsGrid({required this.selected, required this.onToggle});
  final Set<int> selected;
  final ValueChanged<int> onToggle;

  static final _symptoms = <(String, IconData, Color)>[
    ('Cólicas', Icons.electric_bolt_rounded, const Color(0xFFE91E63)),
    ('Sangramento', Icons.water_drop_rounded, const Color(0xFFC8347D)),
    ('Náusea', Icons.sick_rounded, const Color(0xFF9C27B0)),
    ('Humor / Emocional', Icons.mood_rounded, const Color(0xFF7B1FA2)),
    ('Dor pélvica', Icons.personal_injury_rounded, const Color(0xFF8E1652)),
    ('Cansaço', Icons.battery_2_bar_rounded, const Color(0xFF5C6BC0)),
    ('Dor de cabeça', Icons.psychology_rounded, const Color(0xFF3F51B5)),
    ('Corrimento', Icons.opacity_rounded, const Color(0xFF009688)),
  ];

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: List.generate(_symptoms.length, (i) {
        final (label, icon, color) = _symptoms[i];
        final active = selected.contains(i);
        return GestureDetector(
          onTap: () => onToggle(i),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: active
                  ? color.withValues(alpha: 0.12)
                  : Colors.white.withValues(alpha: 0.92),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: active ? color : const Color(0xFFE4D8F0),
                width: active ? 2 : 1,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(icon,
                    size: 18, color: active ? color : const Color(0xFF9E8BAF)),
                const SizedBox(width: 8),
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 13,
                    fontWeight: active ? FontWeight.w700 : FontWeight.w500,
                    color: active ? color : const Color(0xFF5D5070),
                  ),
                ),
              ],
            ),
          ),
        );
      }),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// DIU INFO CARD (placement date, removal date, manufacturer, lot)
// ═══════════════════════════════════════════════════════════════════════════

class _DIUInfoCard extends StatelessWidget {
  const _DIUInfoCard({
    required this.placementDate,
    required this.removalDate,
    required this.manufacturerController,
    required this.lotController,
    required this.onPlacementChanged,
    required this.onRemovalChanged,
  });

  final DateTime? placementDate;
  final DateTime? removalDate;
  final TextEditingController manufacturerController;
  final TextEditingController lotController;
  final ValueChanged<DateTime?> onPlacementChanged;
  final ValueChanged<DateTime?> onRemovalChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _DIUDateCard(
          label: 'Data de colocação do DIU',
          hint: 'Quando foi inserido',
          value: placementDate,
          allowFuture: false,
          onChanged: onPlacementChanged,
        ),
        const SizedBox(height: 14),
        _DIUDateCard(
          label: 'Data prevista de remoção',
          hint: 'Quando planeja retirar',
          value: removalDate,
          allowFuture: true,
          onChanged: onRemovalChanged,
        ),
        const SizedBox(height: 14),
        _OBTextField(
          controller: manufacturerController,
          label: 'Fabricante / Modelo',
          hint: 'Ex.: TCu 380A, Mirena, Kyleena…',
          icon: Icons.label_outline_rounded,
        ),
        const SizedBox(height: 12),
        _OBTextField(
          controller: lotController,
          label: 'Lote (opcional)',
          hint: 'Ex.: LT-2026-014',
          icon: Icons.numbers_rounded,
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Text(
            'Todos os campos são opcionais. Você pode preencher depois nas configurações.',
            style: TextStyle(
              fontFamily: 'Readex Pro',
              fontSize: 13,
              color: Color(0xFF7A6F8E),
              height: 1.45,
            ),
          ),
        ),
      ],
    );
  }
}

class _DIUDateCard extends StatelessWidget {
  const _DIUDateCard({
    required this.label,
    required this.hint,
    required this.value,
    required this.allowFuture,
    required this.onChanged,
  });

  final String label;
  final String hint;
  final DateTime? value;
  final bool allowFuture;
  final ValueChanged<DateTime?> onChanged;

  @override
  Widget build(BuildContext context) {
    final active = value != null;
    return GestureDetector(
      onTap: () => _pick(context),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: active
              ? const Color(0xFFFFF0F6)
              : Colors.white.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: active ? const Color(0xFFC8347D) : const Color(0xFFE4D8F0),
            width: active ? 2 : 1,
          ),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color:
                    active ? const Color(0xFFC8347D) : const Color(0xFFF3EDF9),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                Icons.calendar_today_rounded,
                size: 18,
                color: active ? Colors.white : const Color(0xFFC8347D),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: const TextStyle(
                      fontFamily: 'Readex Pro',
                      fontSize: 13,
                      fontWeight: FontWeight.w600,
                      color: Color(0xFF7A6F8E),
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    active
                        ? '${value!.day.toString().padLeft(2, '0')}/${value!.month.toString().padLeft(2, '0')}/${value!.year}'
                        : hint,
                    style: TextStyle(
                      fontFamily: 'Readex Pro',
                      fontSize: 15,
                      fontWeight: active ? FontWeight.w700 : FontWeight.w400,
                      color: active
                          ? const Color(0xFF8E1652)
                          : const Color(0xFFBAAEC8),
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_forward_ios_rounded,
              size: 14,
              color: active ? const Color(0xFFC8347D) : const Color(0xFFBAAEC8),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: value ?? now,
      firstDate: DateTime(now.year - 10),
      lastDate: allowFuture ? DateTime(now.year + 15) : now,
      locale: const Locale('pt', 'BR'),
      builder: (ctx, child) => Theme(
        data: Theme.of(ctx).copyWith(
          colorScheme: const ColorScheme.light(
            primary: Color(0xFFC8347D),
            onPrimary: Colors.white,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      onChanged(DateTime(picked.year, picked.month, picked.day));
    }
  }
}

class _OBTextField extends StatelessWidget {
  const _OBTextField({
    required this.controller,
    required this.label,
    required this.hint,
    required this.icon,
  });

  final TextEditingController controller;
  final String label;
  final String hint;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      style: const TextStyle(
        fontFamily: 'Readex Pro',
        fontSize: 15,
        color: Color(0xFF3D2F52),
      ),
      decoration: InputDecoration(
        labelText: label,
        hintText: hint,
        prefixIcon: Icon(icon, size: 20, color: const Color(0xFFC8347D)),
        filled: true,
        fillColor: Colors.white.withValues(alpha: 0.92),
        labelStyle: const TextStyle(
          fontFamily: 'Readex Pro',
          color: Color(0xFF9E8BAF),
          fontWeight: FontWeight.w500,
        ),
        hintStyle: const TextStyle(
          fontFamily: 'Readex Pro',
          color: Color(0xFFBAAEC8),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE4D8F0)),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFE4D8F0)),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: const BorderSide(color: Color(0xFFC8347D), width: 1.5),
        ),
      ),
    );
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// BLEEDING DURATION PICKER
// ═══════════════════════════════════════════════════════════════════════════

class _BleedingPicker extends StatelessWidget {
  const _BleedingPicker({required this.value, required this.onChanged});
  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(vertical: 28),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFFF0F6), Color(0xFFF8F0FB)],
            ),
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: const Color(0xFFE8D5F0)),
          ),
          child: Column(
            children: [
              Text(
                '$value',
                style: const TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 72,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFFC8347D),
                  height: 1,
                ),
              ),
              const Text(
                'dias',
                style: TextStyle(
                  fontFamily: 'Readex Pro',
                  fontSize: 18,
                  color: Color(0xFF9E8BAF),
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 8),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFC8347D).withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999),
                ),
                child: Text(
                  _label(value),
                  style: const TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 13,
                    color: Color(0xFF8E1652),
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: const Color(0xFFC8347D),
            inactiveTrackColor: const Color(0xFFEDD8F0),
            thumbColor: const Color(0xFFC8347D),
            overlayColor: const Color(0x20C8347D),
            trackHeight: 6,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 12),
          ),
          child: Slider(
            value: value.toDouble(),
            min: 2,
            max: 10,
            divisions: 8,
            onChanged: (v) => onChanged(v.round()),
          ),
        ),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('2 dias',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 12,
                    color: Color(0xFF9E8BAF))),
            Text('10 dias',
                style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 12,
                    color: Color(0xFF9E8BAF))),
          ],
        ),
        const SizedBox(height: 16),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(18),
          ),
          child: const Text(
            '💡 O sangramento médio dura entre 3 e 7 dias. Com o DIU de cobre, alguns ciclos ficam um pouco mais intensos no início — isso é normal.',
            style: TextStyle(
              fontFamily: 'Readex Pro',
              fontSize: 13,
              color: Color(0xFF7A6F8E),
              height: 1.5,
            ),
          ),
        ),
      ],
    );
  }

  String _label(int days) {
    if (days <= 3) return 'Sangramento curto';
    if (days <= 5) return 'Duração média';
    if (days <= 7) return 'Um pouco longo';
    return 'Sangramento prolongado';
  }
}

// ═══════════════════════════════════════════════════════════════════════════
// PROGRESS PAGE
// ═══════════════════════════════════════════════════════════════════════════

class _ProgressPage extends StatelessWidget {
  const _ProgressPage({required this.animation, required this.done});
  final Animation<double> animation;
  final bool done;

  static const _steps = [
    'Analisando seu perfil…',
    'Calibrando o ciclo…',
    'Preparando previsões…',
    'Tudo pronto!',
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 36),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Animated ring
              AnimatedBuilder(
                animation: animation,
                builder: (context, _) {
                  return SizedBox(
                    width: 140,
                    height: 140,
                    child: CustomPaint(
                      painter: _ProgressRingPainter(progress: animation.value),
                      child: Center(
                        child: done
                            ? const Icon(
                                Icons.check_rounded,
                                color: Color(0xFFC8347D),
                                size: 48,
                              )
                            : Text(
                                '${(animation.value * 100).round()}%',
                                style: const TextStyle(
                                  fontFamily: 'Outfit',
                                  fontSize: 28,
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFFC8347D),
                                ),
                              ),
                      ),
                    ),
                  );
                },
              ),
              const SizedBox(height: 40),
              const Text(
                'Criando seu perfil personalizado',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Outfit',
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF241E31),
                  letterSpacing: -0.3,
                ),
              ),
              const SizedBox(height: 24),
              AnimatedBuilder(
                animation: animation,
                builder: (context, _) {
                  final idx = math.min(
                    (animation.value * _steps.length).floor(),
                    _steps.length - 1,
                  );
                  return Text(
                    _steps[idx],
                    style: const TextStyle(
                      fontFamily: 'Readex Pro',
                      fontSize: 15,
                      color: Color(0xFF7A6F8E),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ProgressRingPainter extends CustomPainter {
  const _ProgressRingPainter({required this.progress});
  final double progress;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - 16) / 2;
    const strokeWidth = 10.0;

    // Track
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = const Color(0xFFEDD8F0)
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth,
    );

    // Arc
    final paint = Paint()
      ..color = const Color(0xFFC8347D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      paint,
    );
  }

  @override
  bool shouldRepaint(_ProgressRingPainter old) => old.progress != progress;
}

// ═══════════════════════════════════════════════════════════════════════════
// DONE PAGE
// ═══════════════════════════════════════════════════════════════════════════

class _DonePage extends StatelessWidget {
  const _DonePage({
    required this.onCreateAccount,
    required this.onExplore,
  });
  final VoidCallback onCreateAccount;
  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 28),
        child: Column(
          children: [
            const Spacer(),

            // Checkmark
            Container(
              width: 110,
              height: 110,
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFF93B0), Color(0xFFC8347D)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFC8347D).withValues(alpha: 0.3),
                    blurRadius: 30,
                    offset: const Offset(0, 12),
                  ),
                ],
              ),
              child: const Icon(
                Icons.check_rounded,
                color: Colors.white,
                size: 56,
              ),
            ),
            const SizedBox(height: 32),

            const Text(
              'Tudo pronto!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Outfit',
                fontSize: 34,
                fontWeight: FontWeight.w800,
                color: Color(0xFF241E31),
                letterSpacing: -0.8,
              ),
            ),
            const SizedBox(height: 14),
            const Text(
              'Crie sua conta para salvar seu acompanhamento e não perder nenhum dado entre sessões.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 16,
                color: Color(0xFF6B637F),
                height: 1.55,
              ),
            ),
            const SizedBox(height: 12),
            // Feature pills
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.center,
              children: const [
                _FeaturePill('Previsões salvas'),
                _FeaturePill('Histórico completo'),
                _FeaturePill('Registros sincronizados'),
              ],
            ),

            const Spacer(),

            // Buttons
            SizedBox(
              width: double.infinity,
              height: 56,
              child: FilledButton(
                onPressed: onCreateAccount,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC8347D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Criar conta gratuita',
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                onPressed: onExplore,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF7A6F8E),
                  side: const BorderSide(color: Color(0xFFDDD0E8)),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                child: const Text(
                  'Explorar sem conta',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

class _FeaturePill extends StatelessWidget {
  const _FeaturePill(this.label);
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0F6),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFFFD0E4)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.check_rounded, size: 14, color: Color(0xFFC8347D)),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              fontFamily: 'Readex Pro',
              fontSize: 13,
              fontWeight: FontWeight.w600,
              color: Color(0xFF8E1652),
            ),
          ),
        ],
      ),
    );
  }
}
