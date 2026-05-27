import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/media_widgets.dart';
import '/components/premium_dock.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/foundation.dart'
    show TargetPlatform, defaultTargetPlatform, kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'd_aba_info_model.dart';
export 'd_aba_info_model.dart';

class DAbaInfoWidget extends StatefulWidget {
  const DAbaInfoWidget({
    super.key,
    required this.dataReceive,
  });

  final DocumentReference? dataReceive;

  @override
  State<DAbaInfoWidget> createState() => _DAbaInfoWidgetState();
}

class _DAbaInfoWidgetState extends State<DAbaInfoWidget> {
  late DAbaInfoModel _model;
  final scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => DAbaInfoModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final reference = widget.dataReceive;
    if (reference == null) {
      return const _InfoFallback(
        title: 'Conteúdo indisponível',
        description: 'Não foi possível abrir esse post agora.',
      );
    }

    return StreamBuilder<PostContentRecord>(
      stream: PostContentRecord.getDocument(reference),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            backgroundColor: Color(0xFFF7F3FB),
            body: Center(
              child: SizedBox(
                width: 34,
                height: 34,
                child: SpinKitDoubleBounce(
                  color: Color(0xFFC8347D),
                  size: 34,
                ),
              ),
            ),
          );
        }

        final post = snapshot.data!;
        final compact = MediaQuery.sizeOf(context).width < 760;
        final bookmarked = currentUserReference != null &&
            post.isItBookmarked.contains(currentUserReference);
        final readingMinutes = _estimateMinutes(post);
        final enableSelection = kIsWeb ||
            defaultTargetPlatform == TargetPlatform.macOS ||
            defaultTargetPlatform == TargetPlatform.windows ||
            defaultTargetPlatform == TargetPlatform.linux;

        final page = Scaffold(
          key: scaffoldKey,
          backgroundColor: const Color(0xFFF7F3FB),
          endDrawer: const _InfoDrawer(),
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
                    compact ? 16 : 24,
                    16,
                    compact ? 16 : 24,
                    132,
                  ),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1120),
                      child: compact
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _TopBar(
                                  compact: compact,
                                  title: _displayTitle(post.title),
                                  bookmarked: bookmarked,
                                  onBackTap: () => context.safePop(),
                                  onBookmarkTap: () => _toggleBookmark(post),
                                  onMenuTap: () =>
                                      scaffoldKey.currentState?.openEndDrawer(),
                                ),
                                const SizedBox(height: 18),
                                _HeroCard(
                                  compact: compact,
                                  post: post,
                                  readingMinutes: readingMinutes,
                                ),
                                const SizedBox(height: 18),
                                _ArticleCard(
                                  post: post,
                                  compact: compact,
                                ),
                              ],
                            )
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                _TopBar(
                                  compact: compact,
                                  title: _displayTitle(post.title),
                                  bookmarked: bookmarked,
                                  onBackTap: () => context.safePop(),
                                  onBookmarkTap: () => _toggleBookmark(post),
                                  onMenuTap: () =>
                                      scaffoldKey.currentState?.openEndDrawer(),
                                ),
                                const SizedBox(height: 18),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 7,
                                      child: Column(
                                        children: [
                                          _HeroCard(
                                            compact: compact,
                                            post: post,
                                            readingMinutes: readingMinutes,
                                          ),
                                          const SizedBox(height: 18),
                                          _ArticleCard(
                                            post: post,
                                            compact: compact,
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 18),
                                    Expanded(
                                      flex: 4,
                                      child: _SideCard(
                                        compact: compact,
                                        post: post,
                                        readingMinutes: readingMinutes,
                                        bookmarked: bookmarked,
                                        onBookmarkTap: () =>
                                            _toggleBookmark(post),
                                      ),
                                    ),
                                  ],
                                ),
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
                child: DiuPremiumDock(
                  currentTab: DiuPremiumDockTab.menu,
                  onMenuTap: () => scaffoldKey.currentState?.openEndDrawer(),
                ),
              ),
            ],
          ),
        );

        return GestureDetector(
          onTap: () {
            FocusScope.of(context).unfocus();
            FocusManager.instance.primaryFocus?.unfocus();
          },
          child: enableSelection ? SelectionArea(child: page) : page,
        );
      },
    );
  }

  Future<void> _toggleBookmark(PostContentRecord post) async {
    if (currentUserReference == null) {
      context.pushNamed('b_homepageCredencials');
      return;
    }

    final bookmarked = post.isItBookmarked.contains(currentUserReference);
    await post.reference.update({
      ...mapToFirestore({
        'isItBookmarked': bookmarked
            ? FieldValue.arrayRemove([currentUserReference])
            : FieldValue.arrayUnion([currentUserReference]),
      }),
    });
  }
}

int _estimateMinutes(PostContentRecord post) {
  final words = '${post.body1} ${post.body2}'
      .split(RegExp(r'\s+'))
      .where((item) => item.trim().isNotEmpty)
      .length;
  return words == 0 ? 1 : (words / 180).ceil().clamp(1, 20);
}

