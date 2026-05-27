import '/components/hub_page_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'z_side_support_model.dart';
export 'z_side_support_model.dart';

class ZSideSupportWidget extends StatefulWidget {
  const ZSideSupportWidget({super.key});

  @override
  State<ZSideSupportWidget> createState() => _ZSideSupportWidgetState();
}

class _ZSideSupportWidgetState extends State<ZSideSupportWidget> {
  late ZSideSupportModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSupportModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'Suporte',
      subtitle:
          'Encontre ajuda rápida, perguntas frequentes e caminhos simples para falar com o time do projeto.',
      heroIcon: Icons.support_agent_rounded,
      heroChips: const [
        'FAQ essencial',
        'Contato rápido',
        'Ajuda sem fricção',
      ],
      children: [
        _SupportSection(
          title: 'Contato rápido',
          subtitle:
              'Use email para suporte geral ou para reportar um problema do app.',
          child: LayoutBuilder(
            builder: (context, constraints) {
              final compact = constraints.maxWidth < 760.0;
              final cards = [
                _SupportActionCard(
                  icon: Icons.email_outlined,
                  title: 'Contate-nos',
                  subtitle: 'Envie uma mensagem geral para a equipe.',
                  buttonLabel: 'Enviar email',
                  onTap: () => _launchMail(
                    subject: 'DIU ConecTa',
                  ),
                ),
                _SupportActionCard(
                  icon: Icons.bug_report_rounded,
                  title: 'Reportar bug',
                  subtitle: 'Conte o que aconteceu para investigarmos.',
                  buttonLabel: 'Reportar erro',
                  onTap: () => _launchMail(
                    subject: 'Registro de bug - DIU ConecTa',
                  ),
                ),
              ];

              if (compact) {
                return Column(
                  children: [
                    cards[0],
                    const SizedBox(height: 12.0),
                    cards[1],
                  ],
                );
              }

              return Row(
                children: [
                  Expanded(child: cards[0]),
                  const SizedBox(width: 12.0),
                  Expanded(child: cards[1]),
                ],
              );
            },
          ),
        ),
        _SupportSection(
          title: 'Perguntas frequentes',
          subtitle: 'As respostas mais importantes ficam organizadas aqui.',
          child: Column(
            children: [
              _FaqCard(
                title: 'Como salvar um post?',
                subtitle:
                    'Aprenda a guardar um conteudo para consultar depois.',
                onTap: () => context.pushNamed('z-side_support_howToSave'),
              ),
              const SizedBox(height: 12.0),
              _FaqCard(
                title: 'Por que criar uma conta?',
                subtitle: 'Veja o que a conta libera no acompanhamento.',
                onTap: () => context.pushNamed('z-side_support_whyAccount'),
              ),
              const SizedBox(height: 12.0),
              _FaqCard(
                title: 'Meus dados são compartilhados?',
                subtitle: 'Entenda como os dados são tratados dentro do app.',
                onTap: () => context.pushNamed('z-side_support_sharedData'),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Future<void> _launchMail({required String subject}) async {
    final uri = Uri(
      scheme: 'mailto',
      path: 'karoline.costa@undf.edu.br',
      queryParameters: {'subject': subject},
    );
    await launchUrl(uri);
  }
}

class _SupportSection extends StatelessWidget {
  const _SupportSection({
    required this.title,
    required this.subtitle,
    required this.child,
  });

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 18.0),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(20.0),
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.84),
          borderRadius: BorderRadius.circular(28.0),
          border: Border.all(color: Colors.white.withValues(alpha: 0.72)),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14B41E65),
              blurRadius: 24.0,
              offset: Offset(0.0, 12.0),
            ),
          ],
        ),
        child: Column(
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
            const SizedBox(height: 18.0),
            child,
          ],
        ),
      ),
    );
  }
}

class _SupportActionCard extends StatelessWidget {
  const _SupportActionCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.buttonLabel,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAFC),
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0x1FC8347D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48.0,
            height: 48.0,
            decoration: BoxDecoration(
              color: const Color(0x14C8347D),
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Icon(icon, color: const Color(0xFFC8347D), size: 24.0),
          ),
          const SizedBox(height: 14.0),
          Text(
            title,
            style: FlutterFlowTheme.of(context).titleMedium.override(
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
          const SizedBox(height: 14.0),
          FilledButton(
            onPressed: onTap,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFC8347D),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16.0),
              ),
            ),
            child: Text(buttonLabel),
          ),
        ],
      ),
    );
  }
}

class _FaqCard extends StatelessWidget {
  const _FaqCard({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22.0),
        onTap: onTap,
        child: Ink(
          width: double.infinity,
          padding: const EdgeInsets.all(18.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFAFC),
            borderRadius: BorderRadius.circular(22.0),
            border: Border.all(color: const Color(0x1FC8347D)),
          ),
          child: Row(
            children: [
              const Icon(
                Icons.help_outline_rounded,
                color: Color(0xFFC8347D),
                size: 24.0,
              ),
              const SizedBox(width: 14.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF452738),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      subtitle,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF7A6070),
                            letterSpacing: 0.0,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10.0),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                color: Color(0xFF8A6A7A),
                size: 16.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
