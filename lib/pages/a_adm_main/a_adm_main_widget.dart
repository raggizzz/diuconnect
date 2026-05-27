import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
export 'a_adm_main_model.dart';

class AAdmMainWidget extends StatefulWidget {
  const AAdmMainWidget({super.key});

  @override
  State<AAdmMainWidget> createState() => _AAdmMainWidgetState();
}

class _AAdmMainWidgetState extends State<AAdmMainWidget> {
  final _searchController = TextEditingController();
  final _searchFocusNode = FocusNode();
  String _search = '';

  @override
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!currentUserIsAdmin) {
      return _BlockedAdminView(
        onLoginTap: () => context.goNamed('a_acesso_adm'),
      );
    }

    final compact = MediaQuery.sizeOf(context).width < 860.0;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF7F3FB),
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
              child: StreamBuilder<List<PostContentRecord>>(
                stream: queryPostContentRecord(
                  queryBuilder: (q) => q.orderBy('PostIndex', descending: true),
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(
                      child: CircularProgressIndicator(
                        strokeWidth: 3,
                        color: Color(0xFFC8347D),
                      ),
                    );
                  }

                  final posts = snapshot.data!;
                  final filtered = posts.where((post) {
                    if (_search.isEmpty) return true;
                    final q = _search.toLowerCase();
                    return post.title.toLowerCase().contains(q) ||
                        post.body1.toLowerCase().contains(q) ||
                        post.body2.toLowerCase().contains(q);
                  }).toList();

                  return SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      compact ? 16 : 24,
                      16,
                      compact ? 16 : 24,
                      28,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1120),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _AdminTopBar(
                              onLogoutTap: () async {
                                GoRouter.of(context).prepareAuthEvent();
                                await authManager.signOut();
                                if (!context.mounted) return;
                                context.goNamed('b_homepage');
                              },
                            ),
                            const SizedBox(height: 20),
                            _AdminHero(
                              total: posts.length,
                              visible: filtered.length,
                              onCreateTap: () => _createPost(context),
                            ),
                            const SizedBox(height: 18),
                            _SearchCard(
                              controller: _searchController,
                              focusNode: _searchFocusNode,
                              onChanged: (value) =>
                                  safeSetState(() => _search = value.trim()),
                            ),
                            const SizedBox(height: 18),
                            if (filtered.isEmpty)
                              const _AdminEmptyState()
                            else
                              GridView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: filtered.length,
                                gridDelegate:
                                    SliverGridDelegateWithFixedCrossAxisCount(
                                  crossAxisCount: compact ? 1 : 2,
                                  crossAxisSpacing: 18,
                                  mainAxisSpacing: 18,
                                  childAspectRatio: compact ? 1.02 : 1.08,
                                ),
                                itemBuilder: (context, index) {
                                  final post = filtered[index];
                                  return _AdminPostCard(
                                    post: post,
                                    onPreviewTap: () => context.pushNamed(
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
                                    onEditTap: () => context.pushNamed(
                                      'a_adm_edit_page',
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
                                  );
                                },
                              ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _createPost(BuildContext context) async {
    final ref = await PostContentRecord.collection.add(
      createPostContentRecordData(
        title: 'Novo conteúdo',
        body1: '',
        body2: '',
        banner: '',
        img: '',
        postIndex: DateTime.now().millisecondsSinceEpoch,
        editTime: getCurrentTimestamp,
        personWhoEdited: currentEditorIdentity,
      ),
    );
    if (!context.mounted) return;
    context.pushNamed(
      'a_adm_edit_page',
      queryParameters: {
        'dataReceive': serializeParam(ref, ParamType.DocumentReference),
      }.withoutNulls,
      extra: {
        'dataReceive': ref,
      },
    );
  }
}

class _AdminTopBar extends StatelessWidget {
  const _AdminTopBar({required this.onLogoutTap});
  final Future<void> Function() onLogoutTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760.0;

        if (compact) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Image.asset(
                    'assets/images/Beige_Minimal_Company_Logo_.png',
                    width: 102,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      'Painel administrativo',
                      style:
                          FlutterFlowTheme.of(context).headlineSmall.override(
                                fontFamily: 'Outfit',
                                color: const Color(0xFF2E2439),
                                letterSpacing: 0.0,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Text(
                'Acompanhe os posts publicados, revise textos e abra a edição do que aparece na home e nas leituras do app.',
                style: FlutterFlowTheme.of(context).bodyMedium.override(
                      fontFamily: 'Readex Pro',
                      color: const Color(0xFF6A6178),
                      letterSpacing: 0.0,
                    ),
              ),
              const SizedBox(height: 10),
              if (currentAdminBadgeLabel.isNotEmpty)
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFEEF4),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Text(
                    currentAdminBadgeLabel,
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFFC8347D),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onLogoutTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF211A29),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  icon: const Icon(Icons.logout_rounded, size: 18),
                  label: const Text('Sair'),
                ),
              ),
            ],
          );
        }

        return Row(
          children: [
            Image.asset(
              'assets/images/Beige_Minimal_Company_Logo_.png',
              width: 118,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Painel administrativo',
                    style: FlutterFlowTheme.of(context).headlineSmall.override(
                          fontFamily: 'Outfit',
                          color: const Color(0xFF2E2439),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  Text(
                    'Acompanhe os posts publicados, revise textos e abra a edição do que aparece na home e nas leituras do app.',
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF6A6178),
                          letterSpacing: 0.0,
                        ),
                  ),
                  const SizedBox(height: 10),
                  if (currentAdminBadgeLabel.isNotEmpty)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFFEEF4),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        currentAdminBadgeLabel,
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              fontFamily: 'Readex Pro',
                              color: const Color(0xFFC8347D),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                ],
              ),
            ),
            FilledButton.icon(
              onPressed: onLogoutTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF211A29),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              icon: const Icon(Icons.logout_rounded, size: 18),
              label: const Text('Sair'),
            ),
          ],
        );
      },
    );
  }
}

