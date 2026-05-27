import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/content_cards.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';

class HomePostFeed extends StatelessWidget {
  const HomePostFeed({
    super.key,
    required this.carouselHeight,
    required this.carouselViewportFraction,
    required this.isCompact,
    required this.carouselController,
    required this.onPageChanged,
  });

  final double carouselHeight;
  final double carouselViewportFraction;
  final bool isCompact;
  final CarouselSliderController carouselController;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<PostContentRecord>>(
      stream: queryPostContentRecord(
        queryBuilder: (postContentRecord) =>
            postContentRecord.orderBy('PostIndex'),
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 30.0),
            child: Center(
              child: SizedBox(
                width: 28.0,
                height: 28.0,
                child: SpinKitDoubleBounce(
                  color: Color(0xFFFF6F93),
                  size: 28.0,
                ),
              ),
            ),
          );
        }

        final posts = [...snapshot.data!]..sort(_comparePosts);

        return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(20.0),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.84),
            borderRadius: BorderRadius.circular(32.0),
            border: Border.all(color: Colors.white.withValues(alpha: 0.92)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x120E0A1F),
                blurRadius: 24.0,
                offset: Offset(0.0, 14.0),
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _FeedHeader(
                totalPosts: posts.length,
                isCompact: isCompact,
              ),
              const SizedBox(height: 18.0),
              _FeedFilters(isCompact: isCompact),
              const SizedBox(height: 18.0),
              if (posts.isNotEmpty)
                SizedBox(
                  width: double.infinity,
                  height: carouselHeight,
                  child: CarouselSlider.builder(
                    itemCount: posts.length,
                    itemBuilder: (context, index, _) {
                      final post = posts[index];
                      return DiuContentBannerCard(
                        title: post.title,
                        imageUrl: post.banner,
                        onTap: () => _openPost(context, post.reference),
                      );
                    },
                    carouselController: carouselController,
                    options: CarouselOptions(
                      initialPage: posts.length == 1 ? 0 : 1,
                      viewportFraction: carouselViewportFraction,
                      disableCenter: true,
                      enlargeCenterPage: true,
                      enlargeFactor: isCompact ? 0.12 : 0.18,
                      enableInfiniteScroll: posts.length > 1,
                      scrollDirection: Axis.horizontal,
                      autoPlay: posts.length > 1,
                      autoPlayAnimationDuration:
                          const Duration(milliseconds: 800),
                      autoPlayInterval: const Duration(milliseconds: 3800),
                      autoPlayCurve: Curves.easeOut,
                      onPageChanged: (index, _) => onPageChanged(index),
                    ),
                  ),
                ),
              if (posts.isNotEmpty) const SizedBox(height: 22.0),
              _FeedList(
                posts: posts,
                onPostTap: (post) => _openPost(context, post.reference),
                onBookmarkTap: (post) async {
                  final isItBookmarkedElement = currentUserReference;
                  final isItBookmarkedUpdate =
                      post.isItBookmarked.contains(isItBookmarkedElement)
                          ? FieldValue.arrayRemove([
                              isItBookmarkedElement,
                            ])
                          : FieldValue.arrayUnion([
                              isItBookmarkedElement,
                            ]);
                  await post.reference.update({
                    ...mapToFirestore(
                      {
                        'isItBookmarked': isItBookmarkedUpdate,
                      },
                    ),
                  });
                },
              ),
            ],
          ),
        );
      },
    );
  }

  void _openPost(BuildContext context, DocumentReference reference) {
    context.pushNamed(
      'd_aba_info',
      queryParameters: {
        'dataReceive': serializeParam(
          reference,
          ParamType.DocumentReference,
        ),
      }.withoutNulls,
      extra: {
        'dataReceive': reference,
      },
    );
  }

  static int _comparePosts(PostContentRecord a, PostContentRecord b) {
    final priorityCompare =
        _priorityForTitle(a.title).compareTo(_priorityForTitle(b.title));
    if (priorityCompare != 0) {
      return priorityCompare;
    }

    return a.postIndex.compareTo(b.postIndex);
  }

  static int _priorityForTitle(String title) {
    final normalizedTitle = _normalizeTitle(title);

    if (normalizedTitle == 'o que e') {
      return 0;
    }

    if (normalizedTitle == 'quais sao as vantagens') {
      return 1;
    }

    return 2;
  }

  static String _normalizeTitle(String title) {
    return title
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
        .replaceAll('Ã¡', 'a')
        .replaceAll('Ã ', 'a')
        .replaceAll('Ã¢', 'a')
        .replaceAll('Ã£', 'a')
        .replaceAll('Ã©', 'e')
        .replaceAll('Ãª', 'e')
        .replaceAll('Ã­', 'i')
        .replaceAll('Ã³', 'o')
        .replaceAll('Ã´', 'o')
        .replaceAll('Ãµ', 'o')
        .replaceAll('Ãº', 'u')
        .replaceAll('Ã§', 'c')
        .replaceAll('ÃƒÂ¡', 'a')
        .replaceAll('ÃƒÂ ', 'a')
        .replaceAll('ÃƒÂ¢', 'a')
        .replaceAll('ÃƒÂ£', 'a')
        .replaceAll('ÃƒÂ©', 'e')
        .replaceAll('ÃƒÂª', 'e')
        .replaceAll('ÃƒÂ­', 'i')
        .replaceAll('ÃƒÂ³', 'o')
        .replaceAll('ÃƒÂ´', 'o')
        .replaceAll('ÃƒÂµ', 'o')
        .replaceAll('ÃƒÂº', 'u')
        .replaceAll('ÃƒÂ§', 'c')
        .replaceAll('ÃƒÆ’Ã‚Â¡', 'a')
        .replaceAll('ÃƒÆ’Ã‚Â ', 'a')
        .replaceAll('ÃƒÆ’Ã‚Â¢', 'a')
        .replaceAll('ÃƒÆ’Ã‚Â£', 'a')
        .replaceAll('ÃƒÆ’Ã‚Â©', 'e')
        .replaceAll('ÃƒÆ’Ã‚Âª', 'e')
        .replaceAll('ÃƒÆ’Ã‚Â­', 'i')
        .replaceAll('ÃƒÆ’Ã‚Â³', 'o')
        .replaceAll('ÃƒÆ’Ã‚Â´', 'o')
        .replaceAll('ÃƒÆ’Ã‚Âµ', 'o')
        .replaceAll('ÃƒÆ’Ã‚Âº', 'u')
        .replaceAll('ÃƒÆ’Ã‚Â§', 'c')
        .replaceAll(RegExp(r'\s+'), ' ')
        .trim();
  }
}

