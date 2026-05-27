import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/components/colica/colica_widget.dart';
import '/components/emocional/emocional_widget.dart';
import '/components/geral_sintoma/geral_sintoma_widget.dart';
import '/components/hub_page_widgets.dart';
import '/components/malestar/malestar_widget.dart';
import '/components/sangramento/sangramento_widget.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'z_side_sintomas_model.dart';
export 'z_side_sintomas_model.dart';

class ZSideSintomasWidget extends StatefulWidget {
  const ZSideSintomasWidget({super.key});

  @override
  State<ZSideSintomasWidget> createState() => _ZSideSintomasWidgetState();
}

class _ZSideSintomasWidgetState extends State<ZSideSintomasWidget> {
  late ZSideSintomasModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ZSideSintomasModel());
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
        title: 'Sintomas',
        subtitle:
            'Registre cólicas, humor, mal-estar e sangramentos para entender como o DIU e o ciclo estão se comportando ao longo do tempo.',
        currentTab: DiuPremiumDockTab.symptoms,
        heroIcon: Icons.favorite_rounded,
        heroChips: const [
          'Como você está hoje',
          'Sinais do DIU',
          'Histórico em ordem',
        ],
        children: [
          if (userRef != null) _InsightsSection(userRef: userRef),
          if (userRef == null)
            DiuHubSectionCard(
              title: 'Entre para acessar seus sintomas',
              subtitle:
                  'Os registros de sintomas ficam vinculados à sua conta para montar histórico, contexto do ciclo e sinais importantes do DIU.',
              actionLabel: 'Abrir login',
              onActionTap: () => context.pushNamed('b_homepageCredencials'),
              child: const DiuHubEmptyState(
                message:
                    'Faça login para registrar sintomas, acompanhar o histórico e entender melhor como seu DIU e seu ciclo estão se comportando.',
              ),
            ),
          if (userRef != null)
            DiuHubSectionCard(
              title: 'Registro geral de sintomas',
              subtitle: 'Sintomas do dia a dia com intensidade e observações.',
              actionLabel: 'Novo sintoma',
              onActionTap: () => _openSheet(const GeralSintomaWidget()),
              child: StreamBuilder<List<SintomaRecord>>(
                stream: querySintomaRecord(
                  queryBuilder: (record) => record.where(
                    'sintomaUserReference',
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
                          'Nenhum sintoma geral foi registrado ainda. Toque em "Novo sintoma" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.sintoma.isNotEmpty
                                ? item.sintoma
                                : 'Sintoma sem titulo',
                            lines: [
                              DiuHubLine(
                                label: 'Intensidade',
                                value: _fallback(item.intensidade),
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
              title: 'Cólicas',
              subtitle: 'Acompanhe intensidade, localização e observações.',
              actionLabel: 'Nova colica',
              onActionTap: () => _openSheet(const ColicaWidget()),
              child: StreamBuilder<List<ColicaRecord>>(
                stream: queryColicaRecord(
                  queryBuilder: (record) => record.where(
                    'colicaUserReference',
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
                          'Nenhuma cólica foi registrada ainda. Toque em "Nova cólica" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.hasLocalizacao()
                                ? 'Cólica em ${item.localizacao}'
                                : 'Cólica registrada',
                            lines: [
                              DiuHubLine(
                                label: 'Intensidade',
                                value: _fallback(item.intensidade),
                              ),
                              DiuHubLine(
                                label: 'Localizacao',
                                value: _fallback(item.localizacao),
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
              title: 'Emocional',
              subtitle: 'Registros de humor e como você estava se sentindo.',
              actionLabel: 'Novo registro',
              onActionTap: () => _openSheet(const EmocionalWidget()),
              child: StreamBuilder<List<EmotionalRecord>>(
                stream: queryEmotionalRecord(
                  queryBuilder: (record) => record.where(
                    'emotionalUserReference',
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
                          'Nenhum registro emocional foi salvo ainda. Toque em "Novo registro" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.feeling.isNotEmpty
                                ? item.feeling
                                : 'Humor registrado',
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
          if (userRef != null)
            DiuHubSectionCard(
              title: 'Mal-estar',
              subtitle:
                  'Náusea, tontura e outros desconfortos em um histórico único.',
              actionLabel: 'Novo mal-estar',
              onActionTap: () => _openSheet(const MalestarWidget()),
              child: StreamBuilder<List<MalEstarRecord>>(
                stream: queryMalEstarRecord(
                  queryBuilder: (record) => record.where(
                    'malEstarUserReference',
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
                          'Nenhum episódio de mal-estar foi salvo ainda. Toque em "Novo mal-estar" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.tipo.isNotEmpty
                                ? item.tipo
                                : 'Mal-estar registrado',
                            lines: [
                              DiuHubLine(
                                label: 'Intensidade',
                                value: _fallback(item.intensidade),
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
              title: 'Sangramento',
              subtitle:
                  'Controle intensidade, duração e observações dos episódios.',
              actionLabel: 'Novo sangramento',
              onActionTap: () => _openSheet(const SangramentoWidget()),
              child: StreamBuilder<List<SangramentoRecord>>(
                stream: querySangramentoRecord(
                  queryBuilder: (record) => record.where(
                    'sangrUserReference',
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
                          'Nenhum sangramento foi registrado ainda. Toque em "Novo sangramento" para começar.',
                    );
                  }

                  return Column(
                    children: items
                        .map(
                          (item) => DiuHubRecordTile(
                            title: item.intensidade.isNotEmpty
                                ? 'Sangramento ${item.intensidade.toLowerCase()}'
                                : 'Sangramento registrado',
                            lines: [
                              DiuHubLine(
                                label: 'Intensidade',
                                value: _fallback(item.intensidade),
                              ),
                              DiuHubLine(
                                label: 'Duracao',
                                value: item.hasDuracao()
                                    ? '${item.duracao} dia(s)'
                                    : 'Não informado',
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
          content: Text('Entre na sua conta para registrar sintomas.'),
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
      return 'Não informado';
    }
    return value;
  }
}

// ---------------------------------------------------------------------------
// Insights section — fetches all 5 streams independently and passes them
// down to _InsightsCard once every stream has data.
// ---------------------------------------------------------------------------

class _InsightsSection extends StatelessWidget {
  const _InsightsSection({required this.userRef});

  final DocumentReference userRef;

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<ColicaRecord>>(
      stream: queryColicaRecord(
        queryBuilder: (q) =>
            q.where('colicaUserReference', arrayContains: userRef),
      ),
      builder: (context, colicaSnap) {
        return StreamBuilder<List<SangramentoRecord>>(
          stream: querySangramentoRecord(
            queryBuilder: (q) =>
                q.where('sangrUserReference', arrayContains: userRef),
          ),
          builder: (context, sangrSnap) {
            return StreamBuilder<List<SintomaRecord>>(
              stream: querySintomaRecord(
                queryBuilder: (q) =>
                    q.where('sintomaUserReference', arrayContains: userRef),
              ),
              builder: (context, sintomaSnap) {
                return StreamBuilder<List<EmotionalRecord>>(
                  stream: queryEmotionalRecord(
                    queryBuilder: (q) =>
                        q.where('emotionalUserReference', arrayContains: userRef),
                  ),
                  builder: (context, emocionalSnap) {
                    return StreamBuilder<List<MalEstarRecord>>(
                      stream: queryMalEstarRecord(
                        queryBuilder: (q) => q.where(
                          'malEstarUserReference',
                          arrayContains: userRef,
                        ),
                      ),
                      builder: (context, malEstarSnap) {
                        // Show nothing while any stream is loading
                        if (!colicaSnap.hasData ||
                            !sangrSnap.hasData ||
                            !sintomaSnap.hasData ||
                            !emocionalSnap.hasData ||
                            !malEstarSnap.hasData) {
                          return const SizedBox.shrink();
                        }

                        return _InsightsCard(
                          colicaRecords: colicaSnap.data!,
                          sangramentoRecords: sangrSnap.data!,
                          sintomaRecords: sintomaSnap.data!,
                          emocionalRecords: emocionalSnap.data!,
                          malEstarRecords: malEstarSnap.data!,
                        );
                      },
                    );
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}

// ---------------------------------------------------------------------------
// _InsightsCard — stateless card that computes and renders symptom insights.
// ---------------------------------------------------------------------------

class _InsightsCard extends StatelessWidget {
  const _InsightsCard({
    required this.colicaRecords,
    required this.sangramentoRecords,
    required this.sintomaRecords,
    required this.emocionalRecords,
    required this.malEstarRecords,
  });

  final List<ColicaRecord> colicaRecords;
  final List<SangramentoRecord> sangramentoRecords;
  final List<SintomaRecord> sintomaRecords;
  final List<EmotionalRecord> emocionalRecords;
  final List<MalEstarRecord> malEstarRecords;

  static const _pink = Color(0xFFC8347D);
  static const _border = Color(0xFFEADEF5);
  static const _gradientStart = Color(0xFFFFF0F6);
  static const _gradientEnd = Color(0xFFF8F0FB);
  static const _textDark = Color(0xFF3D1A47);
  static const _textSoft = Color(0xFF9E7BAF);

  // Returns true if [date] falls within the last [days] days from now.
  static bool _isWithin(DateTime? date, int days) {
    if (date == null) return false;
    final cutoff = DateTime.now().subtract(Duration(days: days));
    return date.isAfter(cutoff);
  }

  @override
  Widget build(BuildContext context) {
    // Count each category within 90 days
    final int countColica =
        colicaRecords.where((r) => _isWithin(r.data, 90)).length;
    final int countSangr =
        sangramentoRecords.where((r) => _isWithin(r.data, 90)).length;
    final int countSintoma =
        sintomaRecords.where((r) => _isWithin(r.data, 90)).length;
    final int countEmocional =
        emocionalRecords.where((r) => _isWithin(r.data, 90)).length;
    final int countMalEstar =
        malEstarRecords.where((r) => _isWithin(r.data, 90)).length;

    final int total =
        countColica + countSangr + countSintoma + countEmocional + countMalEstar;

    // Determine most frequent category
    final Map<String, int> counts = {
      'Cólica': countColica,
      'Sangramento': countSangr,
      'Outros sintomas': countSintoma,
      'Humor / Emocional': countEmocional,
      'Mal-estar': countMalEstar,
    };
    String? mostFrequent;
    int maxCount = 0;
    counts.forEach((label, n) {
      if (n > maxCount) {
        maxCount = n;
        mostFrequent = label;
      }
    });

    // Suppress "most frequent" label when all counts are zero
    if (maxCount == 0) mostFrequent = null;

    // Insight message
    final String message = total == 0
        ? 'Nenhum sintoma registrado ainda. Comece a registrar para ver seus padrões.'
        : total >= 3
            ? 'Você fez $total registros nos últimos 3 meses. Continue registrando para ver correlações com seu ciclo.'
            : 'Você tem $total registro${total == 1 ? '' : 's'} recente${total == 1 ? '' : 's'}. Continue para construir seu histórico.';

    final bool isEmpty = total == 0;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [_gradientStart, _gradientEnd],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        color: Colors.white.withAlpha(230),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: _border, width: 1.2),
        boxShadow: [
          BoxShadow(
            color: _pink.withAlpha(18),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header ────────────────────────────────────────────────────
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: _pink.withAlpha(24),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: const Icon(
                    Icons.insights_rounded,
                    color: _pink,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 10),
                const Text(
                  'Insights de sintomas',
                  style: TextStyle(
                    fontFamily: 'Readex Pro',
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                    color: _textDark,
                    letterSpacing: 0.1,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 4),

            const Text(
              'Seus padrões de sintomas',
              style: TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 12,
                color: _textSoft,
              ),
            ),

            const SizedBox(height: 14),

            // ── Divider ───────────────────────────────────────────────────
            Container(height: 1, color: _border),

            const SizedBox(height: 14),

            // ── Stat rows ─────────────────────────────────────────────────
            _StatRow(
              icon: Icons.bar_chart_rounded,
              label: 'Registros nos últimos 90 dias',
              value: '$total',
            ),

            if (mostFrequent != null) ...[
              const SizedBox(height: 10),
              _StatRow(
                icon: Icons.flag_rounded,
                label: 'Sintoma mais frequente',
                value: mostFrequent!,
              ),
            ],

            if (!isEmpty) ...[
              const SizedBox(height: 16),
              // ── Bar chart ───────────────────────────────────────────────
              Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.7),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: _border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Distribuição por categoria',
                      style: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 11.5,
                        fontWeight: FontWeight.w700,
                        color: _textSoft,
                        letterSpacing: 0.2,
                      ),
                    ),
                    const SizedBox(height: 12),
                    _CategoryBar(label: 'Cólica',     count: countColica,    max: maxCount, color: const Color(0xFFFF6F93)),
                    _CategoryBar(label: 'Sangramento', count: countSangr,    max: maxCount, color: const Color(0xFFE04393)),
                    _CategoryBar(label: 'Humor',       count: countEmocional, max: maxCount, color: const Color(0xFF9B6BE4)),
                    _CategoryBar(label: 'Mal-estar',   count: countMalEstar, max: maxCount, color: const Color(0xFF5BAED6)),
                    _CategoryBar(label: 'Outros',      count: countSintoma,  max: maxCount, color: const Color(0xFF4CAF7A)),
                  ],
                ),
              ),
            ],

            const SizedBox(height: 14),

            // ── Insight message ───────────────────────────────────────────
            Container(
              padding:
                  const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: isEmpty
                    ? const Color(0xFFF3EBF8)
                    : _pink.withAlpha(18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    isEmpty
                        ? Icons.info_outline_rounded
                        : Icons.auto_awesome_rounded,
                    color: isEmpty ? _textSoft : _pink,
                    size: 16,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      message,
                      style: TextStyle(
                        fontFamily: 'Readex Pro',
                        fontSize: 12.5,
                        color: isEmpty ? _textSoft : _textDark,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// _StatRow — a single icon + label + value row inside the insights card.
// ---------------------------------------------------------------------------

class _StatRow extends StatelessWidget {
  const _StatRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  static const _pink = Color(0xFFC8347D);
  static const _textDark = Color(0xFF3D1A47);
  static const _textSoft = Color(0xFF9E7BAF);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, color: _pink, size: 16),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontFamily: 'Readex Pro',
              fontSize: 12,
              color: _textSoft,
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(
          value,
          style: const TextStyle(
            fontFamily: 'Readex Pro',
            fontSize: 13,
            fontWeight: FontWeight.w600,
            color: _textDark,
          ),
        ),
      ],
    );
  }
}

class _CategoryBar extends StatelessWidget {
  const _CategoryBar({
    required this.label,
    required this.count,
    required this.max,
    required this.color,
  });

  final String label;
  final int count;
  final int max;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final fraction = max == 0 ? 0.0 : count / max;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        children: [
          SizedBox(
            width: 82,
            child: Text(
              label,
              style: const TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                color: Color(0xFF6B5E80),
              ),
            ),
          ),
          Expanded(
            child: ClipRRect(
              borderRadius: BorderRadius.circular(999),
              child: Stack(
                children: [
                  Container(
                    height: 10,
                    color: const Color(0xFFEDE8F5),
                  ),
                  FractionallySizedBox(
                    widthFactor: fraction.clamp(0.0, 1.0),
                    child: Container(
                      height: 10,
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: BorderRadius.circular(999),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          SizedBox(
            width: 22,
            child: Text(
              '$count',
              textAlign: TextAlign.end,
              style: TextStyle(
                fontFamily: 'Readex Pro',
                fontSize: 11.5,
                fontWeight: FontWeight.w700,
                color: count > 0 ? color : const Color(0xFFBBB0CC),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