class _AdminHero extends StatelessWidget {
  const _AdminHero({
    required this.total,
    required this.visible,
    required this.onCreateTap,
  });

  final int total;
  final int visible;
  final Future<void> Function() onCreateTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 760.0;

        return Container(
          width: double.infinity,
          padding: EdgeInsets.all(compact ? 20 : 24),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFF8FB0),
                Color(0xFFFF6F93),
                Color(0xFFD14A84),
              ],
            ),
            borderRadius: BorderRadius.circular(34),
            boxShadow: const [
              BoxShadow(
                color: Color(0x24B63A74),
                blurRadius: 30,
                offset: Offset(0, 18),
              ),
            ],
          ),
          child: Wrap(
            runSpacing: 16,
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 560),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: Text(
                        'Conteúdo publicado',
                        style: FlutterFlowTheme.of(context).labelLarge.override(
                              fontFamily: 'Readex Pro',
                              color: Colors.white,
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      'Gerencie o que entra no app',
                      style:
                          FlutterFlowTheme.of(context).headlineMedium.override(
                                fontFamily: 'Outfit',
                                color: Colors.white,
                                letterSpacing: 0.0,
                                fontSize: compact ? 28.0 : null,
                                fontWeight: FontWeight.w700,
                              ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      'Use este painel para criar posts, revisar titulos, conferir o que está visível na home e ajustar o conteúdo das leituras e dos guias.',
                      style: FlutterFlowTheme.of(context).bodyLarge.override(
                            fontFamily: 'Readex Pro',
                            color: Colors.white.withValues(alpha: 0.92),
                            letterSpacing: 0.0,
                          ),
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        _MetricPill(label: 'Posts totais', value: '$total'),
                        _MetricPill(
                          label: 'Resultados visiveis',
                          value: '$visible',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: compact ? double.infinity : null,
                child: FilledButton.icon(
                  onPressed: onCreateTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF211A29),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                      vertical: 16,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: const Text('Criar novo conteúdo'),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _MetricPill extends StatelessWidget {
  const _MetricPill({required this.label, required this.value});
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Text(
        '$value  $label',
        style: FlutterFlowTheme.of(context).labelLarge.override(
              fontFamily: 'Readex Pro',
              color: Colors.white,
              letterSpacing: 0.0,
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}

class _SearchCard extends StatelessWidget {
  const _SearchCard({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(28),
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
          Text(
            'Buscar conteúdo',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF30263C),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6),
          Text(
            'Use titulo, assunto ou termos do texto para encontrar e editar mais rapido.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6A6178),
                  letterSpacing: 0.0,
                ),
          ),
          const SizedBox(height: 14),
          TextFormField(
            controller: controller,
            focusNode: focusNode,
            onChanged: onChanged,
            decoration: InputDecoration(
              hintText: 'Buscar por titulo ou texto',
              prefixIcon: const Icon(Icons.search_rounded),
              filled: true,
              fillColor: const Color(0xFFF8F3FA),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(22),
                borderSide:
                    const BorderSide(color: Color(0xFFFF6F93), width: 1.4),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminPostCard extends StatelessWidget {
  const _AdminPostCard({
    required this.post,
    required this.onPreviewTap,
    required this.onEditTap,
  });

  final PostContentRecord post;
  final VoidCallback onPreviewTap;
  final VoidCallback onEditTap;

  @override
  Widget build(BuildContext context) {
    final image = post.banner.isNotEmpty ? post.banner : post.img;
    final source = post.body1.isNotEmpty ? post.body1 : post.body2;
    final summary = source.replaceAll('\n', ' ').trim();

    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(28),
        onTap: onEditTap,
        child: Ink(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.94),
            borderRadius: BorderRadius.circular(28),
            boxShadow: const [
              BoxShadow(
                color: Color(0x120E0A1F),
                blurRadius: 22,
                offset: Offset(0, 12),
              ),
            ],
          ),
          child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(24),
            child: DiuSmartImage(
              seed: post.title,
              imageUrl: image,
              width: double.infinity,
              height: MediaQuery.sizeOf(context).width < 860 ? 152 : 180,
              fit: BoxFit.cover,
              preferLocalWhenAvailable: true,
            ),
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: [
              _AdminMetaChip(label: _adminCategoryLabel(post.title)),
              if (post.editTime != null)
                _AdminMetaChip(
                  label: 'Atualizado ${dateTimeFormat("d/M", post.editTime)}',
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            post.title.isNotEmpty ? post.title : 'Sem titulo',
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: FlutterFlowTheme.of(context).titleLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF30263C),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            summary.isEmpty
                ? 'Esse post ainda não tem resumo escrito.'
                : summary.length > 150
                    ? '${summary.substring(0, 147)}...'
                    : summary,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6A6178),
                  letterSpacing: 0.0,
                ),
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FA),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Row(
              children: [
                const Icon(
                  Icons.person_outline_rounded,
                  size: 18,
                  color: Color(0xFFC8347D),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    formatEditorLabel(post.personWhoEdited),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: FlutterFlowTheme.of(context).labelLarge.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF61586F),
                          letterSpacing: 0.0,
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          const SizedBox(height: 14),
          Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: onPreviewTap,
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.visibility_outlined, size: 18),
                  label: const Text('Visualizar'),
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: FilledButton.icon(
                  onPressed: onEditTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6F93),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),
                  icon: const Icon(Icons.edit_rounded, size: 18),
                  label: const Text('Editar'),
                ),
              ),
            ],
          ),
          ],
        ),
      ),
      ),
    );
  }
}

