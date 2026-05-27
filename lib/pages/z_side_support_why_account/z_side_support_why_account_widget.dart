import '/components/hub_page_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_support_why_account_model.dart';
export 'z_side_support_why_account_model.dart';

class ZSideSupportWhyAccountWidget extends StatefulWidget {
  const ZSideSupportWhyAccountWidget({super.key});

  @override
  State<ZSideSupportWhyAccountWidget> createState() =>
      _ZSideSupportWhyAccountWidgetState();
}

class _ZSideSupportWhyAccountWidgetState
    extends State<ZSideSupportWhyAccountWidget> {
  late ZSideSupportWhyAccountModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSupportWhyAccountModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'Por que criar uma conta',
      subtitle:
          'A conta libera recursos que deixam o acompanhamento do DIU e do ciclo muito mais pessoal e útil.',
      children: [
        _ArticleCard(
          paragraphs: const [
            'Criar uma conta permite salvar informações importantes do seu acompanhamento, como dados do DIU, registros de sintomas, exames e consultas.',
            'Com isso, o app consegue organizar melhor sua rotina e mostrar um histórico que faz sentido para você, sem depender de anotar tudo novamente a cada acesso.',
            'A conta também ajuda a preservar seus dados entre acessos e deixa os recursos do aplicativo conectados ao seu próprio acompanhamento.',
          ],
        ),
      ],
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({required this.paragraphs});

  final List<String> paragraphs;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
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
        children: List.generate(paragraphs.length, (index) {
          final paragraph = paragraphs[index];
          return Padding(
            padding:
                EdgeInsets.only(bottom: index == paragraphs.length - 1 ? 0 : 16.0),
            child: Text(
              paragraph,
              textAlign: TextAlign.justify,
              style: FlutterFlowTheme.of(context).bodyLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF5E4D57),
                    letterSpacing: 0.0,
                    lineHeight: 1.7,
                  ),
            ),
          );
        }),
      ),
    );
  }
}
