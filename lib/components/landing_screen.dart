import '/flutter_flow/flutter_flow_theme.dart';
import 'package:flutter/material.dart';

class LandingScreen extends StatelessWidget {
  const LandingScreen({
    super.key,
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.secondaryLabel,
    required this.onPrimaryTap,
    required this.onSecondaryTap,
  });

  final String title;
  final String subtitle;
  final String primaryLabel;
  final String secondaryLabel;
  final VoidCallback onPrimaryTap;
  final VoidCallback onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FB),
      body: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
          FocusManager.instance.primaryFocus?.unfocus();
        },
        child: Stack(
          children: [
            const Positioned.fill(child: _LandingBackdrop()),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final wideLayout = constraints.maxWidth >= 1080.0;
                  final contentWidth = wideLayout ? 1280.0 : 620.0;

                  return Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20.0,
                        vertical: 24.0,
                      ),
                      child: ConstrainedBox(
                        constraints: BoxConstraints(maxWidth: contentWidth),
                        child: wideLayout
                            ? Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Expanded(
                                    flex: 12,
                                    child: _LandingContentCard(
                                      title: title,
                                      subtitle: subtitle,
                                      primaryLabel: primaryLabel,
                                      secondaryLabel: secondaryLabel,
                                      onPrimaryTap: onPrimaryTap,
                                      onSecondaryTap: onSecondaryTap,
                                    ),
                                  ),
                                  const SizedBox(width: 30.0),
                                  const Expanded(
                                    flex: 11,
                                    child: _PhoneGallery(),
                                  ),
                                ],
                              )
                            : Column(
                                children: [
                                  const _PhoneGallery(compact: true),
                                  const SizedBox(height: 18.0),
                                  _LandingContentCard(
                                    title: title,
                                    subtitle: subtitle,
                                    primaryLabel: primaryLabel,
                                    secondaryLabel: secondaryLabel,
                                    onPrimaryTap: onPrimaryTap,
                                    onSecondaryTap: onSecondaryTap,
                                  ),
                                ],
                              ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LandingBackdrop extends StatelessWidget {
  const _LandingBackdrop();

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned.fill(
          child: DecoratedBox(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFFF8F5FC),
                  Color(0xFFF5F1FB),
                  Color(0xFFFBE7F1),
                ],
              ),
            ),
          ),
        ),
        Positioned.fill(
          child: Opacity(
            opacity: 0.36,
            child: Row(
              children: List.generate(
                20,
                (index) => Expanded(
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 5.0),
                    decoration: BoxDecoration(
                      color: index.isEven
                          ? const Color(0xFFFFFFFF)
                          : const Color(0x00FFFFFF),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        const Positioned(
          top: -120.0,
          right: -40.0,
          child: _Aura(size: 320.0, color: Color(0x33FFA6BF)),
        ),
        const Positioned(
          bottom: -140.0,
          left: -80.0,
          child: _Aura(size: 340.0, color: Color(0x2BB38BFF)),
        ),
      ],
    );
  }
}

class _LandingContentCard extends StatelessWidget {
  const _LandingContentCard({
    required this.title,
    required this.subtitle,
    required this.primaryLabel,
    required this.secondaryLabel,
    required this.onPrimaryTap,
    required this.onSecondaryTap,
  });

  final String title;
  final String subtitle;
  final String primaryLabel;
  final String secondaryLabel;
  final VoidCallback onPrimaryTap;
  final VoidCallback onSecondaryTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 460.0;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(compact ? 22.0 : 30.0),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.74),
            borderRadius: BorderRadius.circular(40.0),
            border: Border.all(color: Colors.white.withValues(alpha: 0.92)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x140E0A1F),
                blurRadius: 36.0,
                offset: Offset(0.0, 20.0),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12.0,
                      vertical: 10.0,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFF0F5),
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircleAvatar(
                          radius: 12.0,
                          backgroundColor: const Color(0xFFFF6F93),
                          child: Image.asset(
                            'assets/images/Beige_Minimal_Company_Logo_.png',
                            width: 16.0,
                            fit: BoxFit.contain,
                          ),
                        ),
                        const SizedBox(width: 8.0),
                        Text(
                          'Entrada premium',
                          style: theme.labelLarge.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF423649),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14.0,
                      vertical: 10.0,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                    child: Text(
                      'Acolhimento + clareza',
                      style: theme.labelLarge.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF6A5A75),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24.0),
              Text(
                title,
                style: theme.displaySmall.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF241E31),
                  fontSize: compact ? 36.0 : 52.0,
                  letterSpacing: -1.0,
                  fontWeight: FontWeight.w700,
                  lineHeight: 1.04,
                ),
              ),
              const SizedBox(height: 14.0),
              Text(
                subtitle,
                style: theme.bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6B637F),
                  fontSize: compact ? 16.0 : 18.0,
                  letterSpacing: 0.0,
                  lineHeight: 1.6,
                ),
              ),
              const SizedBox(height: 22.0),
              Wrap(
                spacing: 10.0,
                runSpacing: 10.0,
                children: const [
                  _LandingPill(
                    icon: Icons.calendar_month_rounded,
                    label: 'Calendario inteligente',
                  ),
                  _LandingPill(
                    icon: Icons.favorite_rounded,
                    label: 'Sintomas e rotina',
                  ),
                  _LandingPill(
                    icon: Icons.menu_book_rounded,
                    label: 'Conteudo guiado',
                  ),
                ],
              ),
              const SizedBox(height: 24.0),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20.0),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFFFFF2F6),
                      Color(0xFFF7F1FF),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(28.0),
                ),
                child: Column(
                  children: const [
                    _FeatureLine(
                      title:
                          'Acompanhe ciclo, sintomas e exames sem telas pesadas',
                      description:
                          'A experiência foi redesenhada para parecer um app de cuidado pessoal, não um monte de cards empilhados.',
                    ),
                    SizedBox(height: 14.0),
                    _FeatureLine(
                      title:
                          'Leia e consulte informações do DIU com mais calma',
                      description:
                          'A entrada e a navegação passam a priorizar contexto, clareza e rotina diária.',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 22.0),
              LayoutBuilder(
                builder: (context, constraints) {
                  final stacked = constraints.maxWidth < 460.0;

                  if (stacked) {
                    return Column(
                      children: [
                        _PrimaryButton(
                          label: primaryLabel,
                          onTap: onPrimaryTap,
                        ),
                        const SizedBox(height: 10.0),
                        _SecondaryButton(
                          label: secondaryLabel,
                          onTap: onSecondaryTap,
                        ),
                      ],
                    );
                  }

                  return Row(
                    children: [
                      Expanded(
                        child: _PrimaryButton(
                          label: primaryLabel,
                          onTap: onPrimaryTap,
                        ),
                      ),
                      const SizedBox(width: 12.0),
                      Expanded(
                        child: _SecondaryButton(
                          label: secondaryLabel,
                          onTap: onSecondaryTap,
                        ),
                      ),
                    ],
                  );
                },
              ),
              const SizedBox(height: 18.0),
              const _LandingMetricsRow(),
            ],
          ),
        );
      },
    );
  }
}

