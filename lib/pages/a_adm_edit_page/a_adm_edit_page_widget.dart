import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/media_widgets.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'a_adm_edit_page_model.dart';
export 'a_adm_edit_page_model.dart';

class AAdmEditPageWidget extends StatefulWidget {
  const AAdmEditPageWidget({
    super.key,
    required this.dataReceive,
  });

  final DocumentReference? dataReceive;

  @override
  State<AAdmEditPageWidget> createState() => _AAdmEditPageWidgetState();
}

class _AAdmEditPageWidgetState extends State<AAdmEditPageWidget> {
  late AAdmEditPageModel _model;
  final _formKey = GlobalKey<FormState>();
  String? _seededPath;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AAdmEditPageModel());
    _model.titleFocusNode ??= FocusNode();
    _model.body1FocusNode ??= FocusNode();
    _model.body2FocusNode ??= FocusNode();
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (!currentUserIsAdmin) {
      return _AdminLockedView(
        onLoginTap: () => context.goNamed('a_acesso_adm'),
      );
    }

    final reference = widget.dataReceive;
    if (reference == null) {
      return _EditorMessageView(
        title: 'Conteúdo indisponível',
        description:
            'Não foi possível abrir esse registro agora. Tente voltar para o painel administrativo.',
        actionLabel: 'Voltar ao painel',
        onTap: () => context.goNamed('a_adm_main'),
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
                width: 34.0,
                height: 34.0,
                child: SpinKitDoubleBounce(
                  color: Color(0xFFC8347D),
                  size: 34.0,
                ),
              ),
            ),
          );
        }

        final post = snapshot.data!;
        _seedControllers(post);
        final compact = MediaQuery.sizeOf(context).width < 760.0;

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
                  child: SingleChildScrollView(
                    padding: EdgeInsets.fromLTRB(
                      compact ? 16.0 : 24.0,
                      16.0,
                      compact ? 16.0 : 24.0,
                      32.0,
                    ),
                    child: Center(
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 1120.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            _EditorTopBar(
                              onBackTap: () => context.safePop(),
                              onDeleteTap: () => _confirmDelete(post),
                            ),
                            const SizedBox(height: 20.0),
                            _EditorHeroCard(
                              title: _model.titleController?.text
                                          .trim()
                                          .isNotEmpty ==
                                      true
                                  ? _model.titleController!.text.trim()
                                  : 'Novo conteúdo',
                              subtitle:
                                  'Revise o texto do post e confira como a capa local por tema entra no card e na leitura.',
                              status: _isSaving
                                  ? 'Salvando alterações...'
                                  : 'Edição em andamento',
                            ),
                            const SizedBox(height: 18.0),
                            Form(
                              key: _formKey,
                              child: compact
                                  ? Column(
                                      children: [
                                        _EditorFormCard(model: _model),
                                        const SizedBox(height: 16.0),
                                        _EditorPreviewCard(
                                          title: _model.titleController?.text ??
                                              '',
                                          summary:
                                              _model.body1Controller?.text ??
                                                  '',
                                        ),
                                      ],
                                    )
                                  : Row(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Expanded(
                                          flex: 7,
                                          child: _EditorFormCard(model: _model),
                                        ),
                                        const SizedBox(width: 18.0),
                                        Expanded(
                                          flex: 5,
                                          child: _EditorPreviewCard(
                                            title:
                                                _model.titleController?.text ??
                                                    '',
                                            summary:
                                                _model.body1Controller?.text ??
                                                    '',
                                          ),
                                        ),
                                      ],
                                    ),
                            ),
                            const SizedBox(height: 18.0),
                            _EditorFooterBar(
                              isSaving: _isSaving,
                              onCancelTap: () => context.safePop(),
                              onSaveTap: () => _savePost(post),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _seedControllers(PostContentRecord post) {
    if (_seededPath == post.reference.path) {
      return;
    }

    _seededPath = post.reference.path;
    _model.titleController ??= TextEditingController();
    _model.body1Controller ??= TextEditingController();
    _model.body2Controller ??= TextEditingController();

    _model.titleController!.text = post.title;
    _model.body1Controller!.text = post.body1;
    _model.body2Controller!.text = post.body2;
  }

  Future<void> _savePost(PostContentRecord post) async {
    if (!_formKey.currentState!.validate() || _isSaving) {
      return;
    }

    safeSetState(() => _isSaving = true);
    try {
      await post.reference.update(
        createPostContentRecordData(
          title: _model.titleController?.text.trim(),
          body1: _model.body1Controller?.text.trim(),
          body2: _model.body2Controller?.text.trim(),
          editTime: getCurrentTimestamp,
          personWhoEdited: currentEditorIdentity,
        ),
      );
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Conteúdo salvo com sucesso.')),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível salvar esse conteúdo agora.'),
          backgroundColor: Color(0xFFB3261E),
        ),
      );
    } finally {
      if (mounted) {
        safeSetState(() => _isSaving = false);
      }
    }
  }

  Future<void> _confirmDelete(PostContentRecord post) async {
    final shouldDelete = await showDialog<bool>(
          context: context,
          builder: (dialogContext) {
            return AlertDialog(
              title: const Text('Excluir conteúdo'),
              content: const Text(
                'Essa ação remove esse post do painel e do app. Deseja continuar?',
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.of(dialogContext).pop(false),
                  child: const Text('Cancelar'),
                ),
                FilledButton(
                  onPressed: () => Navigator.of(dialogContext).pop(true),
                  child: const Text('Excluir'),
                ),
              ],
            );
          },
        ) ??
        false;

    if (!shouldDelete) {
      return;
    }

    await post.reference.delete();
    if (!mounted) {
      return;
    }
    context.goNamed('a_adm_main');
  }
}