String _summary(PostContentRecord post) {
  final firebaseSource = post.body1.isNotEmpty ? post.body1 : post.body2;
  final firebaseSummary = firebaseSource
      .replaceAll(RegExp(r'\[IMG:[^\]]+\]'), ' ')
      .replaceAll('\n', ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
  if (firebaseSummary.isNotEmpty) {
    return firebaseSummary.length > 180
        ? '${firebaseSummary.substring(0, 177).trim()}...'
        : firebaseSummary;
  }

  final editorial = _editorialContentForTitle(post.title);
  if (editorial != null) {
    return editorial.summary;
  }
  final source = post.body1.isNotEmpty ? post.body1 : post.body2;
  final normalized =
      source.replaceAll('\n', ' ').replaceAll(RegExp(r'\s+'), ' ').trim();
  if (normalized.isEmpty) {
    return 'Leitura clara e objetiva para consultar quando você precisar.';
  }
  return normalized.length > 180
      ? '${normalized.substring(0, 177).trim()}...'
      : normalized;
}

String _displayTitle(String title) {
  final normalized = _normalizeTopic(title);
  if (normalized.contains('diu com cobre')) {
    return title.replaceAll('DIU com cobre', 'DIU de cobre');
  }
  return title;
}

String _sanitizeSectionText(String title, String text,
    {required bool secondary}) {
  final editorial = _editorialContentForTitle(title);
  if (editorial != null && text.trim().isEmpty) {
    return secondary ? editorial.secondaryText : editorial.primaryText;
  }

  if (text.trim().isEmpty) {
    return text;
  }

  final normalizedTitle = _normalizeTopic(title);
  var sanitized = text
      .replaceAll('DIU com cobre', 'DIU de cobre')
      .replaceAll('diu com cobre', 'DIU de cobre')
      .replaceAll(
        'Tem eficácia de mais 99% para prevenir a gravidez.',
        'Tem eficácia de mais 99% na prevenção da gravidez.',
      )
      .replaceAll(
        'Tem eficácia de mais 99% na prevenção da gravidez.testesteste',
        'Tem eficácia de mais 99% na prevenção da gravidez.',
      )
      .replaceAll(
        'Tem eficácia de mais 99% para prevenir a gravidez.',
        'Tem eficácia de mais 99% na prevenção da gravidez.',
      );

  if (secondary && normalizedTitle.contains('como funciona o diu de cobre')) {
    return 'O DIU de cobre começa a funcionar na hora que é colocado e já protege contra gravidez.';
  }

  if (secondary && normalizedTitle.contains('quem pode usar')) {
    return 'Contraindicações: gestantes, mulheres com alterações no formato do útero, infecção na região pélvica no momento, sangramento muito intenso ou doenças do sangue, câncer no colo do útero ou no útero, alergia ao cobre e outras situações que devem ser avaliadas pelo profissional de saúde.';
  }

  if (normalizedTitle.contains('cuidados apos a colocacao')) {
    sanitized = sanitized.replaceAll(
      RegExp(r'Começa a fazer efeito.*', caseSensitive: false, dotAll: true),
      'O DIU de cobre já começa a funcionar na hora que é colocado. Não é preciso usar outro método para evitar gravidez. A camisinha deve ser usada para prevenir infecções sexualmente transmissíveis.',
    );
  }

  return sanitized;
}

String _secondarySectionLabel(String title) {
  final editorial = _editorialContentForTitle(title);
  if (editorial != null) {
    return editorial.secondaryLabel;
  }

  final normalizedTitle = _normalizeTopic(title);

  if (normalizedTitle.contains('quem pode usar')) {
    return 'Contraindicações';
  }

  if (normalizedTitle.contains('cuidados apos a colocacao')) {
    return 'Orientação atualizada';
  }

  if (normalizedTitle.contains('como funciona o diu de cobre')) {
    return 'Saiba mais';
  }

  return 'Saiba mais';
}

String? _editedLabel(PostContentRecord post) {
  if (post.editTime == null) {
    return null;
  }
  return 'Atualizado em ${dateTimeFormat("d/M", post.editTime)}';
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.compact,
    required this.title,
    required this.bookmarked,
    required this.onBackTap,
    required this.onBookmarkTap,
    required this.onMenuTap,
  });

  final bool compact;
  final String title;
  final bool bookmarked;
  final VoidCallback onBackTap;
  final Future<void> Function() onBookmarkTap;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    if (compact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _CircleButton(icon: Icons.arrow_back_rounded, onTap: onBackTap),
              const Spacer(),
              _CircleButton(
                icon: bookmarked
                    ? Icons.bookmark_rounded
                    : Icons.bookmark_border_rounded,
                onTap: onBookmarkTap,
              ),
              const SizedBox(width: 10),
              _CircleButton(icon: Icons.grid_view_rounded, onTap: onMenuTap),
            ],
          ),
          const SizedBox(height: 14),
          const _ReadingModePill(),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            _CircleButton(icon: Icons.arrow_back_rounded, onTap: onBackTap),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: FlutterFlowTheme.of(context).titleLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF2F263B),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
              ),
            ),
            _CircleButton(
              icon: bookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
              onTap: onBookmarkTap,
            ),
            const SizedBox(width: 10),
            _CircleButton(icon: Icons.grid_view_rounded, onTap: onMenuTap),
          ],
        ),
        const SizedBox(height: 14),
        const _ReadingModePill(),
      ],
    );
  }
}

class _ReadingModePill extends StatelessWidget {
  const _ReadingModePill();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: const Color(0xFFEDE4F6)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(
            Icons.auto_stories_rounded,
            size: 16,
            color: Color(0xFFC8347D),
          ),
          const SizedBox(width: 8),
          Text(
            'Modo leitura premium',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF463F57),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ],
      ),
    );
  }
}

class _HeroCard extends StatelessWidget {
  const _HeroCard({
    required this.compact,
    required this.post,
    required this.readingMinutes,
  });

  final bool compact;
  final PostContentRecord post;
  final int readingMinutes;