class _PhoneGallery extends StatelessWidget {
  const _PhoneGallery({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final phones = [
      const _PhoneMockup(mode: _PhoneMode.overview),
      const _PhoneMockup(mode: _PhoneMode.calendar),
      const _PhoneMockup(mode: _PhoneMode.feed),
    ];

    if (compact) {
      return Column(
        children: [
          SizedBox(
            height: 520.0,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 4.0),
              itemBuilder: (context, index) => SizedBox(
                width: 290.0,
                child: phones[index],
              ),
              separatorBuilder: (context, index) => const SizedBox(width: 14.0),
              itemCount: phones.length,
            ),
          ),
          const SizedBox(height: 12.0),
          Text(
            'Uma visualização premium da jornada, do calendário e do conteúdo.',
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6B637F),
                  letterSpacing: 0.0,
                ),
          ),
        ],
      );
    }

    return SizedBox(
      height: 760.0,
      child: Stack(
        clipBehavior: Clip.none,
        children: const [
          Positioned(
            left: 0.0,
            bottom: 0.0,
            child: SizedBox(
              width: 250.0,
              child: _PhoneMockup(mode: _PhoneMode.overview),
            ),
          ),
          Positioned(
            left: 180.0,
            top: 20.0,
            child: SizedBox(
              width: 260.0,
              child: _PhoneMockup(mode: _PhoneMode.calendar),
            ),
          ),
          Positioned(
            right: 0.0,
            bottom: 26.0,
            child: SizedBox(
              width: 250.0,
              child: _PhoneMockup(mode: _PhoneMode.feed),
            ),
          ),
        ],
      ),
    );
  }
}

