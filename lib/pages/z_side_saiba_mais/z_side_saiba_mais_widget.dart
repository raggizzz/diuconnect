import '/components/hub_page_widgets.dart';
import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_saiba_mais_model.dart';
export 'z_side_saiba_mais_model.dart';

class ZSideSaibaMaisWidget extends StatefulWidget {
  const ZSideSaibaMaisWidget({super.key});

  @override
  State<ZSideSaibaMaisWidget> createState() => _ZSideSaibaMaisWidgetState();
}

class _ZSideSaibaMaisWidgetState extends State<ZSideSaibaMaisWidget> {
  late ZSideSaibaMaisModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSaibaMaisModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const videos = [
      _ExternalResource(
        title: 'DIU de cobre',
        description: 'Explicação em vídeo sobre o método e seu uso.',
        url: 'https://youtu.be/XawwBtBrmGo?si=UsPxxd-ZzYlBtBXo',
      ),
      _ExternalResource(
        title: 'Animação DIU',
        description: 'Material visual introdutório no YouTube.',
        url: 'https://youtu.be/XawwBtBrmGo?si=SgY8fXVz_9JTJOqK',
      ),
      _ExternalResource(
        title: 'Como colocar o DIU',
        description: 'Animação explicando o procedimento de inserção do DIU.',
        url: 'https://www.youtube.com/watch?v=51NkPg2yF9I',
      ),
      _ExternalResource(
        title: 'Vídeo para usuárias',
        description: 'Conteúdo complementar com linguagem mais direta.',
        url: 'https://www.youtube.com/watch?v=lofABXStpZU',
      ),
    ];

    const artigos = [
      _ExternalResource(
        title: 'Pergunte sobre o DIU',
        description: 'Cartilha do UNFPA voltada para usuárias.',
        url:
            'https://brazil.unfpa.org/sites/default/files/pub-pdf/pergunte_sobre_o_diu_-_usuarias_0712-digital_1.pdf',
      ),
      _ExternalResource(
        title: 'DIU na adolescência',
        description: 'Texto educativo da UFMG.',
        url: 'https://www.medicina.ufmg.br/diu-na-adolescencia/',
      ),
      _ExternalResource(
        title: 'Recomendação do Ministério da Saúde',
        description: 'Notícia institucional sobre inserção por enfermeiros.',
        url:
            'https://www.gov.br/saude/pt-br/assuntos/noticias/2023/junho/ministerio-da-saude-recomenda-colocacao-do-diu-por-enfermeiros-no-sus',
      ),
      _ExternalResource(
        title: 'Experiência da rede pública do DF',
        description: 'Matéria sobre ampliação do acesso ao procedimento.',
        url:
            'https://www.saude.df.gov.br/web/guest/w/inser%C3%A7%C3%A3o-de-diu-aumenta-38-7-ap%C3%B3s-procedimento-ser-realizado-por-enfermeiros-da-rede-p%C3%BAblica',
      ),
      _ExternalResource(
        title: 'Folder educativo',
        description: 'Material curto em formato de folder.',
        url:
            'https://lume.ufrgs.br/bitstream/handle/10183/253232/Mat%20educativo%20Folder.pdf?sequence=2&isAllowed=y',
      ),
      _ExternalResource(
        title: 'Informativo DIU',
        description: 'Material da Prefeitura de São Paulo.',
        url:
            'https://www.prefeitura.sp.gov.br/cidade/secretarias/upload/saude/INFORMATIVO_DIU.pdf',
      ),
    ];

    const tecnicos = [
      _ExternalResource(
        title: 'Manual técnico para profissionais',
        description: 'Documento técnico com orientações detalhadas.',
        url:
            'https://portaldeboaspraticas.iff.fiocruz.br/wp-content/uploads/2018/12/manual_diu_08_2018.pdf',
      ),
      _ExternalResource(
        title: 'Desmistificando o DIU',
        description: 'Material do UNFPA para profissionais.',
        url:
            'https://brazil.unfpa.org/sites/default/files/pub-pdf/desmistificando_o_diu_-_profissionais_0712-digital_1.pdf',
      ),
      _ExternalResource(
        title: 'Capítulo técnico sobre DIU de cobre',
        description: 'Referência em PDF para consulta aprofundada.',
        url:
            'https://www.saudedireta.com.br/docsupload/1340374470Portuguese-Chapter9.pdf',
      ),
    ];

    return DiuHubPageScaffold(
      title: 'Veja mais',
      subtitle:
          'Materiais extras, vídeos e documentos para aprofundar o entendimento sobre o DIU e o cuidado sexual e reprodutivo.',
      heroIcon: Icons.play_circle_rounded,
      heroChips: const [
        'Vídeos guiados',
        'Materiais extras',
        'Leitura complementar',
      ],
      children: [
        DiuExternalVideoCard(
          title: 'Animação DIU',
          subtitle:
              'O vídeo abre diretamente no YouTube para evitar falhas de carregamento no navegador.',
          thumbnailUrl: 'https://img.youtube.com/vi/XawwBtBrmGo/hqdefault.jpg',
          onTap: () async {
            await launchURL(
              'https://youtu.be/XawwBtBrmGo?si=SgY8fXVz_9JTJOqK',
            );
          },
        ),
        const SizedBox(height: 18.0),
        _ResourceSection(
          title: 'Vídeos',
          subtitle: 'Conteúdos rápidos para introdução e orientação visual.',
          items: videos,
        ),
        _ResourceSection(
          title: 'Cartilhas e textos para usuárias',
          subtitle: 'Materiais educativos e notícias sobre acesso ao DIU.',
          items: artigos,
        ),
        _ResourceSection(
          title: 'Materiais técnicos',
          subtitle:
              'Referências para aprofundamento profissional e consulta institucional.',
          items: tecnicos,
        ),
      ],
    );
  }
}

class _ResourceSection extends StatelessWidget {
  const _ResourceSection({
    required this.title,
    required this.subtitle,
    required this.items,
  });

  final String title;
  final String subtitle;
  final List<_ExternalResource> items;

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
            ...List.generate(items.length, (index) {
              final item = items[index];
              return Padding(
                padding: EdgeInsets.only(
                  bottom: index == items.length - 1 ? 0 : 12.0,
                ),
                child: _ResourceCard(item: item),
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _ResourceCard extends StatelessWidget {
  const _ResourceCard({required this.item});

  final _ExternalResource item;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(22.0),
        onTap: () async {
          await launchURL(item.url);
        },
        child: Ink(
          padding: const EdgeInsets.all(18.0),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFAFC),
            borderRadius: BorderRadius.circular(22.0),
            border: Border.all(color: const Color(0x1FC8347D)),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 44.0,
                height: 44.0,
                decoration: BoxDecoration(
                  color: const Color(0x14C8347D),
                  borderRadius: BorderRadius.circular(14.0),
                ),
                child: const Icon(
                  Icons.open_in_new_rounded,
                  color: Color(0xFFC8347D),
                  size: 22.0,
                ),
              ),
              const SizedBox(width: 14.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.title,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF452738),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      item.description,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF7A6070),
                            letterSpacing: 0.0,
                            lineHeight: 1.45,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10.0),
              const Icon(
                Icons.open_in_new_rounded,
                color: Color(0xFF8A6A7A),
                size: 18.0,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExternalResource {
  const _ExternalResource({
    required this.title,
    required this.description,
    required this.url,
  });

  final String title;
  final String description;
  final String url;
}