class _AdminLockedView extends StatelessWidget {
  const _AdminLockedView({required this.onLoginTap});

  final VoidCallback onLoginTap;

  @override
  Widget build(BuildContext context) {
    return _EditorMessageView(
      title: 'Acesso administrativo necessário',
      description:
          'Entre com uma conta autorizada para editar os conteúdos publicados no app.',
      actionLabel: 'Fazer login admin',
      onTap: onLoginTap,
    );
  }
}

class _EditorMessageView extends StatelessWidget {
  const _EditorMessageView({
    required this.title,
    required this.description,
    required this.actionLabel,
    required this.onTap,
  });

  final String title;
  final String description;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F3FB),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520.0),
          child: Container(
            margin: const EdgeInsets.all(24.0),
            padding: const EdgeInsets.all(28.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(32.0),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x120E0A1F),
                  blurRadius: 24.0,
                  offset: Offset(0.0, 14.0),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        fontFamily: 'Outfit',
                        color: const Color(0xFF2E2439),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 12.0),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF6A6178),
                        letterSpacing: 0.0,
                      ),
                ),
                const SizedBox(height: 18.0),
                FilledButton(
                  onPressed: onTap,
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFF6F93),
                    minimumSize: const Size.fromHeight(52.0),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20.0),
                    ),
                  ),
                  child: Text(actionLabel),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _EditorTopBar extends StatelessWidget {
  const _EditorTopBar({
    required this.onBackTap,
    required this.onDeleteTap,
  });

  final VoidCallback onBackTap;
  final VoidCallback onDeleteTap;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        OutlinedButton.icon(
          onPressed: onBackTap,
          style: OutlinedButton.styleFrom(
            foregroundColor: const Color(0xFF4A4358),
            side: const BorderSide(color: Color(0x1A4A4358)),
            padding:
                const EdgeInsets.symmetric(horizontal: 18.0, vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
          icon: const Icon(Icons.arrow_back_rounded, size: 18.0),
          label: const Text('Voltar'),
        ),
        const Spacer(),
        FilledButton.icon(
          onPressed: onDeleteTap,
          style: FilledButton.styleFrom(
            backgroundColor: const Color(0xFF2A2036),
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
          ),
          icon: const Icon(Icons.delete_outline_rounded, size: 18.0),
          label: const Text('Excluir'),
        ),
      ],
    );
  }
}

class _EditorHeroCard extends StatelessWidget {
  const _EditorHeroCard({
    required this.title,
    required this.subtitle,
    required this.status,
  });

  final String title;
  final String subtitle;
  final String status;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFFFF8FB0),
            Color(0xFFFF6F93),
            Color(0xFFCF4F89),
          ],
        ),
        borderRadius: BorderRadius.circular(34.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x22B63A74),
            blurRadius: 32.0,
            offset: Offset(0.0, 18.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.18),
              borderRadius: BorderRadius.circular(999.0),
            ),
            child: Text(
              status,
              style: FlutterFlowTheme.of(context).labelMedium.override(
                    fontFamily: 'Readex Pro',
                    color: Colors.white,
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            title,
            style: FlutterFlowTheme.of(context).headlineMedium.override(
                  fontFamily: 'Outfit',
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10.0),
          Text(
            subtitle,
            style: FlutterFlowTheme.of(context).bodyLarge.override(
                  fontFamily: 'Readex Pro',
                  color: Colors.white.withValues(alpha: 0.92),
                  letterSpacing: 0.0,
                ),
          ),
        ],
      ),
    );
  }
}

class _EditorFormCard extends StatelessWidget {
  const _EditorFormCard({required this.model});

  final AAdmEditPageModel model;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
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
          const _EditorAssetsNote(),
          const SizedBox(height: 16.0),
          _EditorField(
            label: 'Titulo',
            hint: 'Ex.: O que e o DIU de cobre?',
            controller: model.titleController!,
            focusNode: model.titleFocusNode!,
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Informe um titulo para o conteúdo.';
              }
              return null;
            },
          ),
          const SizedBox(height: 16.0),
          _EditorField(
            label: 'Texto principal',
            hint: 'Escreva o resumo ou explicação principal.',
            controller: model.body1Controller!,
            focusNode: model.body1FocusNode!,
            maxLines: 10,
          ),
          const SizedBox(height: 16.0),
          _EditorField(
            label: 'Texto complementar',
            hint: 'Use está area para aprofundar o conteúdo.',
            controller: model.body2Controller!,
            focusNode: model.body2FocusNode!,
            maxLines: 12,
          ),
        ],
      ),
    );
  }
}