enum _PhoneMode { overview, calendar, feed }

class _PhoneMockup extends StatelessWidget {
  const _PhoneMockup({required this.mode});

  final _PhoneMode mode;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(11.0),
      decoration: BoxDecoration(
        color: const Color(0xFFEFF1F8),
        borderRadius: BorderRadius.circular(36.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x160E0A1F),
            blurRadius: 30.0,
            offset: Offset(0.0, 18.0),
          ),
        ],
      ),
      child: Container(
        height: 500.0,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(30.0),
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16.0, 10.0, 16.0, 0.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    '9:41',
                    style: TextStyle(
                      color: Color(0xFF2A2134),
                      fontSize: 12.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Container(
                    width: 80.0,
                    height: 22.0,
                    decoration: BoxDecoration(
                      color: const Color(0xFF121212),
                      borderRadius: BorderRadius.circular(999.0),
                    ),
                  ),
                  const SizedBox(width: 20.0),
                ],
              ),
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(16.0, 16.0, 16.0, 18.0),
                child: switch (mode) {
                  _PhoneMode.overview => const _OverviewPhoneBody(),
                  _PhoneMode.calendar => const _CalendarPhoneBody(),
                  _PhoneMode.feed => const _FeedPhoneBody(),
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _OverviewPhoneBody extends StatelessWidget {
  const _OverviewPhoneBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PhoneTopLine(),
        const SizedBox(height: 14.0),
        Row(
          children: const [
            _TagChip(label: 'Hoje', active: true),
            SizedBox(width: 8.0),
            _TagChip(label: 'Ciclo'),
          ],
        ),
        const SizedBox(height: 14.0),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18.0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xFFFDF6FA),
                Color(0xFFF7EAFE),
              ],
            ),
            borderRadius: BorderRadius.circular(24.0),
          ),
          child: Column(
            children: [
              Container(
                height: 150.0,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.72),
                  borderRadius: BorderRadius.circular(20.0),
                ),
                alignment: Alignment.center,
                child: Image.asset(
                  'assets/images/themainhomepage.png',
                  height: 110.0,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 16.0),
              const Text(
                'Dia 12 do ciclo',
                style: TextStyle(
                  color: Color(0xFF241E31),
                  fontSize: 24.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(height: 6.0),
              const Text(
                'Painel premium do seu acompanhamento',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF756C89),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14.0),
        const Text(
          'Insights diarios',
          style: TextStyle(
            color: Color(0xFF2A2134),
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 10.0),
        Row(
          children: const [
            Expanded(
              child: _MiniInsightCard(
                title: 'Periodo fertil',
                subtitle: 'Estimativa',
                accent: Color(0xFFFF8AA9),
              ),
            ),
            SizedBox(width: 10.0),
            Expanded(
              child: _MiniInsightCard(
                title: 'Próxima menstruação',
                    subtitle: 'Previsão',
                accent: Color(0xFFB48DFF),
              ),
            ),
          ],
        ),
        const Spacer(),
        const _PhoneBottomTabs(activeIndex: 0),
      ],
    );
  }
}