class _FeedHeader extends StatelessWidget {
  const _FeedHeader({
    required this.totalPosts,
    required this.isCompact,
  });

  final int totalPosts;
  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    if (isCompact) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Conteúdos para navegar com calma',
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  fontFamily: 'Outfit',
                  color: const Color(0xFF251F32),
                  fontSize: 24.0,
                  letterSpacing: -0.5,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6.0),
          Text(
            'Destaques, guias e respostas organizadas para uma consulta mais premium.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF756E89),
                  letterSpacing: 0.0,
                  lineHeight: 1.45,
                ),
          ),
          const SizedBox(height: 12.0),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14.0,
              vertical: 10.0,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFF5F2FA),
              borderRadius: BorderRadius.circular(999.0),
            ),
            child: Text(
              '$totalPosts tópicos',
              style: FlutterFlowTheme.of(context).labelLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF625B77),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
            ),
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Conteúdos para navegar com calma',
                style: FlutterFlowTheme.of(context).headlineSmall.override(
                      fontFamily: 'Outfit',
                      color: const Color(0xFF251F32),
                      fontSize: 30.0,
                      letterSpacing: -0.5,
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 6.0),
              Text(
                'Destaques, guias e respostas organizadas para uma consulta mais premium.',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF756E89),
                      letterSpacing: 0.0,
                      lineHeight: 1.45,
                    ),
              ),
            ],
          ),
        ),
        const SizedBox(width: 12.0),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
          decoration: BoxDecoration(
            color: const Color(0xFFF5F2FA),
            borderRadius: BorderRadius.circular(999.0),
          ),
          child: Text(
            '$totalPosts tópicos',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF625B77),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
        ),
      ],
    );
  }
}

class _FeedFilters extends StatelessWidget {
  const _FeedFilters({required this.isCompact});

  final bool isCompact;

  @override
  Widget build(BuildContext context) {
    final filters = [
      ('Popular', true),
      ('Guias', false),
      ('Salvos', false),
    ];

    return Wrap(
      spacing: 10.0,
      runSpacing: 10.0,
      children: filters.map((filter) {
        final active = filter.$2;
        return Container(
          padding: EdgeInsets.symmetric(
            horizontal: isCompact ? 14.0 : 16.0,
            vertical: 10.0,
          ),
          decoration: BoxDecoration(
            color: active ? const Color(0xFFFF6F93) : const Color(0xFFF5F2FA),
            borderRadius: BorderRadius.circular(999.0),
          ),
          child: Text(
            filter.$1,
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: active ? Colors.white : const Color(0xFF625B77),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
        );
      }).toList(),
    );
  }
}

class _FeedList extends StatelessWidget {
  const _FeedList({
    required this.posts,
    required this.onPostTap,
    required this.onBookmarkTap,
  });

  final List<PostContentRecord> posts;
  final ValueChanged<PostContentRecord> onPostTap;
  final Future<void> Function(PostContentRecord) onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final wide = constraints.maxWidth >= 860.0;
        final itemWidth =
            wide ? (constraints.maxWidth - 12.0) / 2 : constraints.maxWidth;

        return Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          children: posts.map((post) {
            return SizedBox(
              width: itemWidth,
              child: DiuContentListTile(
                title: post.title,
                bookmarked: post.isItBookmarked.contains(currentUserReference),
                onTap: () => onPostTap(post),
                onBookmarkTap: () => onBookmarkTap(post),
              ),
            );
          }).toList(),
        );
      },
    );
  }
}
