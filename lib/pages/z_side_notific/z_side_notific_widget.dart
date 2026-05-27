import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/autoexame/autoexame_widget.dart';
import '/components/consulta/consulta_widget.dart';
import '/components/hub_page_widgets.dart';
import '/components/notific_geral/notific_geral_widget.dart';
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_notific_model.dart';
export 'z_side_notific_model.dart';

class ZSideNotificWidget extends StatefulWidget {
  const ZSideNotificWidget({super.key});

  @override
  State<ZSideNotificWidget> createState() => _ZSideNotificWidgetState();
}

class _ZSideNotificWidgetState extends State<ZSideNotificWidget> {
  late ZSideNotificModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideNotificModel());
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: DiuHubPageScaffold(
        title: 'Notificacoes e lembretes',
        subtitle:
            'Centralize avisos gerais, lembretes de autoexame e consultas em uma área clara e fácil de revisar.',
        heroIcon: Icons.notifications_active_rounded,
        heroChips: const [
          'Lembretes do app',
          'Histórico centralizado',
          'Acesso rapido',
        ],
        children: [
          // ── Ciclo automático ─────────────────────────────────────────────
          if (currentUserReference != null)
            StreamBuilder<List<UserMainInformationsRecord>>(
              stream: queryUserMainInformationsRecord(
                queryBuilder: (q) => q.where(
                  'referenciaUsuario',
                  arrayContains: currentUserReference,
                ),
                singleRecord: true,
              ),
              builder: (context, snap) {
                if (!snap.hasData || snap.data!.isEmpty) {
                  return const SizedBox.shrink();
                }
                final info = snap.data!.first;
                final nextPeriod = functions.calcularProximaMenstruacao(
                  info.dataUltimaMenstruacao,
                  info.qtdDiasCiclo,
                  info.historicoMenstruacoes,
                );
                final fertile = functions.calcularPeriodoFertil(
                  info.dataUltimaMenstruacao,
                  info.qtdDiasCiclo,
                  info.historicoMenstruacoes,
                );
                final ovulation = functions.calcularOvulacaoProvavel(
                  info.dataUltimaMenstruacao,
                  info.qtdDiasCiclo,
                  info.historicoMenstruacoes,
                );
                final removal = info.dataPrevistaRemocao;

                final events = <_CycleEvent>[];
                final now = DateTime.now();

                if (nextPeriod != null) {
                  final days = nextPeriod.difference(now).inDays;
                  events.add(_CycleEvent(
                    icon: Icons.water_drop_rounded,
                    color: const Color(0xFFFF6F93),
                    label: 'Próxima menstruação',
                    detail: days <= 0
                        ? 'Hoje ou atrasada'
                        : 'Em $days dia${days == 1 ? '' : 's'} · ${_fmtDate(nextPeriod)}',
                  ));
                }
                if (fertile != null) {
                  final days = fertile.start.difference(now).inDays;
                  events.add(_CycleEvent(
                    icon: Icons.favorite_rounded,
                    color: const Color(0xFF4CAF7A),
                    label: 'Início do período fértil',
                    detail: days <= 0
                        ? 'Em andamento'
                        : 'Em $days dia${days == 1 ? '' : 's'} · ${_fmtDate(fertile.start)}',
                  ));
                }
                if (ovulation != null) {
                  final days = ovulation.difference(now).inDays;
                  events.add(_CycleEvent(
                    icon: Icons.auto_awesome_rounded,
                    color: const Color(0xFF9B6BE4),
                    label: 'Ovulação estimada',
                    detail: days < 0
                        ? 'Passou'
                        : 'Em $days dia${days == 1 ? '' : 's'} · ${_fmtDate(ovulation)}',
                  ));
                }
                if (removal != null) {
                  final days = removal.difference(now).inDays;
                  if (days >= 0) {
                    events.add(_CycleEvent(
                      icon: Icons.health_and_safety_rounded,
                      color: const Color(0xFFE88B3A),
                      label: 'Remoção prevista do DIU',
                      detail: 'Em $days dia${days == 1 ? '' : 's'} · ${_fmtDate(removal)}',
                      isWarning: days <= 90,
                    ));
                  }
                }

                if (events.isEmpty) return const SizedBox.shrink();

                return Container(
                  margin: const EdgeInsets.only(bottom: 14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x100E0A1F),
                        blurRadius: 20,
                        offset: Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: const Color(0xFFFFEEF4),
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(
                                Icons.event_rounded,
                                color: Color(0xFFFF6F93),
                                size: 18,
                              ),
                            ),
                            const SizedBox(width: 10),
                            const Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'Previsões do seu ciclo',
                                    style: TextStyle(
                                      fontFamily: 'Outfit',
                                      fontSize: 17,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFF1A1427),
                                      letterSpacing: -0.3,
                                    ),
                                  ),
                                  Text(
                                    'Calculadas automaticamente pelo app',
                                    style: TextStyle(
                                      fontFamily: 'Readex Pro',
                                      fontSize: 12,
                                      color: Color(0xFF9B90AD),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 16),
                        ...events.map((e) => _CycleEventTile(event: e)),
                      ],
                    ),
                  ),
                );
              },
            ),
          DiuHubSectionCard(
            title: 'Lembretes gerais',
            subtitle:
                'Avisos cadastrados manualmente para o seu acompanhamento.',
            actionLabel: 'Novo lembrete',
            onActionTap: () => _openSheet(const NotificGeralWidget()),
            child: StreamBuilder<List<NotificationRecord>>(
              stream: queryNotificationRecord(
                queryBuilder: (record) => record.where(
                  'notificUserReference',
                  arrayContains: currentUserReference,
                ),
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const DiuHubLoadingState();
                }

                final items = [...snapshot.data!]..sort(_sortByDateDesc);
                if (items.isEmpty) {
                  return const DiuHubEmptyState(
                    message: 'Nenhum lembrete geral foi salvo ainda. Toque em "Novo lembrete" para criar um.',
                  );
                }

                return Column(
                  children: items
                      .map(
                        (item) => DiuHubRecordTile(
                          title: item.title.isNotEmpty
                              ? item.title
                              : 'Lembrete sem titulo',
                          lines: [
                            DiuHubLine(
                              label: 'Data',
                              value: _formatDateTime(context, item.data),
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
          DiuHubSectionCard(
            title: 'Autoexame',
            subtitle: 'Histórico de autoexames e observacoes relacionadas.',
            actionLabel: 'Novo autoexame',
            onActionTap: () => _openSheet(const AutoexameWidget()),
            child: StreamBuilder<List<AutoexameRecord>>(
              stream: queryAutoexameRecord(
                queryBuilder: (record) => record.where(
                  'autoexameUserReference',
                  arrayContains: currentUserReference,
                ),
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const DiuHubLoadingState();
                }

                final items = [...snapshot.data!]..sort(_sortByDateDesc);
                if (items.isEmpty) {
                  return const DiuHubEmptyState(
                    message: 'Nenhum autoexame foi registrado ainda. Toque em "Novo autoexame" para começar.',
                  );
                }

                return Column(
                  children: items
                      .map(
                        (item) => DiuHubRecordTile(
                          title: item.title.isNotEmpty
                              ? item.title
                              : 'Autoexame registrado',
                          lines: [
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
          DiuHubSectionCard(
            title: 'Consultas',
            subtitle: 'Compromissos e retornos salvos no seu acompanhamento.',
            actionLabel: 'Nova consulta',
            onActionTap: () => _openSheet(const ConsultaWidget()),
            child: StreamBuilder<List<ConsultaRecord>>(
              stream: queryConsultaRecord(
                queryBuilder: (record) => record.where(
                  'consultaUserReference',
                  arrayContains: currentUserReference,
                ),
              ),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const DiuHubLoadingState();
                }

                final items = [...snapshot.data!]..sort(_sortByDateDesc);
                if (items.isEmpty) {
                  return const DiuHubEmptyState(
                    message: 'Nenhuma consulta foi registrada ainda. Toque em "Nova consulta" para adicionar.',
                  );
                }

                return Column(
                  children: items
                      .map(
                        (item) => DiuHubRecordTile(
                          title: item.title.isNotEmpty
                              ? item.title
                              : 'Consulta registrada',
                          lines: [
                            DiuHubLine(
                              label: 'Data',
                              value: _formatDateTime(context, item.data),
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

  static String _formatDateTime(BuildContext context, DateTime? date) {
    if (date == null) {
      return 'Não informada';
    }

    return dateTimeFormat(
      "d/M/y H:mm",
      date,
      locale: safeLocaleCode(context),
    );
  }

  static String _fmtDate(DateTime d) =>
      '${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year}';
}

class _CycleEvent {
  const _CycleEvent({
    required this.icon,
    required this.color,
    required this.label,
    required this.detail,
    this.isWarning = false,
  });
  final IconData icon;
  final Color color;
  final String label;
  final String detail;
  final bool isWarning;
}

class _CycleEventTile extends StatelessWidget {
  const _CycleEventTile({required this.event});
  final _CycleEvent event;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
      decoration: BoxDecoration(
        color: event.isWarning
            ? const Color(0xFFFFF4EC)
            : const Color(0xFFF8F4FF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: event.isWarning
              ? const Color(0xFFFFD9B0)
              : const Color(0xFFEDE8F5),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: event.color.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(event.icon, color: event.color, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  event.label,
                  style: const TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFF1A1427),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  event.detail,
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 12,
                    color: event.isWarning
                        ? const Color(0xFFB85A00)
                        : const Color(0xFF7B6E90),
                  ),
                ),
              ],
            ),
          ),
          if (event.isWarning)
            const Icon(Icons.warning_amber_rounded,
                color: Color(0xFFE88B3A), size: 18),
        ],
      ),
    );
  }
}
