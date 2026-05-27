import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/exame_geral/exame_geral_widget.dart';
import '/components/exame_preventivo/exame_preventivo_widget.dart';
import '/components/exame_transvaginal/exame_transvaginal_widget.dart';
import '/components/hub_page_widgets.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_exames_model.dart';
export 'z_side_exames_model.dart';

class ZSideExamesWidget extends StatefulWidget {
  const ZSideExamesWidget({super.key});

  @override
  State<ZSideExamesWidget> createState() => _ZSideExamesWidgetState();
}

class _ZSideExamesWidgetState extends State<ZSideExamesWidget> {
  late ZSideExamesModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideExamesModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final userRef = currentUserReference;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: DiuHubPageScaffold(
        title: 'Exames',
        subtitle:
            'Acompanhe exames ligados ao uso do DIU e à saúde ginecológica em uma linha do tempo clara, feita para consulta rápida.',
        currentTab: DiuPremiumDockTab.exams,
        heroIcon: Icons.assignment_rounded,
        heroChips: const [
          'Linha do tempo clínica',
          'Preventivo e ultrassom',
          'Tudo no mesmo painel',
        ],
        children: [
          if (userRef == null)
            DiuHubSectionCard(
              title: 'Entre para acessar seus exames',
              subtitle:
                  'Os registros de exames ficam vinculados à conta da usuária para manter histórico, previsões e acompanhamento organizados.',
              actionLabel: 'Abrir login',
              onActionTap: () => context.pushNamed('b_homepageCredencials'),
              child: const DiuHubEmptyState(
                message:
                    'Faça login para registrar novos exames, ver seu histórico e acompanhar preventivo e transvaginal no mesmo lugar.',
              ),
            ),
          if (userRef != null)
            DiuHubSectionCard(
              title: 'Outros exames',
              subtitle: 'Exames gerais com tipo, local e observações.',
              actionLabel: 'Novo exame',
              onActionTap: () => _openSheet(const ExameGeralWidget()),
              child: StreamBuilder<List<ExameRecord>>(
                stream: queryExameRecord(
                  queryBuilder: (record) => record.where(
                    'exameUserReference',
                    arrayContains: userRef,
                  ),
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const DiuHubLoadingState();
                  }

                  final items = [...snapshot.data!]..sort(_sortByDateDesc);
                  if (items.isEmpty) {
                    return const DiuHubEmptyState(
                      message:
                          'Nenhum exame geral foi registrado ainda. Toque em "Novo exame" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.tipo.isNotEmpty
                                ? item.tipo
                                : 'Exame registrado',
                            lines: [
                              DiuHubLine(
                                label: 'Local',
                                value: _fallback(item.local),
                              ),
                              DiuHubLine(
                                label: 'Data',
                                value: _formatDate(context, item.data),
                              ),
                            ],
                            note: item.comment,
                            onDeleteTap: () => item.reference.delete(),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          if (userRef != null)
            DiuHubSectionCard(
              title: 'Preventivo',
              subtitle: 'Registros do preventivo (Papanicolau) — Papanicolau.',
              actionLabel: 'Novo preventivo',
              onActionTap: () => _openSheet(const ExamePreventivoWidget()),
              child: StreamBuilder<List<PremadeExamRecord>>(
                stream: queryPremadeExamRecord(
                  queryBuilder: (record) => record.where(
                    'otherExamUserReference',
                    arrayContains: userRef,
                  ),
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const DiuHubLoadingState();
                  }

                  final items = snapshot.data!
                      .where((item) => item.title == 'Preventivo (Papanicolau)')
                      .toList()
                    ..sort(_sortByDateDesc);

                  if (items.isEmpty) {
                    return const DiuHubEmptyState(
                      message:
                          'Nenhum preventivo foi registrado ainda. Toque em "Novo preventivo" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.title.isNotEmpty
                                ? item.title
                                : 'Preventivo registrado',
                            lines: [
                              DiuHubLine(
                                label: 'Local',
                                value: _fallback(item.local),
                              ),
                              DiuHubLine(
                                label: 'Data',
                                value: _formatDate(context, item.data),
                              ),
                            ],
                            note: item.comment,
                            onDeleteTap: () => item.reference.delete(),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
          if (userRef != null)
            DiuHubSectionCard(
              title: 'Transvaginal',
              subtitle: 'Consultas e histórico desse exame específico.',
              actionLabel: 'Novo transvaginal',
              onActionTap: () => _openSheet(const ExameTransvaginalWidget()),
              child: StreamBuilder<List<PremadeExamRecord>>(
                stream: queryPremadeExamRecord(
                  queryBuilder: (record) => record.where(
                    'otherExamUserReference',
                    arrayContains: userRef,
                  ),
                ),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const DiuHubLoadingState();
                  }

                  final items = snapshot.data!
                      .where((item) => item.title == 'Transvaginal')
                      .toList()
                    ..sort(_sortByDateDesc);

                  if (items.isEmpty) {
                    return const DiuHubEmptyState(
                      message:
                          'Nenhum exame transvaginal foi registrado ainda. Toque em "Novo transvaginal" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.title.isNotEmpty
                                ? item.title
                                : 'Transvaginal registrado',
                            lines: [
                              DiuHubLine(
                                label: 'Local',
                                value: _fallback(item.local),
                              ),
                              DiuHubLine(
                                label: 'Data',
                                value: _formatDate(context, item.data),
                              ),
                            ],
                            note: item.comment,
                            onDeleteTap: () => item.reference.delete(),
                          ),
                        )
                        .toList(),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _openSheet(Widget child) async {
    if (currentUserReference == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Entre na sua conta para registrar exames.'),
        ),
      );
      context.pushNamed('b_homepageCredencials');
      return;
    }

    await showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return FractionallySizedBox(
          heightFactor: 0.95,
          child: child,
        );
      },
    );
  }

  static int _sortByDateDesc(dynamic a, dynamic b) {
    final DateTime? dateA = a.data as DateTime?;
    final DateTime? dateB = b.data as DateTime?;

    if (dateA == null && dateB == null) {
      return 0;
    }
    if (dateA == null) {
      return 1;
    }
    if (dateB == null) {
      return -1;
    }
    return dateB.compareTo(dateA);
  }

  static String _formatDate(BuildContext context, DateTime? date) {
    if (date == null) {
      return 'Não informada';
    }

    return dateTimeFormat(
      "d/M/y",
      date,
      locale: safeLocaleCode(context),
    );
  }

  static String _fallback(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Nao informado';
    }
    return value;
  }
}