class _CalendarPhoneBody extends StatelessWidget {
  const _CalendarPhoneBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: const [
            CircleAvatar(
              radius: 18.0,
              backgroundColor: Color(0xFFF3F1F9),
              child: Icon(Icons.close_rounded, color: Color(0xFF383040)),
            ),
            Spacer(),
            CircleAvatar(
              radius: 18.0,
              backgroundColor: Color(0xFFF3F1F9),
              child: Icon(Icons.tune_rounded, color: Color(0xFF383040)),
            ),
          ],
        ),
        const SizedBox(height: 16.0),
        Row(
          children: const [
            Expanded(child: _ToggleChip(label: 'Mes', active: true)),
            SizedBox(width: 8.0),
            Expanded(child: _ToggleChip(label: 'Ano')),
          ],
        ),
        const SizedBox(height: 14.0),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18.0),
          decoration: BoxDecoration(
            color: const Color(0xFFF6F4FA),
            borderRadius: BorderRadius.circular(24.0),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  Text(
                    'Janeiro 23',
                    style: TextStyle(
                      color: Color(0xFF241E31),
                      fontSize: 18.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Spacer(),
                  Icon(Icons.calendar_month_rounded, color: Color(0xFF8E6AE8)),
                ],
              ),
              const SizedBox(height: 14.0),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _DayLabel('Seg'),
                  _DayLabel('Ter'),
                  _DayLabel('Qua'),
                  _DayLabel('Qui'),
                  _DayLabel('Sex'),
                  _DayLabel('Sab'),
                  _DayLabel('Dom'),
                ],
              ),
              const SizedBox(height: 10.0),
              Wrap(
                spacing: 8.0,
                runSpacing: 8.0,
                children: List.generate(
                  28,
                  (index) => _CalendarCell(
                    label: '${index + 1}',
                    active: index == 11 || index == 12 || index == 13,
                    highlighted: index == 12,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16.0),
        const Text(
          'Calendario de acompanhamento',
          style: TextStyle(
            color: Color(0xFF2A2134),
            fontSize: 16.0,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8.0),
        const Text(
          'Visual premium para previsões de ciclo, sinais e marcações importantes.',
          style: TextStyle(
            color: Color(0xFF746C88),
            fontSize: 13.0,
            height: 1.5,
          ),
        ),
        const Spacer(),
        Container(
          width: double.infinity,
          height: 48.0,
          decoration: BoxDecoration(
            color: const Color(0xFFFF6F93),
            borderRadius: BorderRadius.circular(999.0),
          ),
          alignment: Alignment.center,
          child: const Text(
            'Editar datas',
            style: TextStyle(
              color: Colors.white,
              fontSize: 14.0,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ],
    );
  }
}

class _FeedPhoneBody extends StatelessWidget {
  const _FeedPhoneBody();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _PhoneTopLine(),
        const SizedBox(height: 14.0),
        Container(
          height: 42.0,
          padding: const EdgeInsets.symmetric(horizontal: 14.0),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F2FA),
            borderRadius: BorderRadius.circular(999.0),
          ),
          child: const Row(
            children: [
              Icon(Icons.search_rounded, color: Color(0xFF8A829A)),
              SizedBox(width: 8.0),
              Text(
                'Buscar tópicos',
                style: TextStyle(
                  color: Color(0xFF8A829A),
                  fontSize: 13.0,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12.0),
        Row(
          children: const [
            _TagChip(label: 'Popular', active: true),
            SizedBox(width: 8.0),
            _TagChip(label: 'Salvos'),
            SizedBox(width: 8.0),
            _TagChip(label: 'Seguindo'),
          ],
        ),
        const SizedBox(height: 14.0),
        const _FeedPreviewCard(
          title: 'O que esperar do DIU nos primeiros meses',
          badge: 'Mais lido',
        ),
        const SizedBox(height: 12.0),
        const _FeedPreviewCard(
            title: 'Como funciona o DIU de cobre?',
          badge: 'Guia',
        ),
        const SizedBox(height: 12.0),
        const _FeedPreviewCard(
          title: 'Tem efeitos colaterais?',
          badge: 'Pergunta',
        ),
        const Spacer(),
        const _PhoneBottomTabs(activeIndex: 2),
      ],
    );
  }
}

class _PhoneTopLine extends StatelessWidget {
  const _PhoneTopLine();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        CircleAvatar(
          radius: 16.0,
          backgroundColor: Color(0xFFFFD8E2),
          child:
              Icon(Icons.person_rounded, color: Color(0xFFB35277), size: 16.0),
        ),
        Spacer(),
        CircleAvatar(
          radius: 16.0,
          backgroundColor: Color(0xFFF3F1F9),
          child: Icon(
            Icons.notifications_none_rounded,
            color: Color(0xFF383040),
            size: 18.0,
          ),
        ),
      ],
    );
  }
}

