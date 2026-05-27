import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class DiuHomeTopBar extends StatelessWidget {
  const DiuHomeTopBar({
    super.key,
    required this.onMenuTap,
  });

  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final monthName = _monthLabel(DateTime.now().month);

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 430.0;

        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: compact ? 14.0 : 18.0,
            vertical: compact ? 12.0 : 14.0,
          ),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.86),
            borderRadius: BorderRadius.circular(30.0),
            border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x120E0A1F),
                blurRadius: 24.0,
                offset: Offset(0.0, 14.0),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                radius: compact ? 21.0 : 24.0,
                backgroundColor: const Color(0xFFFFDCE6),
                child: Image.asset(
                  'assets/images/Beige_Minimal_Company_Logo_.png',
                  width: compact ? 18.0 : 22.0,
                  fit: BoxFit.contain,
                ),
              ),
              SizedBox(width: compact ? 10.0 : 12.0),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Painel DIU ConecTa',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: FlutterFlowTheme.of(context).titleMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF2D2637),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 4.0),
                    Text(
                      'Rotina, conteúdo e acompanhamento em uma experiência mais clara',
                      maxLines: compact ? 2 : 1,
                      overflow: TextOverflow.ellipsis,
                      style: FlutterFlowTheme.of(context).labelMedium.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF7A738E),
                            letterSpacing: 0.0,
                            fontSize: compact ? 11.0 : 12.0,
                          ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10.0),
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: compact ? 12.0 : 14.0,
                  vertical: compact ? 10.0 : 12.0,
                ),
                decoration: BoxDecoration(
                  color: const Color(0xFFF5F2FA),
                  borderRadius: BorderRadius.circular(999.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      monthName,
                      style: FlutterFlowTheme.of(context).labelLarge.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF5E5871),
                            letterSpacing: 0.0,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(width: 6.0),
                    const Icon(
                      Icons.keyboard_arrow_down_rounded,
                      color: Color(0xFF5E5871),
                      size: 18.0,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 8.0),
              Material(
                color: const Color(0xFF241D2E),
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: onMenuTap,
                  child: Padding(
                    padding: EdgeInsets.all(compact ? 12.0 : 14.0),
                    child: const Icon(
                      Icons.grid_view_rounded,
                      color: Colors.white,
                      size: 22.0,
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  static String _monthLabel(int month) {
    const months = [
      'Janeiro',
      'Fevereiro',
      'Março',
      'Abril',
      'Maio',
      'Junho',
      'Julho',
      'Agosto',
      'Setembro',
      'Outubro',
      'Novembro',
      'Dezembro',
    ];
    return months[month - 1];
  }
}

class DiuContentBannerCard extends StatelessWidget {
  const DiuContentBannerCard({
    super.key,
    required this.title,
    required this.imageUrl,
    required this.onTap,
  });

  final String title;
  final String imageUrl;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final category = _categoryForTitle(title);

    // The card lives inside a CarouselSlider with a fixed height (248–360px).
    // Use Expanded for the image so it fills whatever vertical space remains
    // after the compact info section at the bottom.
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x180E0A1F),
            blurRadius: 28.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28.0),
        child: GestureDetector(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // ── Image — fills all space above the info strip ───────────────
              Expanded(
                child: Container(
                  color: const Color(0xFFF8F4FF),
                  child: DiuSmartImage(
                    seed: title,
                    imageUrl: imageUrl,
                    fit: BoxFit.contain,
                    preferLocalOnWeb: kIsWeb,
                    preferLocalWhenAvailable: true,
                  ),
                ),
              ),

              // ── Accent stripe ──────────────────────────────────────────────
              Container(
                height: 3.0,
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Color(0xFFFF6F93), Color(0xFF9B6BE4)],
                  ),
                ),
              ),

              // ── Compact info strip ─────────────────────────────────────────
              Container(
                color: Colors.white,
                padding: const EdgeInsets.symmetric(
                    horizontal: 16.0, vertical: 12.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10.0, vertical: 5.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFEEF4),
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Text(
                            category,
                            style: FlutterFlowTheme.of(context)
                                .labelSmall
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: const Color(0xFFE0437A),
                                  letterSpacing: 0.0,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                        const Spacer(),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12.0, vertical: 6.0),
                          decoration: BoxDecoration(
                            color: const Color(0xFF241D2E),
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Abrir',
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      fontFamily: 'Readex Pro',
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              const SizedBox(width: 4.0),
                              const Icon(Icons.arrow_forward_rounded,
                                  color: Colors.white, size: 13.0),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8.0),
                    AutoSizeText(
                      _displayTopicTitle(title),
                      maxLines: 2,
                      minFontSize: 15.0,
                      overflow: TextOverflow.ellipsis,
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Outfit',
                                color: const Color(0xFF1A1427),
                                fontSize: 20.0,
                                letterSpacing: -0.5,
                                fontWeight: FontWeight.w800,
                                lineHeight: 1.2,
                              ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class DiuContentListTile extends StatelessWidget {
  const DiuContentListTile({
    super.key,
    required this.title,
    required this.bookmarked,
    required this.onTap,
    required this.onBookmarkTap,
  });

  final String title;
  final bool bookmarked;
  final VoidCallback onTap;
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final category = _categoryForTitle(title);
    final summary = _summaryForTitle(title);

    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24.0),
          boxShadow: const [
            BoxShadow(
              color: Color(0x120E0A1F),
              blurRadius: 20.0,
              offset: Offset(0.0, 8.0),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // ── Image area ─────────────────────────────────────────────────
              Container(
                width: double.infinity,
                height: 200.0,
                color: const Color(0xFFF8F4FF),
                child: DiuSmartImage(
                  seed: title,
                  fit: BoxFit.contain,
                  preferLocalWhenAvailable: true,
                ),
              ),

              // ── Content ────────────────────────────────────────────────────
              Padding(
                padding: const EdgeInsets.fromLTRB(18.0, 16.0, 18.0, 18.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Category + Bookmark row
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10.0,
                            vertical: 6.0,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFF3EFFC),
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.menu_book_rounded,
                                color: Color(0xFF7B5DD6),
                                size: 13.0,
                              ),
                              const SizedBox(width: 5.0),
                              Text(
                                category,
                                style: FlutterFlowTheme.of(context)
                                    .labelSmall
                                    .override(
                                      fontFamily: 'Readex Pro',
                                      color: const Color(0xFF6A4DC7),
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        GestureDetector(
                          onTap: onBookmarkTap,
                          child: AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: 40.0,
                            height: 40.0,
                            decoration: BoxDecoration(
                              color: bookmarked
                                  ? const Color(0xFFFF6F93)
                                  : const Color(0xFFF3EFFC),
                              borderRadius: BorderRadius.circular(14.0),
                            ),
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 200),
                              child: Icon(
                                bookmarked
                                    ? Icons.bookmark_rounded
                                    : Icons.bookmark_border_rounded,
                                key: ValueKey<bool>(bookmarked),
                                color: bookmarked
                                    ? Colors.white
                                    : const Color(0xFF6A4DC7),
                                size: 20.0,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12.0),

                    // Title
                    AutoSizeText(
                      _displayTopicTitle(title),
                      maxLines: 2,
                      minFontSize: 17.0,
                      overflow: TextOverflow.ellipsis,
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Outfit',
                                color: const Color(0xFF1A1427),
                                fontSize: 22.0,
                                letterSpacing: -0.5,
                                fontWeight: FontWeight.w800,
                                lineHeight: 1.2,
                              ),
                    ),
                    const SizedBox(height: 8.0),

                    // Summary (2 lines)
                    Text(
                      summary,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: FlutterFlowTheme.of(context).bodySmall.override(
                            fontFamily: 'Readex Pro',
                            color: const Color(0xFF7B7090),
                            letterSpacing: 0.0,
                            lineHeight: 1.5,
                          ),
                    ),
                    const SizedBox(height: 16.0),

                    // Bottom row
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 1.0,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  const Color(0xFFE8E2F0),
                                  const Color(0xFFE8E2F0).withValues(alpha: 0),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12.0),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16.0,
                            vertical: 8.0,
                          ),
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                              colors: [Color(0xFFFF6F93), Color(0xFFE0437A)],
                            ),
                            borderRadius: BorderRadius.circular(999.0),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                'Abrir agora',
                                style: FlutterFlowTheme.of(context)
                                    .labelMedium
                                    .override(
                                      fontFamily: 'Readex Pro',
                                      color: Colors.white,
                                      letterSpacing: 0.0,
                                      fontWeight: FontWeight.w700,
                                    ),
                              ),
                              const SizedBox(width: 4.0),
                              const Icon(
                                Icons.arrow_forward_rounded,
                                color: Colors.white,
                                size: 14.0,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

String _summaryForTitle(String title) {
  final normalized = _normalize(title);

  if (normalized.contains('o que e')) {
    return 'Método contraceptivo de longa duração, colocado dentro do útero. Forma de T, sem hormônios, com mais de 99% de eficácia e gratuito pelo SUS.';
  }
  if (normalized.contains('quais sao as vantagens') ||
      normalized.contains('vantagem')) {
    return 'Não possui hormônios, pode ser usado durante a amamentação, não altera a fertilidade e pode permanecer no útero por até 12 anos.';
  }
  if (normalized.contains('quem pode usar')) {
    return 'Pode ser usado pela maioria das mulheres, incluindo adolescentes e quem nunca engravidou. Saiba também quem deve evitar o método.';
  }
  if (normalized.contains('como funciona o diu de cobre') ||
      normalized.contains('como funciona o diu com cobre')) {
    return 'O cobre dificulta a movimentação dos espermatozoides, impedindo a fecundação, sem alterar os hormônios do corpo. Proteção imediata após a inserção.';
  }
  if (normalized.contains('quando pode ser colocado')) {
    return 'Pode ser colocado em qualquer dia do ciclo menstrual, logo após o parto, após aborto e como contracepção de emergência em até 5 dias.';
  }
  if (normalized.contains('procedimento')) {
    return 'Procedimento rápido, em consultório. A pessoa fica deitada como em um exame preventivo. Pode haver desconforto leve a moderado.';
  }
  if (normalized.contains('expulsao')) {
    return 'A expulsão acontece em menos de 10% dos casos. Saiba como reconhecer e o que fazer se suspeitar que o DIU saiu do lugar.';
  }
  if (normalized.contains('cuidados') || normalized.contains('colocacao')) {
    return 'Retorne ao serviço de saúde em 30 a 45 dias. Saiba quais sinais exigem atendimento com urgência.';
  }
  if (normalized.contains('relacao sexual')) {
    return 'O DIU não interfere na vida sexual. Em alguns casos, o fio pode ser sentido pelo parceiro e ajustado em consulta.';
  }
  if (normalized.contains('mito') && !normalized.contains('verdade')) {
    return 'Desfaz dúvidas e crenças erradas sobre o DIU de cobre, com foco no que não é verdade sobre eficácia, fertilidade, câncer e uso.';
  }
  if (normalized.contains('verdade') && !normalized.contains('mito')) {
    return 'Reúne as principais informações confirmadas sobre o DIU de cobre, incluindo eficácia, fertilidade, segurança e quem pode usar.';
  }
  if (normalized.contains('mitos') || normalized.contains('verdades')) {
    return 'Esclarecimento dos mitos mais comuns sobre o DIU de cobre, com informação baseada em evidências científicas.';
  }
  if (normalized.contains('sangramento') || normalized.contains('colica')) {
    return 'Os efeitos mais comuns são aumento do fluxo menstrual e cólicas, especialmente nos primeiros meses. Costumam melhorar com o tempo.';
  }
  if (normalized.contains('efeitos') || normalized.contains('colaterais')) {
    return 'Os efeitos mais comuns são aumento do fluxo menstrual e cólicas, especialmente nos primeiros meses. Costumam melhorar com o tempo.';
  }

  return 'Conteúdo científico sobre o DIU de cobre com linguagem acessível, desenvolvido com apoio de instituições de saúde e pesquisa do Distrito Federal.';
}

class _BannerFallback extends StatelessWidget {
  const _BannerFallback({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFF8F2FE),
            Color(0xFFFCE7F0),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(22.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Spacer(),
            Text(
              title,
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              style: FlutterFlowTheme.of(context).headlineMedium.override(
                    fontFamily: 'Outfit',
                    color: const Color(0xFF2F273B),
                    fontSize: 30.0,
                    letterSpacing: -0.4,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}

String _normalize(String text) => text
    .toLowerCase()
    .replaceAll('á', 'a')
    .replaceAll('à', 'a')
    .replaceAll('â', 'a')
    .replaceAll('ã', 'a')
    .replaceAll('é', 'e')
    .replaceAll('ê', 'e')
    .replaceAll('í', 'i')
    .replaceAll('ó', 'o')
    .replaceAll('ô', 'o')
    .replaceAll('õ', 'o')
    .replaceAll('ú', 'u')
    .replaceAll('ç', 'c')
    .replaceAll(RegExp(r'[?!.:,;()\-]+'), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .trim();

String _categoryForTitle(String title) {
  final n = _normalize(title);
  if (n.contains('o que')) return 'Essencial';
  if (n.contains('vantagem') || n.contains('benefic')) return 'Benefícios';
  if (n.contains('efeito') ||
      n.contains('colateral') ||
      n.contains('sangramento') ||
      n.contains('colica')) return 'Sintomas';
  if (n.contains('procedimento') ||
      n.contains('colocac') ||
      n.contains('cuidado')) return 'Consulta';
  if (n.contains('mito') || n.contains('verdade')) return 'Desmistificando';
  if (n.contains('expulsao') || n.contains('remocao') || n.contains('retirada'))
    return 'Atenção';
  if (n.contains('relacao') || n.contains('sexual')) return 'Vida com DIU';
  if (n.contains('quem pode') || n.contains('indicac')) return 'Indicação';
  return 'Guia';
}

String _displayTopicTitle(String title) {
  return title.replaceAll('DIU com cobre', 'DIU de cobre');
}

String _descriptionForTitle(String title) {
  final n = _normalize(title);
  if (n.contains('o que')) {
    return 'Comece pelo essencial: definição, formato, local de inserção e objetivo do método em uma explicação acolhedora para quem ainda está conhecendo o DIU.';
  }
  if (n.contains('vantagem') || n.contains('benefic')) {
    return 'Um card para comparar benefícios reais do método no dia a dia, com foco em praticidade, autonomia e continuidade do cuidado reprodutivo.';
  }
  if (n.contains('efeito') || n.contains('colateral')) {
    return 'Explica o que costuma acontecer nos primeiros meses, diferencia adaptação de alerta e ajuda a observar o próprio corpo com mais segurança.';
  }
  if (n.contains('procedimento') ||
      n.contains('colocac') ||
      n.contains('cuidado')) {
    return 'Organiza o antes, durante e depois da inserção em uma leitura prática, boa para revisar antes da consulta ou retomar depois do procedimento.';
  }
  if (n.contains('mito') && !n.contains('verdade')) {
    return 'Reúne crenças erradas muito comuns e explica, de forma objetiva, por que elas não correspondem ao que se sabe sobre o DIU de cobre.';
  }
  if (n.contains('verdade') && !n.contains('mito')) {
    return 'Organiza os fatos mais importantes sobre o método em um card rápido de consulta, ótimo para reforçar segurança e entendimento.';
  }
  if (n.contains('mito') || n.contains('verdade')) {
    return 'Reúne dúvidas muito comuns e separa o que é mito do que realmente é esperado, com linguagem simples e sem alarmismo.';
  }
  if (n.contains('expulsao')) {
    return 'Mostra os principais sinais de alerta, o papel do fio guia e os momentos em que vale antecipar avaliação para checar o posicionamento do DIU.';
  }
  if (n.contains('relacao') || n.contains('sexual')) {
    return 'Aborda conforto, tempo de espera, adaptação do casal e dúvidas sobre o fio do DIU em uma conversa direta sobre rotina sexual com o método.';
  }
  if (n.contains('quem pode') || n.contains('indicac')) {
    return 'Traz uma visão objetiva sobre indicação, elegibilidade e situações em que o profissional de saúde precisa personalizar a recomendação.';
  }
  if (n.contains('quando pode ser colocado') || n.contains('quando')) {
    return 'Explica as janelas possíveis para inserção e ajuda a entender como ciclo, parto e contexto clínico influenciam o melhor momento da colocação.';
  }
  return 'Conteúdo científico sobre o DIU de cobre com linguagem acessível, para ajudar você a entender melhor seu método contraceptivo e se sentir mais segura em cada etapa do acompanhamento.';
}

List<String> _highlightsForTitle(String title) {
  final normalized = _normalize(title);

  if (normalized.contains('o que e')) {
    return const ['Método sem hormônios', 'Longa duração'];
  }
  if (normalized.contains('vantagem')) {
    return const ['Alta eficácia', 'Uso contínuo'];
  }
  if (normalized.contains('quem pode usar')) {
    return const ['Indicações', 'Avaliação clínica'];
  }
  if (normalized.contains('como funciona')) {
    return const ['Ação do cobre', 'Sem alterar hormônios'];
  }
  if (normalized.contains('quando pode ser colocado')) {
    return const ['Melhor momento', 'Inserção planejada'];
  }
  if (normalized.contains('procedimento')) {
    return const ['Passo a passo', 'O que esperar'];
  }
  if (normalized.contains('expulsao')) {
    return const ['Sinais de alerta', 'Quando revisar'];
  }
  if (normalized.contains('relacao sexual')) {
    return const ['Vida íntima', 'Adaptação'];
  }
  if (normalized.contains('cuidados')) {
    return const ['Pós-colocação', 'Retorno seguro'];
  }
  if (normalized.contains('efeitos') || normalized.contains('colateral')) {
    return const ['Adaptação do corpo', 'Quando observar'];
  }
  if (normalized.contains('mito') && !normalized.contains('verdade')) {
    return const ['Mitos desmentidos', 'Dúvidas frequentes'];
  }
  if (normalized.contains('verdade') && !normalized.contains('mito')) {
    return const ['Fatos confirmados', 'Base científica'];
  }
  if (normalized.contains('mitos') || normalized.contains('verdades')) {
    return const ['Dúvidas frequentes', 'Informação confiável'];
  }

  return const ['Leitura guiada', 'Conteúdo confiável'];
}
