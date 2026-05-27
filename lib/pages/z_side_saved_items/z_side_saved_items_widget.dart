import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/hub_page_widgets.dart';
import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'z_side_saved_items_model.dart';
export 'z_side_saved_items_model.dart';

class ZSideSavedItemsWidget extends StatefulWidget {
  const ZSideSavedItemsWidget({super.key});

  @override
  State<ZSideSavedItemsWidget> createState() => _ZSideSavedItemsWidgetState();
}

class _ZSideSavedItemsWidgetState extends State<ZSideSavedItemsWidget> {
  late ZSideSavedItemsModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSavedItemsModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DiuHubPageScaffold(
      title: 'Itens salvos',
      subtitle:
          'Guarde leituras importantes para consultar depois sem precisar procurar novamente no feed.',
      heroIcon: Icons.bookmark_rounded,
      heroChips: const [
        'Leituras salvas',
        'Acesso rápido',
        'Consulta premium',
      ],
      children: [
        StreamBuilder<List<PostContentRecord>>(
          stream: queryPostContentRecord(
            queryBuilder: (postContentRecord) => postContentRecord.where(
              'isItBookmarked',
              arrayContains: currentUserReference,
            ),
          ),
          builder: (context, snapshot) {
            if (!snapshot.hasData) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 40.0),
                  child: SizedBox(
                    width: 30.0,
                    height: 30.0,
                    child: SpinKitDoubleBounce(
                      color: Color(0xFFC8347D),
                      size: 30.0,
                    ),
                  ),
                ),
              );
            }

            final posts = snapshot.data!;
            if (posts.isEmpty) {
              return const DiuHubEmptyState(
                message:
                    'Você ainda não salvou nenhum conteúdo. Quando marcar um post, ele aparecerá aqui. Toque no marcador dentro de qualquer post.',
              );
            }

            return Column(
              children: posts
                  .map(
                    (post) => _SavedPostCard(
                      post: post,
                      onOpenTap: () => context.pushNamed(
                        'd_aba_info',
                        queryParameters: {
                          'dataReceive': serializeParam(
                            post.reference,
                            ParamType.DocumentReference,
                          ),
                        }.withoutNulls,
                        extra: {
                          'dataReceive': post.reference,
                        },
                      ),
                      onToggleBookmark: () => _toggleBookmark(post),
                    ),
                  )
                  .toList(),
            );
          },
        ),
      ],
    );
  }

  Future<void> _toggleBookmark(PostContentRecord post) async {
    if (currentUserReference == null) {
      return;
    }

    final update = post.isItBookmarked.contains(currentUserReference)
        ? FieldValue.arrayRemove([currentUserReference])
        : FieldValue.arrayUnion([currentUserReference]);

    await post.reference.update(
      mapToFirestore({
        'isItBookmarked': update,
      }),
    );
  }
}

class _SavedPostCard extends StatelessWidget {
  const _SavedPostCard({
    required this.post,
    required this.onOpenTap,
    required this.onToggleBookmark,
  });

  final PostContentRecord post;
  final VoidCallback onOpenTap;
  final Future<void> Function() onToggleBookmark;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);
    final imageUrl = post.banner.isNotEmpty ? post.banner : post.img;

    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16.0),
      padding: const EdgeInsets.all(18.0),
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
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth < 720.0;

          final content = [
            Expanded(
              flex: compact ? 0 : 10,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    post.title,
                    style: theme.titleLarge.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF452738),
                      letterSpacing: 0.0,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  Text(
                    post.body1.isNotEmpty
                        ? post.body1
                        : 'Conteúdo salvo para consulta posterior.',
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    style: theme.bodyMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF715768),
                      letterSpacing: 0.0,
                      lineHeight: 1.45,
                    ),
                  ),
                  const SizedBox(height: 14.0),
                  Wrap(
                    spacing: 10.0,
                    runSpacing: 10.0,
                    children: [
                      FilledButton.icon(
                        onPressed: onOpenTap,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFC8347D),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                        ),
                        icon: const Icon(Icons.open_in_new_rounded, size: 18.0),
                        label: const Text('Abrir conteúdo'),
                      ),
                      OutlinedButton.icon(
                        onPressed: onToggleBookmark,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: const Color(0xFF8E1652),
                          side: const BorderSide(color: Color(0x33C8347D)),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18.0),
                          ),
                        ),
                        icon: const Icon(Icons.bookmark_remove_outlined),
                        label: const Text('Remover dos salvos'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ];

          if (compact) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: DiuSmartImage(
                    seed: post.title,
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(22.0),
                    preferLocalWhenAvailable: true,
                  ),
                ),
                const SizedBox(height: 16.0),
                ...content,
              ],
            );
          }

          return Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                flex: 7,
                child: AspectRatio(
                  aspectRatio: 16 / 10,
                  child: DiuSmartImage(
                    seed: post.title,
                    imageUrl: imageUrl,
                    fit: BoxFit.cover,
                    borderRadius: BorderRadius.circular(22.0),
                    preferLocalWhenAvailable: true,
                  ),
                ),
              ),
              const SizedBox(width: 18.0),
              ...content,
            ],
          );
        },
      ),
    );
  }
}