class _PhoneBottomTabs extends StatelessWidget {
  const _PhoneBottomTabs({required this.activeIndex});

  final int activeIndex;

  @override
  Widget build(BuildContext context) {
    const items = [
      Icons.home_rounded,
      Icons.insights_rounded,
      Icons.chat_bubble_rounded,
      Icons.person_outline_rounded,
    ];

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: const Color(0xFF19151F),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(items.length, (index) {
          final active = index == activeIndex;
          return Container(
            width: 42.0,
            height: 42.0,
            decoration: BoxDecoration(
              color: active ? const Color(0xFFFF6F93) : Colors.transparent,
              shape: BoxShape.circle,
            ),
            child: Icon(
              items[index],
              color: active ? Colors.white : const Color(0xFFE5DDF2),
              size: 20.0,
            ),
          );
        }),
      ),
    );
  }
}

class _FeedPreviewCard extends StatelessWidget {
  const _FeedPreviewCard({
    required this.title,
    required this.badge,
  });

  final String title;
  final String badge;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5FB),
        borderRadius: BorderRadius.circular(20.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 10.0, vertical: 6.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEAF0),
                  borderRadius: BorderRadius.circular(999.0),
                ),
                child: Text(
                  badge,
                  style: const TextStyle(
                    color: Color(0xFFFF6F93),
                    fontSize: 11.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              const Spacer(),
              const Text(
                'Hoje',
                style: TextStyle(
                  color: Color(0xFF8E869E),
                  fontSize: 11.0,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10.0),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF2A2134),
              fontSize: 15.0,
              fontWeight: FontWeight.w700,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniInsightCard extends StatelessWidget {
  const _MiniInsightCard({
    required this.title,
    required this.subtitle,
    required this.accent,
  });

  final String title;
  final String subtitle;
  final Color accent;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 104.0,
      padding: const EdgeInsets.all(14.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: [
          BoxShadow(
            color: accent.withValues(alpha: 0.14),
            blurRadius: 18.0,
            offset: const Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 14.0,
            height: 14.0,
            decoration: BoxDecoration(
              color: accent,
              shape: BoxShape.circle,
            ),
          ),
          const Spacer(),
          Text(
            title,
            style: const TextStyle(
              color: Color(0xFF2A2134),
              fontSize: 13.0,
              fontWeight: FontWeight.w700,
              height: 1.35,
            ),
          ),
          const SizedBox(height: 4.0),
          Text(
            subtitle,
            style: const TextStyle(
              color: Color(0xFF8A829A),
              fontSize: 11.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _CalendarCell extends StatelessWidget {
  const _CalendarCell({
    required this.label,
    this.active = false,
    this.highlighted = false,
  });

  final String label;
  final bool active;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final background = highlighted
        ? const Color(0xFFFF6F93)
        : active
            ? const Color(0xFFFFEAF0)
            : Colors.white;
    final foreground = highlighted
        ? Colors.white
        : active
            ? const Color(0xFFFF6F93)
            : const Color(0xFF40364A);

    return Container(
      width: 28.0,
      height: 28.0,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10.0),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: foreground,
          fontSize: 11.0,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _DayLabel extends StatelessWidget {
  const _DayLabel(this.label);

  final String label;

  @override
  Widget build(BuildContext context) {
    return Text(
      label,
      style: const TextStyle(
        color: Color(0xFF8B8397),
        fontSize: 11.0,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}

class _LandingMetricsRow extends StatelessWidget {
  const _LandingMetricsRow();

  @override
  Widget build(BuildContext context) {
    const cards = [
      _LandingMetric(value: 'Premium', label: 'nova direcao visual'),
      _LandingMetric(value: 'Ciclo', label: 'mais claro e editavel'),
      _LandingMetric(value: 'Conteudo', label: 'mais facil de navegar'),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 430.0) {
          return Column(
            children: List.generate(cards.length, (index) {
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == cards.length - 1 ? 0 : 10.0,
                ),
                child: cards[index],
              );
            }),
          );
        }

        return Row(
          children: List.generate(cards.length, (index) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  right: index == cards.length - 1 ? 0 : 10.0,
                ),
                child: cards[index],
              ),
            );
          }),
        );
      },
    );
  }
}

class _LandingMetric extends StatelessWidget {
  const _LandingMetric({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            value,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF2A2134),
                  letterSpacing: -0.2,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4.0),
          Text(
            label,
            style: FlutterFlowTheme.of(context).labelMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF716A85),
                  letterSpacing: 0.0,
                ),
          ),
        ],
      ),
    );
  }
}