  @override
  Widget build(BuildContext context) {
    final imageUrl = post.banner.isNotEmpty ? post.banner : post.img;
    final heroChips = [
      _Chip(icon: Icons.schedule_rounded, label: '$readingMinutes min'),
      _Chip(
        icon: Icons.menu_book_rounded,
        label: post.hasBody2() ? 'Leitura completa' : 'Leitura curta',
      ),
      _Chip(
        icon: Icons.sell_rounded,
        label: _categoryLabel(post.title),
      ),
      if (_editedLabel(post) != null)
        _Chip(
          icon: Icons.update_rounded,
          label: _editedLabel(post)!,
        ),
    ];
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18 : 22),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 24,
            offset: Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: compact ? heroChips.take(2).toList() : heroChips,
          ),
          const SizedBox(height: 16),
          Text(
            _displayTitle(post.title),
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF2F263B),
                  letterSpacing: 0.0,
                  fontSize: compact ? 28 : null,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            _summary(post),
            maxLines: compact ? 2 : null,
            overflow: compact ? TextOverflow.ellipsis : TextOverflow.visible,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF655C73),
                  letterSpacing: 0.0,
                  lineHeight: 1.55,
                ),
          ),
          if (!compact) ...[
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFFFF5F8),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'O que você vai encontrar',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFFC8347D),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: _insightsForPost(post)
                        .map((item) => _SoftInsightPill(label: item))
                        .toList(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: Container(
                width: double.infinity,
                height: compact ? 260 : 340,
                color: const Color(0xFFF8F4FF),
                child: DiuSmartImage(
                  seed: post.title,
                  imageUrl: imageUrl,
                  fit: BoxFit.contain,
                  preferLocalWhenAvailable: true,
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SideCard extends StatelessWidget {
  const _SideCard({
    required this.compact,
    required this.post,
    required this.readingMinutes,
    required this.bookmarked,
    required this.onBookmarkTap,
  });

  final bool compact;
  final PostContentRecord post;
  final int readingMinutes;
  final bool bookmarked;
  final Future<void> Function() onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18 : 20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF271C36),
            Color(0xFF1F172A),
          ],
        ),
        borderRadius: BorderRadius.circular(32),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140E0A1F),
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Resumo rápido',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFFFFA9C1),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 16),
          _Metric(label: 'Leitura', value: '$readingMinutes min'),
          _Metric(label: 'Título', value: _displayTitle(post.title)),
          _Metric(
            label: 'Formato',
            value: post.hasBody2() ? 'Resumo + aprofundamento' : 'Resumo',
          ),
          if (_editedLabel(post) != null)
            _Metric(label: 'Atualizado', value: _editedLabel(post)!),
          if (post.personWhoEdited.trim().isNotEmpty)
            _Metric(label: 'Editor', value: post.personWhoEdited.trim()),
          const SizedBox(height: 6),
          Text(
            'Tópicos deste conteúdo',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFFFFAAC0),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12),
          ..._insightsForPost(post).map(
            (item) => Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 8,
                    height: 8,
                    margin: const EdgeInsets.only(top: 7),
                    decoration: const BoxDecoration(
                      color: Color(0xFFFF6F93),
                      shape: BoxShape.circle,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      item,
                      style: FlutterFlowTheme.of(context).bodyMedium.override(
                            fontFamily: 'Readex Pro',
                            color: Colors.white.withValues(alpha: 0.9),
                            letterSpacing: 0.0,
                            lineHeight: 1.45,
                          ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
            child: Text(
              'Leitura pensada para consulta rápida, retorno posterior e compartilhamento do que importa para você.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: Colors.white.withValues(alpha: 0.82),
                    letterSpacing: 0.0,
                    lineHeight: 1.45,
                  ),
            ),
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: onBookmarkTap,
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF6F93),
              minimumSize: Size.fromHeight(compact ? 50 : 52),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            icon: Icon(
              bookmarked
                  ? Icons.bookmark_rounded
                  : Icons.bookmark_border_rounded,
            ),
            label: Text(bookmarked ? 'Salvo nos seus itens' : 'Salvar leitura'),
          ),
        ],
      ),
    );
  }
}

class _ArticleCard extends StatelessWidget {
  const _ArticleCard({
    required this.post,
    required this.compact,
  });

  final PostContentRecord post;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final primaryText = _cleanRenderedSectionText(
      post.title,
      _sanitizeSectionText(post.title, post.body1, secondary: false),
      secondary: false,
    );
    final secondaryText = _cleanRenderedSectionText(
      post.title,
      _sanitizeSectionText(post.title, post.body2, secondary: true),
      secondary: true,
    );
    final imageUrl = post.banner.isNotEmpty ? post.banner : post.img;
    final hasPrimary = primaryText.trim().isNotEmpty;
    final hasSecondary = secondaryText.trim().isNotEmpty;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 18 : 24),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 18,
            offset: Offset(0, 12),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (!compact) ...[
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F3FA),
                borderRadius: BorderRadius.circular(22),
              ),
              child: Text(
                'Leitura organizada em blocos para facilitar consulta, retorno rápido e compartilhamento do que faz sentido para você.',
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF5E566E),
                      letterSpacing: 0.0,
                      lineHeight: 1.55,
                    ),
              ),
            ),
            const SizedBox(height: 22),
          ],
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: Container(
              width: double.infinity,
              height: compact ? 240 : 320,
              color: const Color(0xFFF8F4FF),
              child: DiuSmartImage(
                seed: post.title,
                imageUrl: imageUrl,
                fit: BoxFit.contain,
                preferLocalWhenAvailable: true,
              ),
            ),
          ),
          const SizedBox(height: 18),
          if (hasPrimary)
            _SectionCard(label: 'Leitura principal', text: primaryText),
          if (hasSecondary) ...[
            const SizedBox(height: 22),
            _SectionCard(
              label: _displaySecondarySectionLabel(post.title),
              text: secondaryText,
            ),
          ],
          if (!compact) ...[
            const SizedBox(height: 22),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: const Color(0xFFF8F3FA),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nota editorial',
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFFC8347D),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Este conteúdo foi reorganizado para ficar mais fácil de reler no celular, consultar durante atendimentos e salvar entre os seus materiais importantes.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF61596F),
                          letterSpacing: 0.0,
                          lineHeight: 1.5,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