class _EditorAssetsNote extends StatelessWidget {
  const _EditorAssetsNote();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F3FA),
        borderRadius: BorderRadius.circular(24.0),
        border: Border.all(color: const Color(0xFFE7DFF1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Capas dos cards',
            style: FlutterFlowTheme.of(context).titleSmall.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF30263C),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 8.0),
          Text(
            'As imagens dos cards e da leitura são definidas localmente no app por título e tema. Nesta tela, o admin edita apenas os textos do conteúdo.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF6A6178),
                  letterSpacing: 0.0,
                  lineHeight: 1.45,
                ),
          ),
        ],
      ),
    );
  }
}

class _EditorField extends StatelessWidget {
  const _EditorField({
    required this.label,
    required this.hint,
    required this.controller,
    required this.focusNode,
    this.validator,
    this.maxLines = 1,
  });

  final String label;
  final String hint;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String? Function(String?)? validator;
  final int maxLines;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: FlutterFlowTheme.of(context).titleSmall.override(
                fontFamily: 'Readex Pro',
                color: const Color(0xFF30263C),
                letterSpacing: 0.0,
                fontWeight: FontWeight.w700,
              ),
        ),
        const SizedBox(height: 10.0),
        TextFormField(
          controller: controller,
          focusNode: focusNode,
          minLines: maxLines == 1 ? 1 : maxLines,
          maxLines: maxLines == 1 ? 1 : maxLines + 2,
          validator: validator,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: const Color(0xFFF8F3FA),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24.0),
              borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24.0),
              borderSide: const BorderSide(color: Color(0xFFE7DFF1)),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24.0),
              borderSide:
                  const BorderSide(color: Color(0xFFFF6F93), width: 1.4),
            ),
            contentPadding: const EdgeInsets.all(18.0),
          ),
        ),
      ],
    );
  }
}

class _EditorPreviewCard extends StatelessWidget {
  const _EditorPreviewCard({
    required this.title,
    required this.summary,
  });

  final String title;
  final String summary;

  @override
  Widget build(BuildContext context) {
    final safeTitle = title.trim().isEmpty ? 'Novo conteúdo' : title.trim();
    final safeSummary = summary.trim().isEmpty
        ? 'O resumo principal vai aparecer aqui para facilitar a revisão visual antes de publicar.'
        : summary.trim();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20.0),
      decoration: BoxDecoration(
        color: const Color(0xFF22192F),
        borderRadius: BorderRadius.circular(32.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x180E0A1F),
            blurRadius: 24.0,
            offset: Offset(0.0, 14.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Preview',
            style: FlutterFlowTheme.of(context).labelLarge.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFFFFA9C1),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w600,
                ),
          ),
          const SizedBox(height: 14.0),
          ClipRRect(
            borderRadius: BorderRadius.circular(26.0),
            child: DiuSmartImage(
              seed: safeTitle,
              imageUrl: null,
              width: double.infinity,
              height: 220.0,
              fit: BoxFit.cover,
              preferLocalWhenAvailable: true,
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            safeTitle,
            style: FlutterFlowTheme.of(context).headlineSmall.override(
                  fontFamily: 'Outfit',
                  color: Colors.white,
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 10.0),
          Text(
            safeSummary,
            maxLines: 5,
            overflow: TextOverflow.ellipsis,
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: Colors.white.withValues(alpha: 0.84),
                  letterSpacing: 0.0,
                  lineHeight: 1.5,
                ),
          ),
          const SizedBox(height: 16.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16.0),
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.08),
              borderRadius: BorderRadius.circular(24.0),
              border: Border.all(color: Colors.white.withValues(alpha: 0.08)),
            ),
            child: Text(
              'As imagens deste conteúdo são gerenciadas localmente pelo app e seguem o tema do título. Aqui no admin você revisa somente texto e estrutura da leitura.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: Colors.white.withValues(alpha: 0.82),
                    letterSpacing: 0.0,
                    lineHeight: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorFooterBar extends StatelessWidget {
  const _EditorFooterBar({
    required this.isSaving,
    required this.onCancelTap,
    required this.onSaveTap,
  });

  final bool isSaving;
  final VoidCallback onCancelTap;
  final Future<void> Function() onSaveTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(28.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 18.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: OutlinedButton(
              onPressed: isSaving ? null : onCancelTap,
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                side: const BorderSide(color: Color(0x1A4A4358)),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              child: const Text('Cancelar'),
            ),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: FilledButton.icon(
              onPressed: isSaving ? null : onSaveTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF6F93),
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              icon: isSaving
                  ? const SizedBox(
                      width: 18.0,
                      height: 18.0,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: Colors.white,
                      ),
                    )
                  : const Icon(Icons.save_rounded, size: 18.0),
              label: Text(isSaving ? 'Salvando...' : 'Salvar alterações'),
            ),
          ),
        ],
      ),
    );
  }
}
