import '/auth/firebase_auth/auth_util.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'b_homepage_model.dart';
export 'b_homepage_model.dart';

class BHomepageWidget extends StatefulWidget {
  const BHomepageWidget({super.key});

  @override
  State<BHomepageWidget> createState() => _BHomepageWidgetState();
}

class _BHomepageWidgetState extends State<BHomepageWidget> {
  late BHomepageModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => BHomepageModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 760.0;
    final theme = FlutterFlowTheme.of(context);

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
                    horizontal: compact ? 16.0 : 24.0,
                    vertical: 24.0,
                  ),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 980.0),
                    child: compact
                        ? Column(
                            children: [
                              const _LandingPreviewCard(compact: true),
                              const SizedBox(height: 18.0),
                              _LandingContentCard(theme: theme, compact: true),
                            ],
                          )
                        : Row(
                            children: [
                              Expanded(
                                flex: 6,
                                child: _LandingContentCard(
                                  theme: theme,
                                  compact: false,
                                ),
                              ),
                              const SizedBox(width: 24.0),
                              const Expanded(
                                flex: 5,
                                child: _LandingPreviewCard(compact: false),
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

class _LandingContentCard extends StatelessWidget {
  const _LandingContentCard({
    required this.theme,
    required this.compact,
  });

  final FlutterFlowTheme theme;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 22.0 : 30.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.86),
        borderRadius: BorderRadius.circular(36.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140E0A1F),
            blurRadius: 30.0,
            offset: Offset(0.0, 16.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DIU ConecTa',
            style: theme.displaySmall.override(
              fontFamily: 'Outfit',
              color: const Color(0xFF241E31),
              fontSize: compact ? 38.0 : 52.0,
              letterSpacing: -1.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 12.0),
          Text(
            'Informação, acompanhamento e acolhimento em uma experiência mais leve e organizada para quem usa ou quer entender o DIU de cobre.',
            style: theme.bodyLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6B637F),
              fontSize: compact ? 16.0 : 18.0,
              letterSpacing: 0.0,
              lineHeight: 1.6,
            ),
          ),
          const SizedBox(height: 20.0),
          Wrap(
            spacing: 10.0,
            runSpacing: 10.0,
            children: const [
              _InfoPill(label: 'Calendário inteligente'),
              _InfoPill(label: 'Sintomas e exames'),
              _InfoPill(label: 'Conteúdo guiado'),
            ],
          ),
          const SizedBox(height: 22.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(18.0),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFFFF2F6),
                  Color(0xFFF7F1FF),
                ],
              ),
              borderRadius: BorderRadius.circular(24.0),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Acompanhe tudo num painel bonito e organizado.',
                  style: theme.titleMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF2E253B),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 10.0),
                Text(
                  'Entre para acompanhar o ciclo, registrar sintomas, consultar exames e explorar conteúdos sobre o DIU de cobre.',
                  style: theme.bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF70667F),
                    letterSpacing: 0.0,
                    lineHeight: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22.0),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: () => context.goNamed('b_homepageCredencials'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF6F93),
                minimumSize: const Size.fromHeight(56.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              child: const Text(
                'Entrar no app',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
          const SizedBox(height: 12.0),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () async {
                await authManager.signInAnonymously(context);
                if (context.mounted) context.goNamed('c_main');
              },
              style: TextButton.styleFrom(
                minimumSize: const Size.fromHeight(52.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              child: const Text(
                'Explorar sem conta',
                style: TextStyle(
                  color: Color(0xFF6B5E80),
                  fontSize: 15.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          const SizedBox(height: 4.0),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => context.goNamed('a_acesso_adm'),
              style: OutlinedButton.styleFrom(
                side: BorderSide(color: Colors.white.withValues(alpha: 0.96)),
                minimumSize: const Size.fromHeight(54.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20.0),
                ),
              ),
              child: const Text(
                'Acesso do administrador',
                style: TextStyle(
                  color: Color(0xFF342A43),
                  fontSize: 15.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _LandingPreviewCard extends StatelessWidget {
  const _LandingPreviewCard({required this.compact});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18.0 : 24.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(36.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
      ),
      child: Column(
        children: [
          _PhoneMockup(title: 'Ciclo organizado', compact: compact),
          const SizedBox(height: 14.0),
          _PhoneMockup(title: 'Conteúdo guiado', compact: compact),
        ],
      ),
    );
  }
}

class _PhoneMockup extends StatelessWidget {
  const _PhoneMockup({
    required this.title,
    required this.compact,
  });

  final String title;
  final bool compact;

  bool get _isCycle => title.contains('Ciclo');

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: _isCycle ? const Color(0xFFFEEDF4) : const Color(0xFFF0EDFC),
        borderRadius: BorderRadius.circular(32.0),
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(26.0),
        ),
        child: _isCycle
            ? _CyclePreview(compact: compact)
            : _ContentPreview(compact: compact),
      ),
    );
  }
}

class _CyclePreview extends StatelessWidget {
  const _CyclePreview({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28.0,
              height: 28.0,
              decoration: const BoxDecoration(
                  color: Color(0xFFFFDDE8), shape: BoxShape.circle),
              child: const Icon(Icons.calendar_month_rounded,
                  color: Color(0xFFFF6F93), size: 16.0),
            ),
            const SizedBox(width: 8.0),
            const Text('Ciclo organizado',
                style: TextStyle(
                    color: Color(0xFF2D243A),
                    fontSize: 15.0,
                    fontWeight: FontWeight.w800)),
          ],
        ),
        const SizedBox(height: 14.0),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(14.0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFFFFF2F6), Color(0xFFF7F1FF)]),
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text('Próxima menstruação',
                  style: TextStyle(
                      color: Color(0xFF8A7FA0),
                      fontSize: 11.0,
                      fontWeight: FontWeight.w600)),
              const SizedBox(height: 4.0),
              const Text('Em 12 dias',
                  style: TextStyle(
                      color: Color(0xFFFF6F93),
                      fontSize: 18.0,
                      fontWeight: FontWeight.w800)),
              const SizedBox(height: 12.0),
              Row(
                children: List.generate(
                    7,
                    (i) => Expanded(
                          child: Container(
                            height: 38.0,
                            margin: EdgeInsets.only(right: i == 6 ? 0 : 5),
                            decoration: BoxDecoration(
                              color: i == 2
                                  ? const Color(0xFFFF6F93)
                                  : i == 3 || i == 4
                                      ? const Color(0xFFFFB8CC)
                                      : const Color(0xFFF5F0FA),
                              borderRadius: BorderRadius.circular(12.0),
                            ),
                            child: Center(
                                child: Text('${15 + i}',
                                    style: TextStyle(
                                        color: i <= 4 && i >= 2
                                            ? Colors.white
                                            : const Color(0xFF7B6F8C),
                                        fontSize: 12.0,
                                        fontWeight: FontWeight.w700))),
                          ),
                        )),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12.0),
        Row(
          children: [
            _MiniStatBox(
                label: 'Ciclo',
                value: '28d',
                color: const Color(0xFFFFF2F6),
                textColor: const Color(0xFFFF6F93)),
            const SizedBox(width: 8.0),
            _MiniStatBox(
                label: 'Duração',
                value: '5d',
                color: const Color(0xFFF4F0FB),
                textColor: const Color(0xFF8A6AE4)),
            const SizedBox(width: 8.0),
            _MiniStatBox(
                label: 'Fértil',
                value: '14°',
                color: const Color(0xFFEDF7F0),
                textColor: const Color(0xFF3CB371)),
          ],
        ),
      ],
    );
  }
}