String _cleanRenderedSectionText(
  String title,
  String text, {
  required bool secondary,
}) {
  final normalizedTitle = _normalizeTopic(title);

  var sanitized = text
      .replaceFirst(
        RegExp(r'^Contraindica(?:coes|ções):\s*', caseSensitive: false),
        '',
      )
      .replaceFirst(
        RegExp(
          r'^Quando procurar (um )?atendimento\??\s*',
          caseSensitive: false,
        ),
        '',
      );

  if (secondary && normalizedTitle.contains('quem pode usar')) {
    sanitized = sanitized.replaceFirst(
      RegExp(r'^Contraindica(?:coes|ções):\s*', caseSensitive: false),
      '',
    );
  }

  return sanitized.trim();
}

String _displaySecondarySectionLabel(String title) {
  final normalizedTitle = _normalizeTopic(title);
  if (normalizedTitle.contains('quando pode ser colocado') ||
      normalizedTitle.contains('procedimento') ||
      normalizedTitle.contains('relacao sexual') ||
      normalizedTitle.contains('efeitos colaterais')) {
    return '';
  }
  return _secondarySectionLabel(title);
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.label, required this.text});
  final String label;
  final String text;

  bool _isImage(String part) => part.startsWith('[IMG:') && part.endsWith(']');

  String _imagePath(String part) => part.substring(5, part.length - 1);

  @override
  Widget build(BuildContext context) {
    final parts = text
        .split('\n')
        .map((item) => item.trim())
        .where((item) => item.isNotEmpty)
        .toList();

    final blocks = <_SectionBlock>[];
    var index = 0;
    while (index < parts.length) {
      if (_isImage(parts[index])) {
        final images = <String>[];
        while (index < parts.length && _isImage(parts[index])) {
          images.add(_imagePath(parts[index]));
          index++;
        }
        blocks.add(_SectionBlock.images(images));
        continue;
      }

      blocks.add(_SectionBlock.text(parts[index]));
      index++;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFAFD),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (label.trim().isNotEmpty) ...[
            Text(
              label,
              style: FlutterFlowTheme.of(context).titleMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF30263C),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 14),
          ],
          for (var blockIndex = 0;
              blockIndex < blocks.length;
              blockIndex++) ...[
            if (blocks[blockIndex].images != null)
              _InlineImageGroup(paths: blocks[blockIndex].images!)
            else
              Text(
                blocks[blockIndex].text!,
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF4D455A),
                      letterSpacing: 0.0,
                      lineHeight: 1.65,
                    ),
              ),
            if (blockIndex != blocks.length - 1) const SizedBox(height: 14),
          ],
        ],
      ),
    );
  }
}

class _SectionBlock {
  const _SectionBlock.text(this.text) : images = null;
  const _SectionBlock.images(this.images) : text = null;

  final String? text;
  final List<String>? images;
}

class _InlineImageGroup extends StatelessWidget {
  const _InlineImageGroup({required this.paths});

  final List<String> paths;

  @override
  Widget build(BuildContext context) {
    if (paths.length == 1) {
      return Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: _InlineImageCard(path: paths.first),
        ),
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 560;
        if (compact) {
          return Column(
            children: [
              for (var i = 0; i < paths.length; i++) ...[
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 340),
                    child: _InlineImageCard(path: paths[i]),
                  ),
                ),
                if (i != paths.length - 1) const SizedBox(height: 12),
              ],
            ],
          );
        }

        return Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            for (var i = 0; i < paths.length; i++) ...[
              Expanded(child: _InlineImageCard(path: paths[i])),
              if (i != paths.length - 1) const SizedBox(width: 14),
            ],
          ],
        );
      },
    );
  }
}

class _InlineImageCard extends StatelessWidget {
  const _InlineImageCard({required this.path});

  final String path;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Container(
        color: Colors.transparent,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        child: Image.asset(
          path,
          fit: BoxFit.contain,
          errorBuilder: (_, __, ___) => const SizedBox.shrink(),
        ),
      ),
    );
  }
}

class _SoftInsightPill extends StatelessWidget {
  const _SoftInsightPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: FlutterFlowTheme.of(context).labelLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF564E67),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.icon, required this.label});
  final IconData icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F3FA),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: const Color(0xFFC8347D), size: 18),
          const SizedBox(width: 8),
          Text(
            label,
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF4A4358),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        width: 48,
        height: 48,
        decoration: BoxDecoration(
          color: Colors.white.withValues(alpha: 0.9),
          borderRadius: BorderRadius.circular(18),
        ),
        child: Icon(icon, color: const Color(0xFF2F263B), size: 22),
      ),
    );
  }
}

class _Metric extends StatelessWidget {
  const _Metric({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: FlutterFlowTheme.of(context).labelMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFFC4B6D6),
                  letterSpacing: 0.0,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                ),
          ),
        ],
      ),
    );
  }
}