class _LandingPill extends StatelessWidget {
  const _LandingPill({
    required this.icon,
    required this.label,
  });

  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18.0, color: const Color(0xFFFF6F93)),
          const SizedBox(width: 8.0),
          Text(
            label,
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF473B52),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _FeatureLine extends StatelessWidget {
  const _FeatureLine({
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
          width: 44.0,
          height: 44.0,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16.0),
          ),
          child: const Icon(
            Icons.auto_awesome_rounded,
            color: Color(0xFFFF6F93),
          ),
        ),
        const SizedBox(width: 12.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF2A2134),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 4.0),
              Text(
                description,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF716A85),
                      letterSpacing: 0.0,
                      lineHeight: 1.45,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _PrimaryButton extends StatelessWidget {
  const _PrimaryButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xFFFF6F93),
          foregroundColor: Colors.white,
          elevation: 0.0,
          padding: const EdgeInsets.symmetric(vertical: 18.0),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.0),
          ),
        ),
        child: Text(
          label,
          style: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Readex Pro',
                color: Colors.white,
                letterSpacing: 0.0,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

class _SecondaryButton extends StatelessWidget {
  const _SecondaryButton({
    required this.label,
    required this.onTap,
  });

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: onTap,
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF3C3444),
          side: const BorderSide(color: Color(0xFFE7DEEF)),
          padding: const EdgeInsets.symmetric(vertical: 18.0),
          backgroundColor: Colors.white.withValues(alpha: 0.64),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22.0),
          ),
        ),
        child: Text(
          label,
          style: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Readex Pro',
                color: const Color(0xFF3C3444),
                letterSpacing: 0.0,
                fontWeight: FontWeight.w700,
              ),
        ),
      ),
    );
  }
}

class _TagChip extends StatelessWidget {
  const _TagChip({
    required this.label,
    this.active = false,
  });

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 9.0),
      decoration: BoxDecoration(
        color: active ? const Color(0xFFFF6F93) : const Color(0xFFF5F2FA),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : const Color(0xFF6C6580),
          fontSize: 12.0,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _ToggleChip extends StatelessWidget {
  const _ToggleChip({
    required this.label,
    this.active = false,
  });

  final String label;
  final bool active;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42.0,
      decoration: BoxDecoration(
        color: active ? const Color(0xFFFF6F93) : Colors.white,
        borderRadius: BorderRadius.circular(999.0),
      ),
      alignment: Alignment.center,
      child: Text(
        label,
        style: TextStyle(
          color: active ? Colors.white : const Color(0xFF70697E),
          fontSize: 12.0,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Aura extends StatelessWidget {
  const _Aura({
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
        boxShadow: [
          BoxShadow(
            color: color,
            blurRadius: 120.0,
            spreadRadius: 30.0,
          ),
        ],
      ),
    );
  }
}