class _ContentPreview extends StatelessWidget {
  const _ContentPreview({required this.compact});
  final bool compact;

  @override
  Widget build(BuildContext context) {
    const articles = [
      (
        'O que é o DIU de cobre?',
        'Essencial',
        Color(0xFFFFEEF4),
        Color(0xFFFF6F93)
      ),
      (
        'Cuidados após a colocação',
        'Consulta',
        Color(0xFFF4F0FB),
        Color(0xFF8A6AE4)
      ),
      (
        'Mitos sobre o DIU de cobre',
        'Guia',
        Color(0xFFEDF7F0),
        Color(0xFF3CB371)
      ),
      (
        'Verdades sobre o DIU de cobre',
        'Guia',
        Color(0xFFF8F3FA),
        Color(0xFFC8347D)
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 28.0,
              height: 28.0,
              decoration: const BoxDecoration(
                  color: Color(0xFFEDE8FB), shape: BoxShape.circle),
              child: const Icon(Icons.menu_book_rounded,
                  color: Color(0xFF8A6AE4), size: 16.0),
            ),
            const SizedBox(width: 8.0),
            const Text('Conteúdo guiado',
                style: TextStyle(
                    color: Color(0xFF2D243A),
                    fontSize: 15.0,
                    fontWeight: FontWeight.w800)),
          ],
        ),
        const SizedBox(height: 14.0),
        for (final (title, tag, tagBg, tagColor) in articles) ...[
          Container(
            width: double.infinity,
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F6FC),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8.0, vertical: 4.0),
                        decoration: BoxDecoration(
                            color: tagBg,
                            borderRadius: BorderRadius.circular(999.0)),
                        child: Text(tag,
                            style: TextStyle(
                                color: tagColor,
                                fontSize: 10.0,
                                fontWeight: FontWeight.w700)),
                      ),
                      const SizedBox(height: 4.0),
                      Text(title,
                          style: const TextStyle(
                              color: Color(0xFF2D243A),
                              fontSize: 12.0,
                              fontWeight: FontWeight.w700),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis),
                    ],
                  ),
                ),
                const SizedBox(width: 8.0),
                const Icon(Icons.arrow_forward_ios_rounded,
                    color: Color(0xFFBBB0CC), size: 14.0),
              ],
            ),
          ),
          const SizedBox(height: 7.0),
        ],
      ],
    );
  }
}

class _MiniStatBox extends StatelessWidget {
  const _MiniStatBox(
      {required this.label,
      required this.value,
      required this.color,
      required this.textColor});
  final String label;
  final String value;
  final Color color;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        decoration: BoxDecoration(
            color: color, borderRadius: BorderRadius.circular(14.0)),
        child: Column(
          children: [
            Text(value,
                style: TextStyle(
                    color: textColor,
                    fontSize: 16.0,
                    fontWeight: FontWeight.w800)),
            const SizedBox(height: 2.0),
            Text(label,
                style: const TextStyle(
                    color: Color(0xFF9B90AD),
                    fontSize: 10.0,
                    fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }
}

class _InfoPill extends StatelessWidget {
  const _InfoPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF5A516B),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