class _InfoDrawer extends StatelessWidget {
  const _InfoDrawer();

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF241A33),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Mais opcoes',
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Outfit',
                      color: Colors.white,
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 18),
              _DrawerLink(
                icon: Icons.favorite_rounded,
                label: 'Projeto',
                onTap: () => context.pushNamed('z-side_projeto'),
              ),
              _DrawerLink(
                icon: Icons.bookmark_rounded,
                label: 'Itens salvos',
                onTap: () => context.pushNamed('z-side_savedItems'),
              ),
              _DrawerLink(
                icon: Icons.grid_view_rounded,
                label: 'Veja mais',
                onTap: () => context.pushNamed('z-side_saibaMais'),
              ),
              _DrawerLink(
                icon: Icons.support_agent_rounded,
                label: 'Suporte',
                onTap: () => context.pushNamed('z_side_support'),
              ),
              _DrawerLink(
                icon: Icons.admin_panel_settings_rounded,
                label: 'Administrador',
                onTap: () => context.pushNamed('a_acesso_adm'),
              ),
              const Spacer(),
              FilledButton.icon(
                onPressed: () => context.pushNamed('b_homepageCredencials'),
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  backgroundColor: const Color(0xFFFF6F93),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                icon: const Icon(Icons.login_rounded),
                label: const Text('Entrar ou criar conta'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DrawerLink extends StatelessWidget {
  const _DrawerLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.08),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Icon(icon, color: Colors.white, size: 20),
              const SizedBox(width: 12),
              Text(
                label,
                style: FlutterFlowTheme.of(context).bodyLarge.override(
                      fontFamily: 'Readex Pro',
                      color: Colors.white,
                      letterSpacing: 0.0,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoFallback extends StatelessWidget {
  const _InfoFallback({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FB),
      body: Center(
        child: Container(
          margin: const EdgeInsets.all(24),
          padding: const EdgeInsets.all(28),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.95),
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                title,
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Outfit',
                      color: const Color(0xFF2E2439),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              Text(
                description,
                textAlign: TextAlign.center,
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF6A6178),
                      letterSpacing: 0.0,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

List<String> _insightsForPost(PostContentRecord post) {
  final editorial = _editorialContentForTitle(post.title);
  if (editorial != null) {
    return editorial.highlights;
  }

  final title = post.title.toLowerCase();

  if (title.contains('o que')) {
    return const [
      'Conceito principal do DIU',
      'Como o metodo funciona',
      'Leitura introdutoria e objetiva',
    ];
  }

  if (title.contains('vantagem')) {
    return const [
      'Beneficios do metodo',
      'Pontos fortes do uso continuo',
      'Resumo para decisao informada',
    ];
  }

  if (title.contains('efeito') || title.contains('colateral')) {
    return const [
      'Sintomas esperados',
      'Quando observar com mais atencao',
      'O que costuma gerar duvida',
    ];
  }

  if (title.contains('procedimento') ||
      title.contains('colocar') ||
      title.contains('coloc')) {
    return const [
      'Etapas da colocacao',
      'O que esperar da consulta',
      'Cuidados antes e depois',
    ];
  }

  if (title.contains('expuls')) {
    return const [
      'Sinais de atencao',
      'Quando procurar o servico',
      'Conduta apos suspeita',
    ];
  }

  return const [
    'Resumo rápido do tema',
    'Leitura organizada por blocos',
    'Consulta simples quando precisar',
  ];
}

String _categoryLabel(String title) {
  final editorial = _editorialContentForTitle(title);
  if (editorial != null) {
    return editorial.category;
  }

  final normalized = _normalizeTopic(title);
  if (normalized.contains('o que')) return 'Essencial';
  if (normalized.contains('vantagem')) return 'Benefícios';
  if (normalized.contains('efeito')) return 'Perguntas';
  if (normalized.contains('procedimento') || normalized.contains('coloc')) {
    return 'Consulta';
  }
  return 'Guia';
}

String _normalizeTopic(String title) {
  return title
      .toLowerCase()
      .replaceAll('á', 'a')
      .replaceAll('à', 'a')
      .replaceAll('ã', 'a')
      .replaceAll('â', 'a')
      .replaceAll('é', 'e')
      .replaceAll('ê', 'e')
      .replaceAll('í', 'i')
      .replaceAll('ó', 'o')
      .replaceAll('ô', 'o')
      .replaceAll('õ', 'o')
      .replaceAll('ú', 'u')
      .replaceAll('ç', 'c')
      .replaceAll(RegExp(r'[^a-z0-9 ]'), ' ')
      .replaceAll(RegExp(r'\s+'), ' ')
      .trim();
}

class _EditorialContent {
  const _EditorialContent({
    required this.summary,
    required this.primaryText,
    required this.secondaryText,
    required this.secondaryLabel,
    required this.highlights,
    required this.category,
  });

  final String summary;
  final String primaryText;
  final String secondaryText;
  final String secondaryLabel;
  final List<String> highlights;
  final String category;
}

_EditorialContent? _editorialContentForTitle(String title) {
  final normalized = _normalizeTopic(title);

  if (normalized.contains('o que e')) {
    return const _EditorialContent(
      summary:
          'Método contraceptivo de longa duração, colocado dentro do útero para prevenir a gravidez. Dispositivo em forma de T, sem hormônios, com mais de 99% de eficácia e gratuito pelo SUS.',
      primaryText:
          'O DIU (Dispositivo Intrauterino) de cobre é um método contraceptivo de longa duração, colocado dentro do útero para prevenir a gravidez.\n\n'
          'É um pequeno dispositivo flexível, em forma de T, que pode permanecer no útero por até 12 anos.\n\n'
          '[IMG:assets/images/cards/o_que_e.png]\n\n'
          'Tem mais de 99% de eficácia na prevenção da gravidez. É reversível — ao retirar o DIU, a pessoa pode engravidar novamente. É prático, pois não precisa ser usado todos os dias, evitando esquecimentos.\n\n'
          'A satisfação com o DIU é de cerca de 80%. O DIU de cobre é oferecido gratuitamente pelo SUS.',
      secondaryText:
          'O DIU de cobre não protege contra infecções sexualmente transmissíveis (IST). Por isso, recomenda-se o uso de preservativo em todas as relações.',
      secondaryLabel: 'Aviso importante',
      highlights: [
        'Contraceptivo sem hormônios',
        'Até 12 anos de duração',
        'Gratuito pelo SUS'
      ],
      category: 'Essencial',
    );
  }

  if (normalized.contains('quais sao as vantagens') ||
      normalized.contains('vantagem')) {
    return const _EditorialContent(
      summary:
          'Sem hormônios, reversível, com longa duração e seguro durante a amamentação. Conheça todas as vantagens do DIU de cobre.',
      primaryText:
          'O DIU de cobre não possui hormônios, por isso não causa efeitos em outras partes do corpo. É uma boa opção para pessoas que não podem usar métodos hormonais.\n\n'
          'Não é abortivo. Pode ser usado durante a amamentação e não interfere na quantidade nem na qualidade do leite materno. Não altera a fertilidade.\n\n'
          '[IMG:assets/images/cards/quais_vantagens.png]\n\n'
          'Não é definitivo: se a pessoa desejar engravidar, o DIU pode ser retirado em uma consulta, e a gravidez pode acontecer logo em seguida.\n\n'
          'Tem longa duração, podendo permanecer no útero por até 12 anos, sem necessidade de troca. Apresenta poucos efeitos colaterais. Pode ser usado por pessoas que nunca engravidaram e por adolescentes. A retirada é simples e pode ser feita em um serviço de saúde.',
      secondaryText:
          '[IMG:assets/images/cards/aviso_importante_vantagens.png]\n\n'
          'Aviso importante: o DIU não protege contra infecções sexualmente transmissíveis (IST). Por isso, recomenda-se o uso de preservativo em todas as relações.',
      secondaryLabel: 'Aviso importante',
      highlights: ['Sem hormônios', 'Uso durante amamentação', 'Reversível'],
      category: 'Benefícios',
    );
  }

  if (normalized.contains('quem pode usar')) {
    return const _EditorialContent(
      summary:
          'Pode ser usado pela maioria das mulheres, incluindo adolescentes e quem nunca engravidou. Saiba também quem deve evitar o método.',
      primaryText:
          'O DIU de cobre pode ser usado pela maioria das mulheres, em diferentes fases da vida, incluindo adolescentes e aquelas que nunca engravidaram.\n\n'
          'É uma opção segura para quem não pode ou não deseja usar métodos com hormônios, e também pode ser utilizado durante a amamentação.\n\n'
          '[IMG:assets/images/cards/quem_pode_usar.png]',
      secondaryText:
          'O DIU de cobre não é indicado para pessoas que: estão grávidas; têm alterações no formato do útero; estão com infecção na região pélvica no momento; apresentam sangramento menstrual muito intenso ou algumas doenças do sangue; têm câncer no colo do útero ou no útero; têm alergia ao cobre. Outras situações podem precisar de avaliação individual.\n\n'
          'Por isso, é importante conversar com um profissional de saúde antes de colocar o DIU.',
      secondaryLabel: 'Contraindicações',
      highlights: [
        'Indicado para adolescentes',
        'Sem gravidez prévia',
        'Avaliação individual'
      ],
      category: 'Indicação',
    );
  }

  if (normalized.contains('como funciona o diu de cobre') ||
      normalized.contains('como funciona o diu com cobre')) {
    return const _EditorialContent(
      summary:
          'O cobre libera íons que dificultam a movimentação dos espermatozoides, impedindo a fecundação. Começa a agir imediatamente após a colocação.',
      primaryText:
          'O DIU de cobre funciona liberando pequenas quantidades de cobre dentro do útero. Isso provoca alterações no local que dificultam a movimentação dos espermatozoides, impedindo que eles encontrem o óvulo e aconteça a fecundação. Dessa forma, evita a gravidez.\n\n'
          '[IMG:assets/images/cards/como_funciona.png]',
      secondaryText:
          'O DIU de cobre começa a agir logo após a colocação e já oferece proteção imediata contra a gravidez.',
      secondaryLabel: 'Saiba mais',
      highlights: ['Ação do cobre', 'Sem hormônios', 'Proteção imediata'],
      category: 'Essencial',
    );
  }

  if (normalized.contains('quando pode ser colocado')) {
    return const _EditorialContent(
      summary:
          'Pode ser colocado em qualquer dia do ciclo menstrual, após o parto, após aborto ou como contracepção de emergência em até 5 dias.',
      primaryText:
          'O DIU de cobre pode ser colocado em qualquer dia do ciclo menstrual, em consultas nas Unidades Básicas de Saúde ou em hospitais, por enfermeiros ou médicos capacitados.\n\n'
          '[IMG:assets/images/cards/quando_pode_ser_colocado.png]\n\n'
          'Também pode ser inserido logo após o parto normal, até 10 minutos após a saída da placenta. Na cesariana, pode ser colocado durante a cirurgia. Após 48 horas do parto, não é recomendada a inserção. Nesses casos, é indicado aguardar de 4 a 6 semanas.\n\n'
          'Após um aborto, o DIU pode ser inserido imediatamente, desde que não haja infecção. Se houver infecção, é necessário tratá-la primeiro e utilizar outro método contraceptivo durante esse período.',
      secondaryText:
          'O DIU de cobre também pode ser usado como contracepção de emergência, se colocado em até 5 dias (120 horas) após uma relação sexual desprotegida.',
      secondaryLabel: 'Contracepção de emergência',
      highlights: [
        'Qualquer dia do ciclo',
        'Pós-parto e pós-aborto',
        'Emergência em até 5 dias'
      ],
      category: 'Consulta',
    );
  }

  if (normalized.contains('procedimento')) {
    return const _EditorialContent(
      summary:
          'Procedimento rápido, feito em consultório. A pessoa fica deitada como em um exame preventivo. Pode haver desconforto leve a moderado.',
      primaryText:
          'O DIU é colocado durante o exame ginecológico, por um profissional de saúde, em consultório. O procedimento é rápido e dura apenas alguns minutos.\n\n'
          'A pessoa fica deitada na maca, como em um exame preventivo (papanicolau). O profissional introduz um espéculo na vagina para visualizar o colo do útero e, em seguida, coloca o DIU dentro do útero com um aplicador próprio.\n\n'
          '[IMG:assets/images/cards/como_e_procedimento.png]\n\n'
          'Durante a colocação, pode haver desconforto ou cólica. Na maioria das vezes, a dor é leve a moderada e passageira. Se necessário, podem ser usados medicamentos para aliviar a dor.',
      secondaryText:
          'Após a colocação, algumas pessoas podem sentir cólica, tontura ou leve mal-estar, mas isso costuma melhorar em pouco tempo.\n\n'
          'Nos primeiros dias, é comum ter cólicas e/ou dor na parte baixa do abdômen, com ou sem sangramento, principalmente na primeira semana. Esses sintomas podem ser controlados com medicamentos para dor de uso comum.',
      secondaryLabel: 'Após a colocação',
      highlights: [
        'Procedimento rápido',
        'Em consultório',
        'Desconforto passageiro'
      ],
      category: 'Consulta',
    );
  }

  if (normalized.contains('expuls')) {
    return const _EditorialContent(
      summary:
          'A expulsão acontece em menos de 10% dos casos. Saiba como reconhecer os sinais e o que fazer se suspeitar que o DIU saiu do lugar.',
      primaryText:
          'A expulsão do DIU é pouco comum e acontece em menos de 10% dos casos. Pode ocorrer com mais frequência quando o DIU é colocado logo após o parto. A chance de expulsão é menor quando a colocação é feita durante a cesariana, em comparação ao parto vaginal.\n\n'
          '[IMG:assets/images/cards/diu_expulso.png]\n\n'
          'Na maioria das vezes, a própria pessoa percebe que o DIU saiu. Se o DIU for expulso, é importante procurar um serviço de saúde o quanto antes para evitar uma gravidez, pois a proteção contraceptiva é interrompida.\n\n'
          'Um novo DIU pode ser colocado, se a pessoa desejar.',
      secondaryText:
          'Procure atendimento se perceber: o fio do DIU muito diferente do habitual; a ponta do dispositivo saindo; dor fora do padrão; aumento importante do sangramento; ou suspeitar que o DIU saiu durante a menstruação.',
      secondaryLabel: 'Quando procurar atendimento',
      highlights: [
        'Menos de 10% dos casos',
        'Sinais de alerta',
        'Novo DIU possível'
      ],
      category: 'Atenção',
    );
  }

  if (normalized.contains('relacao sexual')) {
    return const _EditorialContent(
      summary:
          'O DIU não interfere na vida sexual. Em alguns casos, o fio pode ser sentido pelo parceiro e pode ser ajustado em consulta.',
      primaryText:
          'Não. A maioria das pessoas relata que o DIU não interfere na vida sexual.\n\n'
          'Em alguns casos, o fio do DIU pode ser sentido pelo(a) parceiro(a). Se houver incômodo, é importante procurar um serviço de saúde para avaliação. O profissional pode ajustar o tamanho do fio ou verificar a posição do DIU.\n\n'
          '[IMG:assets/images/cards/atrapalha_relacao.png]',
      secondaryText:
          'Após colocar o DIU, é importante retornar ao serviço de saúde entre 30 e 45 dias para verificar se ele está na posição correta e tirar dúvidas. Não há restrição para as atividades do dia a dia.\n\n'
          'O DIU de cobre começa a funcionar logo após a inserção. A camisinha deve ser usada para prevenir infecções sexualmente transmissíveis (IST).',
      secondaryLabel: 'Cuidados importantes',
      highlights: [
        'Sem interferência sexual',
        'Fio ajustável',
        'Retorno em 30 a 45 dias'
      ],
      category: 'Vida com DIU',
    );
  }

  if (normalized.contains('cuidados apos a colocacao')) {
    return const _EditorialContent(
      summary:
          'Retorne ao serviço de saúde em 30 a 45 dias. Conheça os sinais de alerta que exigem atendimento mais rápido.',
      primaryText:
          'Após colocar o DIU, é importante retornar ao serviço de saúde entre 30 e 45 dias para verificar se ele está na posição correta e tirar dúvidas.\n\n'
          'Não há restrição para as atividades do dia a dia. O DIU de cobre começa a funcionar logo após a inserção, não sendo necessário usar outro método para evitar a gravidez.\n\n'
          '[IMG:assets/images/cards/cuidados_apos_colocacao.png]\n\n'
          'A camisinha deve ser usada para prevenir infecções sexualmente transmissíveis (IST).',
      secondaryText:
          '[IMG:assets/images/cards/quando_procurar_atendimento.png]\n\n'
          'Procure um serviço de saúde o mais breve possível se apresentar: dor durante a relação sexual; corrimento vaginal com pus e/ou com mau cheiro; sangramento intenso; febre; dor abdominal forte ou que não melhora; não conseguir sentir o fio do DIU ou suspeitar que ele saiu do lugar.\n\n'
          'Esses sinais podem indicar alguma alteração e precisam de avaliação por um profissional de saúde.',
      secondaryLabel: 'Quando procurar atendimento',
      highlights: [
        'Retorno em 30 a 45 dias',
        'Sem restrição de atividades',
        'Sinais de alerta'
      ],
      category: 'Consulta',
    );
  }

  if (normalized.contains('efeito') || normalized.contains('colateral')) {
    return const _EditorialContent(
      summary:
          'Os efeitos mais comuns são aumento do fluxo menstrual e cólicas, especialmente nos primeiros meses. Costumam melhorar com o tempo.',
      primaryText:
          'O DIU de cobre pode causar alguns efeitos colaterais, mas nem todas as mulheres apresentam esses sintomas.\n\n'
          'Os mais comuns são: aumento do fluxo menstrual (maior quantidade de sangue e/ou mais dias de menstruação); cólicas menstruais; sangramento irregular, principalmente nos primeiros meses; expulsão do DIU (quando ele sai do lugar sozinho).\n\n'
          '[IMG:assets/images/cards/tem_efeitos_colaterais.png]\n\n'
          'O aumento do fluxo menstrual e as cólicas são mais comuns nos primeiros meses de uso e geralmente melhoram com o tempo. Em algumas mulheres que nunca engravidaram, esses sintomas podem ser mais intensos.',
      secondaryText:
          'A expulsão do DIU é pouco comum e acontece em menos de 10% dos casos. Pode ocorrer com mais frequência quando o DIU é colocado logo após o parto.\n\n'
          'Na maioria das vezes, a própria pessoa percebe que o DIU saiu. Se o DIU for expulso, é importante procurar um serviço de saúde o quanto antes. Um novo DIU pode ser colocado, se a pessoa desejar.',
      secondaryLabel: 'E se o DIU for expulso?',
      highlights: [
        'Fluxo menstrual',
        'Cólicas passageiras',
        'Melhora com o tempo'
      ],
      category: 'Perguntas',
    );
  }

  if (normalized.contains('mito') && !normalized.contains('verdade')) {
    return const _EditorialContent(
      summary:
          'Esclarece os principais mitos sobre o DIU de cobre, separando desinformação de fatos com linguagem simples e direta.',
      primaryText: '[IMG:assets/images/cards/mitos.png]\n\n'
          'Não é verdade que o DIU é abortivo.\n'
          'Não é verdade que o DIU causa câncer.\n'
          'Não é verdade que o DIU causa infertilidade.\n'
          'Não é verdade que o DIU não é eficaz.\n'
          'Não é verdade que o DIU atrapalha a relação sexual.\n'
          'Não é verdade que o DIU não pode ser usado por adolescentes.\n'
          'Não é verdade que o DIU só pode ser usado por quem já teve filhos.\n'
          'Não é verdade que o DIU causa ganho de peso ou alterações na pele.\n'
          'Não é verdade que o DIU causa infecções.',
      secondaryText: '',
      secondaryLabel: '',
      highlights: [
        'Mitos desmentidos',
        'Dúvidas comuns',
        'Informação confiável'
      ],
      category: 'Guia',
    );
  }

  if (normalized.contains('verdade') && !normalized.contains('mito')) {
    return const _EditorialContent(
      summary:
          'Reúne as verdades mais importantes sobre o DIU de cobre com foco em eficácia, fertilidade, uso e segurança.',
      primaryText: '[IMG:assets/images/cards/verdades.png]\n\n'
          'O DIU age no útero, dificultando o encontro do espermatozoide com o óvulo, evitando a fecundação.\n'
          'O DIU não causa câncer e não interfere na fertilidade. Basta retirá-lo para engravidar.\n'
          'Tem mais de 99% de eficácia na prevenção da gravidez.\n'
          'A pessoa que usa DIU pode utilizar coletor menstrual normalmente.\n'
          'É tão eficaz quanto métodos definitivos, com a vantagem de ser reversível.\n'
          'Pode ser usado por mulheres de diferentes idades, incluindo adolescentes e quem nunca teve filhos.\n'
          'O DIU de cobre não causa alterações no peso ou na pele e não impede exames como ressonância magnética.',
      secondaryText: '',
      secondaryLabel: '',
      highlights: ['Fatos confirmados', 'Base científica', 'Uso com segurança'],
      category: 'Guia',
    );
  }

  if (normalized.contains('mito') || normalized.contains('verdade')) {
    return const _EditorialContent(
      summary:
          'Esclarecimento dos mitos mais comuns sobre o DIU de cobre e confirmação das verdades baseadas em evidências científicas.',
      primaryText: 'Mitos sobre o DIU de Cobre:\n\n'
          'Não é verdade que o DIU é abortivo.\n'
          'Não é verdade que o DIU causa câncer.\n'
          'Não é verdade que o DIU causa infertilidade.\n'
          'Não é verdade que o DIU não é eficaz.\n'
          'Não é verdade que o DIU atrapalha a relação sexual.\n'
          'Não é verdade que o DIU não pode ser usado por adolescentes.\n'
          'Não é verdade que o DIU só pode ser usado por quem já teve filhos.\n'
          'Não é verdade que o DIU causa ganho de peso ou alterações na pele.\n'
          'Não é verdade que o DIU causa infecções.\n\n'
          '[IMG:assets/images/cards/mitos.png]',
      secondaryText: 'Verdades sobre o DIU de Cobre:\n\n'
          '[IMG:assets/images/cards/verdades.png]\n\n'
          'O DIU age no útero, dificultando o encontro do espermatozoide com o óvulo, evitando a fecundação.\n'
          'O DIU não causa câncer e não interfere na fertilidade. Basta retirá-lo para engravidar.\n'
          'Tem mais de 99% de eficácia na prevenção da gravidez.\n'
          'A pessoa que usa DIU pode utilizar coletor menstrual normalmente.\n'
          'É tão eficaz quanto métodos definitivos, com a vantagem de ser reversível.\n'
          'Pode ser usado por mulheres de diferentes idades, incluindo adolescentes e quem nunca teve filhos.\n'
          'O DIU de cobre não causa alterações no peso ou na pele e não impede exames como ressonância magnética.',
      secondaryLabel: 'Verdades',
      highlights: [
        '9 mitos desmentidos',
        'Evidências confiáveis',
        'Informação clara'
      ],
      category: 'Guia',
    );
  }

  return null;
}