class _AdminMetaChip extends StatelessWidget {
  const _AdminMetaChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: const Color(0xFFFFEEF4),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Text(
        label,
        style: FlutterFlowTheme.of(context).labelMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFFC8347D),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
      ),
    );
  }
}

class _AdminEmptyState extends StatelessWidget {
  const _AdminEmptyState();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(30),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withValues(alpha: 0.95)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 26,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: const Color(0x14C8347D),
              borderRadius: BorderRadius.circular(22),
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 34,
              color: Color(0xFFC8347D),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Nenhum conteúdo encontrado',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF30263C),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8),
          Text(
            'Tente buscar por outro termo ou crie um novo conteúdo para alimentar o painel editorial.',
            textAlign: TextAlign.center,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6E657D),
                  letterSpacing: 0.0,
                  lineHeight: 1.45,
                ),
          ),
        ],
      ),
    );
  }
}

class _BlockedAdminView extends StatelessWidget {
  const _BlockedAdminView({required this.onLoginTap});
  final VoidCallback onLoginTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FB),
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
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 980),
              child: Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(26),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.9),
                  borderRadius: BorderRadius.circular(36),
                  border:
                      Border.all(color: Colors.white.withValues(alpha: 0.96)),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x140E0A1F),
                      blurRadius: 28,
                      offset: Offset(0, 16),
                    ),
                  ],
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final compact = constraints.maxWidth < 760;

                    final hero = Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFFFF92B0),
                            Color(0xFFFF6F93),
                            Color(0xFFD34C85),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 64,
                            height: 64,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.18),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: const Icon(
                              Icons.shield_rounded,
                              color: Colors.white,
                              size: 34,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'Área administrativa do DIU ConecTa',
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  fontFamily: 'Outfit',
                                  color: Colors.white,
                                  letterSpacing: -0.4,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            'Revise cards, textos e imagens do app em um só lugar, com uma visão clara do que já está publicado.',
                            style: FlutterFlowTheme.of(context)
                                .bodyLarge
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: Colors.white.withValues(alpha: 0.92),
                                  letterSpacing: 0.0,
                                  lineHeight: 1.45,
                                ),
                          ),
                        ],
                      ),
                    );

                    final panel = Container(
                      padding: const EdgeInsets.all(28),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFCFAFE),
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFEEF4),
                              borderRadius: BorderRadius.circular(999),
                            ),
                            child: Text(
                              'Acesso protegido',
                              style: FlutterFlowTheme.of(context)
                                  .labelLarge
                                  .override(
                                    fontFamily: 'Readex Pro',
                                    color: const Color(0xFFC8347D),
                                    letterSpacing: 0.0,
                                    fontWeight: FontWeight.w700,
                                  ),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Voce precisa entrar com uma conta administrativa para abrir o painel.',
                            style: FlutterFlowTheme.of(context)
                                .headlineSmall
                                .override(
                                  fontFamily: 'Outfit',
                                  color: const Color(0xFF2E2439),
                                  letterSpacing: -0.3,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Assim que entrar, voce podera criar conteúdos, abrir o editor dos posts e revisar o que aparece na home e nas leituras.',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  fontFamily: 'Readex Pro',
                                  color: const Color(0xFF6E657D),
                                  letterSpacing: 0.0,
                                  lineHeight: 1.5,
                                ),
                          ),
                          const SizedBox(height: 22),
                          FilledButton.icon(
                            onPressed: onLoginTap,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFFF6F93),
                              minimumSize: const Size.fromHeight(54),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            icon: const Icon(Icons.login_rounded, size: 18),
                            label: const Text('Entrar no admin'),
                          ),
                        ],
                      ),
                    );

                    if (compact) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          hero,
                          const SizedBox(height: 16),
                          panel,
                        ],
                      );
                    }

                    return Row(
                      children: [
                        Expanded(child: hero),
                        const SizedBox(width: 18),
                        Expanded(child: panel),
                      ],
                    );
                  },
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

String _adminCategoryLabel(String title) {
  final normalized = title.toLowerCase();
  if (normalized.contains('o que')) return 'Essencial';
  if (normalized.contains('vantagem')) return 'Beneficios';
  if (normalized.contains('efeito')) return 'Perguntas';
  if (normalized.contains('procedimento') || normalized.contains('coloc')) {
    return 'Consulta';
  }
  return 'Conteúdo';
}


