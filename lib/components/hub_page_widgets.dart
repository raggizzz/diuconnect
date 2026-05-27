import '/components/premium_dock.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';

export '/components/premium_dock.dart';

class DiuHubPageScaffold extends StatelessWidget {
  const DiuHubPageScaffold({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.currentTab = DiuPremiumDockTab.menu,
    this.heroIcon = Icons.favorite_rounded,
    this.heroChips = const [
      'Consulta organizada',
      'Registro premium',
      'Histórico em um só lugar',
    ],
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final DiuPremiumDockTab currentTab;
  final IconData heroIcon;
  final List<String> heroChips;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 720.0;

    return Scaffold(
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
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                compact ? 14.0 : 18.0,
                14.0,
                compact ? 14.0 : 18.0,
                130.0,
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1120.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _HubTopBar(title: title),
                      const SizedBox(height: 18.0),
                      _HubHeroCard(
                        title: title,
                        subtitle: subtitle,
                        heroIcon: heroIcon,
                        heroChips: heroChips,
                      ),
                      const SizedBox(height: 20.0),
                      ...children,
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DiuPremiumDock(currentTab: currentTab),
          ),
        ],
      ),
    );
  }
}

class DiuHubSectionCard extends StatelessWidget {
  const DiuHubSectionCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.actionLabel,
    required this.onActionTap,
    required this.child,
  });

  final String title;
  final String subtitle;
  final String actionLabel;
  final VoidCallback onActionTap;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 760.0;

          return Container(
            width: double.infinity,
            padding: EdgeInsets.all(compact ? 18.0 : 20.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.9),
              borderRadius: BorderRadius.circular(28.0),
              border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x100E0A1F),
                  blurRadius: 24.0,
                  offset: Offset(0.0, 14.0),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: compact ? 64.0 : 84.0,
                  height: 4.0,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [
                        Color(0xFFFFA7BF),
                        Color(0xFFFF6F93),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(999.0),
                  ),
                ),
                const SizedBox(height: 18.0),
                if (compact) ...[
                  _SectionHeading(
                    title: title,
                    subtitle: subtitle,
                  ),
                  const SizedBox(height: 14.0),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onActionTap,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFC8347D),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18.0,
                          vertical: 13.0,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18.0),
                        ),
                      ),
                      icon: const Icon(Icons.add_rounded, size: 18.0),
                      label: Text(actionLabel),
                    ),
                  ),
                ] else ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _SectionHeading(
                          title: title,
                          subtitle: subtitle,
                        ),
                      ),
                      const SizedBox(width: 16.0),
                      FilledButton.icon(
                        onPressed: onActionTap,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFC8347D),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18.0,
                            vertical: 13.0,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                        ),
                        icon: const Icon(Icons.add_rounded, size: 18.0),
                        label: Text(actionLabel),
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 18.0),
                child,
              ],
            ),
          );
        },
      ),
    );
  }
}

class DiuHubRecordTile extends StatelessWidget {
  const DiuHubRecordTile({
    super.key,
    required this.title,
    required this.lines,
    this.note,
    required this.onDeleteTap,
  });

  final String title;
  final List<DiuHubLine> lines;
  final String? note;
  final Future<void> Function() onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 620.0;
        final labelWidth = compact ? 94.0 : 118.0;
        final trimmedNote = note?.trim();
        final hasNote = trimmedNote != null && trimmedNote.isNotEmpty;

        return Container(
          width: double.infinity,
          margin: const EdgeInsets.only(bottom: 12.0),
          padding: EdgeInsets.all(compact ? 16.0 : 18.0),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFFFFFF),
                Color(0xFFFFFBFE),
              ],
            ),
            borderRadius: BorderRadius.circular(28.0),
            border: Border.all(color: Colors.white.withValues(alpha: 0.96)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x0C0E0A1F),
                blurRadius: 18.0,
                offset: Offset(0.0, 10.0),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 9.0,
                            vertical: 6.0,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEEF4),
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Text(
                            'Registro salvo',
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: const Color(0xFFC8347D),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const SizedBox(height: 10.0),
                        Text(
                          title,
                          style:
                              FlutterFlowTheme.of(context).titleMedium.override(
                                    fontFamily: 'Readex Pro',
                                    color: const Color(0xFF452738),
                                    letterSpacing: -0.1,
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12.0),
                  InkWell(
                    borderRadius: BorderRadius.circular(16.0),
                    onTap: () async {
                      final messenger = ScaffoldMessenger.maybeOf(context);
                      try {
                        await onDeleteTap();
                        messenger
                          ?..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text('Registro excluído com sucesso.'),
                            ),
                          );
                      } catch (_) {
                        messenger
                          ?..hideCurrentSnackBar()
                          ..showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Não foi possível excluir esse registro agora.',
                              ),
                              backgroundColor: Color(0xFFB3261E),
                            ),
                          );
                      }
                    },
                    child: Container(
                      width: compact ? 38.0 : 40.0,
                      height: compact ? 38.0 : 40.0,
                      decoration: BoxDecoration(
                        color: const Color(0x14C8347D),
                        borderRadius: BorderRadius.circular(14.0),
                      ),
                      child: const Icon(
                        Icons.delete_outline_rounded,
                        color: Color(0xFFC8347D),
                        size: 22.0,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14.0),
              ...lines.map((line) => Padding(
                    padding: const EdgeInsets.only(bottom: 8.0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: labelWidth,
                          child: Text(
                            line.label,
                            style: FlutterFlowTheme.of(context)
                                .labelMedium
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: const Color(0xFF8A6A7A),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                ),
                          ),
                        ),
                        const SizedBox(width: 10.0),
                        Expanded(
                          child: Text(
                            line.value,
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: const Color(0xFF4A3140),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w600,
                                  lineHeight: 1.45,
                                ),
                          ),
                        ),
                      ],
                    ),
                  )),
              if (hasNote) ...[
                const SizedBox(height: 8.0),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14.0),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF9F4FB),
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Text(
                    trimmedNote,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF715768),
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                  ),
                ),
              ],
            ],
          ),
        );
      },
    );
  }
}

