import '/components/hub_page_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_projeto_model.dart';
export 'z_side_projeto_model.dart';

class ZSideProjetoWidget extends StatefulWidget {
  const ZSideProjetoWidget({super.key});

  @override
  State<ZSideProjetoWidget> createState() => _ZSideProjetoWidgetState();
}

class _ZSideProjetoWidgetState extends State<ZSideProjetoWidget> {
  late ZSideProjetoModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideProjetoModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'O projeto',
      subtitle:
          'Uma visão mais clara sobre as instituições, afiliações e a base acadêmica que sustentam o DIU ConecTa.',
      heroIcon: Icons.auto_awesome_rounded,
      heroChips: const [
        'Contexto do projeto',
        'Equipe e parceiros',
        'Visão do produto',
      ],
      children: const [
        _ProjectSection(
          title: 'Instituições de fomento',
          body:
              'O projeto foi desenvolvido com apoio de instituições ligadas a ensino, pesquisa e enfermagem, fortalecendo a proposta de um aplicativo com base acadêmica e utilidade prática para o cuidado em saúde.',
          logos: [
            'assets/images/espdf-Photoroom.png',
            'assets/images/Identidade_Visual_CAPES.png',
            'assets/images/Conselho-Federal-de-Enfermagem-COFEN-removebg-preview.png',
          ],
        ),
        _ProjectSection(
          title: 'Afiliações',
          body:
              'O DIU ConecTa se relaciona com escolas, universidades e organizações que apoiam a formação, a pesquisa e a inovação em saúde. Essa rede contribui para a qualidade do conteúdo e para o desenvolvimento do produto.',
          bullets: [
            'Escola Superior de Ciências da Saúde',
            'Universidade do Distrito Federal',
            'Coordenação de Aperfeiçoamento de Pessoal de Nível Superior',
            'Conselho Federal de Enfermagem',
            'Fundação de Ensino e Pesquisa em Ciências da Saúde',
            'Escola de Saúde Pública do Distrito Federal',
          ],
          logos: [
            'assets/images/logo_escs-removebg-preview_(1)2333.png',
            'assets/images/UnDF_logotipo-removebg-preview.png',
            'assets/images/Identidade_Visual_CAPES.png',
            'assets/images/Conselho-Federal-de-Enfermagem-COFEN-removebg-preview.png',
            'assets/images/logo-FEPECS-400x238.png',
          ],
        ),
        _ProjectSection(
          title: 'Propósito do app',
          body:
              'O aplicativo foi pensado para apoiar mulheres e pessoas que utilizam ou desejam compreender melhor o DIU, reunindo informação, histórico, sinais do ciclo, exames e suporte em uma experiência mais organizada.',
          bullets: [
            'Orientar de forma simples e acessível',
            'Apoiar o acompanhamento do ciclo e do DIU',
            'Facilitar o registro de sintomas, exames e lembretes',
            'Aproximar conteúdo confiável da rotina da usuária',
          ],
        ),
      ],
    );
  }
}

class _ProjectSection extends StatelessWidget {
  const _ProjectSection({
    required this.title,
    required this.body,
    this.bullets = const [],
    this.logos = const [],
  });

  final String title;
  final String body;
  final List<String> bullets;
  final List<String> logos;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 18.0),
      padding: const EdgeInsets.all(22.0),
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
            style: theme.titleLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF452738),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            body,
            style: theme.bodyLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF715768),
              letterSpacing: 0.0,
              lineHeight: 1.55,
            ),
          ),
          if (bullets.isNotEmpty) ...[
            const SizedBox(height: 16.0),
            ...bullets.map(
              (item) => Padding(
                padding: const EdgeInsets.only(bottom: 10.0),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 8.0,
                      height: 8.0,
                      margin: const EdgeInsets.only(top: 8.0),
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: Color(0xFFC8347D),
                      ),
                    ),
                    const SizedBox(width: 10.0),
                    Expanded(
                      child: Text(
                        item,
                        style: theme.bodyMedium.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF4A3140),
                          letterSpacing: 0.0,
                          lineHeight: 1.45,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          if (logos.isNotEmpty) ...[
            const SizedBox(height: 18.0),
            Wrap(
              spacing: 14.0,
              runSpacing: 14.0,
              children: logos
                  .map(
                    (asset) => Container(
                      width: 140.0,
                      height: 80.0,
                      padding: const EdgeInsets.all(10.0),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFFAFC),
                        borderRadius: BorderRadius.circular(20.0),
                        border: Border.all(color: const Color(0x1FC8347D)),
                      ),
                      child: Image.asset(
                        asset,
                        fit: BoxFit.contain,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ],
      ),
    );
  }
}
