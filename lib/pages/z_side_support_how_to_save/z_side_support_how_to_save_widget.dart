import '/components/hub_page_widgets.dart';
import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_support_how_to_save_model.dart';
export 'z_side_support_how_to_save_model.dart';

class ZSideSupportHowToSaveWidget extends StatefulWidget {
  const ZSideSupportHowToSaveWidget({super.key});

  @override
  State<ZSideSupportHowToSaveWidget> createState() =>
      _ZSideSupportHowToSaveWidgetState();
}

class _ZSideSupportHowToSaveWidgetState
    extends State<ZSideSupportHowToSaveWidget> {
  late ZSideSupportHowToSaveModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSupportHowToSaveModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'Como salvar um post',
      subtitle:
          'Guardar um conteúdo leva poucos toques e facilita revisar informações importantes depois.',
      children: const [
        DiuInstructionCard(
          step: 1,
          title: 'Abra um conteudo e toque em salvar',
          description:
              'Use o ícone de marcador dentro do post para registrar aquele conteúdo nos seus itens salvos.',
          icon: Icons.bookmark_border_rounded,
        ),
        SizedBox(height: 16.0),
        DiuInstructionCard(
          step: 2,
          title: 'Confirme que o marcador mudou de estado',
          description:
              'Quando o item fica salvo, o ícone passa a indicar que aquela postagem foi guardada com sucesso.',
          icon: Icons.check_circle_outline_rounded,
        ),
        SizedBox(height: 16.0),
        DiuInstructionCard(
          step: 3,
          title: 'Acesse depois em Itens salvos',
          description:
              'No menu do app, abra a área de itens salvos para consultar novamente tudo o que você marcou.',
          icon: Icons.menu_book_rounded,
        ),
      ],
    );
  }
}