class DiuHubEmptyState extends StatelessWidget {
  const DiuHubEmptyState({
    super.key,
    required this.message,
  });

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(28.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 20.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.0,
            height: 48.0,
            decoration: BoxDecoration(
              color: const Color(0x14C8347D),
              borderRadius: BorderRadius.circular(16.0),
            ),
            child: const Icon(
              Icons.inbox_rounded,
              color: Color(0xFFC8347D),
              size: 24.0,
            ),
          ),
          const SizedBox(height: 14.0),
          Text(
            'Nada por aqui ainda',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF452738),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8.0),
          Text(
            message,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF715768),
                  letterSpacing: 0.0,
                  lineHeight: 1.45,
                ),
          ),
        ],
      ),
    );
  }
}

class DiuHubLoadingState extends StatelessWidget {
  const DiuHubLoadingState({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 24.0),
      child: Center(
        child: SizedBox(
          width: 28.0,
          height: 28.0,
          child: CircularProgressIndicator(
            strokeWidth: 3.0,
            color: Color(0xFFC8347D),
          ),
        ),
      ),
    );
  }
}

class DiuHubLine {
  const DiuHubLine({
    required this.label,
    required this.value,
  });

  final String label;
  final String value;
}

class _HubTopBar extends StatelessWidget {
  const _HubTopBar({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 720.0;

    return Row(
      children: [
        Container(
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.92),
            borderRadius: BorderRadius.circular(18.0),
            border: Border.all(color: const Color(0xFFE8DFF2)),
          ),
          child: IconButton(
            onPressed: () => context.safePop(),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18.0),
            color: const Color(0xFF4E455D),
          ),
        ),
        const SizedBox(width: 12.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF332B43),
                      letterSpacing: -0.1,
                      fontWeight: FontWeight.w800,
                    ),
              ),
              const SizedBox(height: 4.0),
              Text(
                compact
                    ? 'Painel mobile do DIU ConecTa'
                    : 'Painel de acompanhamento do DIU ConecTa',
                style: FlutterFlowTheme.of(context).bodySmall.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF857B95),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w600,
                    ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HubHeroCard extends StatelessWidget {
  const _HubHeroCard({
    required this.title,
    required this.subtitle,
    required this.heroIcon,
    required this.heroChips,
  });

  final String title;
  final String subtitle;
  final IconData heroIcon;
  final List<String> heroChips;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final compact = MediaQuery.sizeOf(context).width < 760.0;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18.0 : 24.0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFF8F3FF),
            Color(0xFFFCECF4),
          ],
        ),
        borderRadius: BorderRadius.circular(36.0),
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
          Wrap(
            spacing: 10.0,
            runSpacing: 10.0,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFEEF4),
                  borderRadius: BorderRadius.circular(999.0),
                ),
                child: Text(
                  'Hoje',
                  style: theme.labelLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFFC8347D),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: compact ? 54.0 : 58.0,
                height: compact ? 54.0 : 58.0,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFFF93B0), Color(0xFFFF6F93)],
                  ),
                  borderRadius: BorderRadius.circular(18.0),
                ),
                child: Icon(
                  heroIcon,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 14.0),
              Expanded(
                child: Wrap(
                  spacing: 10.0,
                  runSpacing: 10.0,
                  children:
                      heroChips.map((chip) => _HubChip(label: chip)).toList(),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16.0),
          Text(
            title,
            style: theme.headlineMedium.override(
              fontFamily: 'Outfit',
              color: const Color(0xFF241E31),
              letterSpacing: -0.5,
              fontSize: compact ? 28.0 : null,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            subtitle,
            style: theme.bodyLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6B637F),
              letterSpacing: 0.0,
              lineHeight: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}

class _HubChip extends StatelessWidget {
  const _HubChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999.0),
        border: Border.all(color: const Color(0xFFF1E4F0)),
      ),
      child: Text(
        label,
        style: FlutterFlowTheme.of(context).labelMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6A6191),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({
    required this.title,
    required this.subtitle,
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: FlutterFlowTheme.of(context).titleLarge.override(
                fontFamily: 'Readex Pro',
                color: const Color(0xFF452738),
                letterSpacing: 0.0,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 6.0),
        Text(
          subtitle,
          style: FlutterFlowTheme.of(context).bodyMedium.override(
                fontFamily: 'Readex Pro',
                color: const Color(0xFF7A6070),
                letterSpacing: 0.0,
                lineHeight: 1.45,
              ),
        ),
      ],
    );
  }
}
