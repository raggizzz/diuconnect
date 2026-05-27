import '/components/hub_page_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_support_shared_data_model.dart';
export 'z_side_support_shared_data_model.dart';

class ZSideSupportSharedDataWidget extends StatefulWidget {
  const ZSideSupportSharedDataWidget({super.key});

  @override
  State<ZSideSupportSharedDataWidget> createState() =>
      _ZSideSupportSharedDataWidgetState();
}

class _ZSideSupportSharedDataWidgetState
    extends State<ZSideSupportSharedDataWidget> {
  late ZSideSupportSharedDataModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSupportSharedDataModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'Meus dados são compartilhados?',
      subtitle:
          'Privacidade e cuidado com as informações da usuária são tratados de forma clara e sem ambiguidade.',
      children: [
        _ArticleCard(
          paragraphs: const [
            'A sua privacidade é uma prioridade dentro do aplicativo. Os dados registrados existem para apoiar o seu acompanhamento e melhorar a experiência de uso.',
            'O app foi pensado para organizar informações como sintomas, exames, consultas e dados do DIU de forma individual, evitando exposição desnecessária.',
            'Quando houver necessidade de revisar políticas ou esclarecer como as informações são utilizadas, o caminho ideal é consultar a equipe responsável pelo projeto.',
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
            padding: EdgeInsets.only(bottom: index == paragraphs.length - 1 ? 0 : 16.0),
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
