import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'edit_diu_model.dart';
export 'edit_diu_model.dart';

class EditDiuWidget extends StatefulWidget {
  const EditDiuWidget({super.key});

  @override
  State<EditDiuWidget> createState() => _EditDiuWidgetState();
}

class _EditDiuWidgetState extends State<EditDiuWidget> {
  late EditDiuModel _model;

  void _showMessage(String message, {bool error = false}) {
    if (!mounted) {
      return;
    }

    final messenger = ScaffoldMessenger.maybeOf(context);
    messenger
      ?..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text(message),
          backgroundColor: error ? const Color(0xFFB3261E) : null,
        ),
      );
  }

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EditDiuModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
  }

  @override
  void dispose() {
    _model.maybeDispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (currentUserReference == null) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24.0),
        decoration: BoxDecoration(
          color: const Color(0xFFFFF7FB),
          borderRadius: BorderRadius.circular(28.0),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Entre para editar as informações do DIU',
              style: FlutterFlowTheme.of(context).titleLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF452738),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
            ),
            const SizedBox(height: 10.0),
            Text(
              'Seu login precisa estar ativo para abrir o histórico do DIU, do ciclo e dos registros menstruais.',
              style: FlutterFlowTheme.of(context).bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF715768),
                    letterSpacing: 0.0,
                    lineHeight: 1.45,
                  ),
            ),
            const SizedBox(height: 18.0),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: () => context.goNamed('b_homepageCredencials'),
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFC8347D),
                  minimumSize: const Size.fromHeight(54.0),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                child: const Text('Entrar agora'),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF7FB),
        borderRadius: BorderRadius.circular(28.0),
      ),
      child: StreamBuilder<List<UserMainInformationsRecord>>(
        stream: queryUserMainInformationsRecord(
          queryBuilder: (userMainInformationsRecord) =>
              userMainInformationsRecord.where(
            'referenciaUsuario',
            arrayContains: currentUserReference,
          ),
          singleRecord: true,
        ),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const SizedBox(
              height: 360.0,
              child: Center(
                child: SizedBox(
                  width: 28.0,
                  height: 28.0,
                  child: SpinKitDoubleBounce(
                    color: Color(0xFFC8347D),
                    size: 28.0,
                  ),
                ),
              ),
            );
          }

          if (snapshot.data!.isEmpty) {
            return const SizedBox(
              height: 260.0,
              child: Center(
                child: Text('Nenhuma informação do DIU foi encontrada.'),
              ),
            );
          }

          final userInfo = snapshot.data!.first;
          _model.countControllerValue ??=
              userInfo.hasQtdDiasCiclo() && userInfo.qtdDiasCiclo >= 20
                  ? userInfo.qtdDiasCiclo
                  : 28;
          _model.countControllerValue2 ??=
              userInfo.hasDuracaoMenstruacaoMedia() &&
                      userInfo.duracaoMenstruacaoMedia >= 2
                  ? userInfo.duracaoMenstruacaoMedia
                  : 5;
          if ((_model.textController?.text ?? '').isEmpty &&
              userInfo.hasFabricante()) {
            _model.textController!.text = userInfo.fabricante;
          }
          if ((_model.textController2?.text ?? '').isEmpty &&
              userInfo.hasLote()) {
            _model.textController2!.text = userInfo.lote;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(18.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: () => context.safePop(),
                      icon: const Icon(Icons.close_rounded),
                    ),
                    const SizedBox(width: 6.0),
                    Expanded(
                      child: Text(
                        'Editar informações do DIU',
                        style: FlutterFlowTheme.of(context).titleLarge.override(
                              fontFamily: 'Readex Pro',
                              color: const Color(0xFF452738),
                              letterSpacing: 0.0,
                              fontWeight: FontWeight.w700,
                            ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8.0),
                Text(
                  'Atualize as informações principais do DIU e registre novas menstruações. O app vai refinando a previsão do ciclo com base no seu histórico real.',
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF715768),
                        letterSpacing: 0.0,
                        lineHeight: 1.45,
                      ),
                ),
                const SizedBox(height: 18.0),
                _EditDateCard(
                  title: 'Primeiro dia da última menstruação',
                  value: _model.datePicked3 ?? userInfo.dataUltimaMenstruacao,
                  onTap: () => _pickDate(
                    initialDate:
                        _model.datePicked3 ?? userInfo.dataUltimaMenstruacao,
                    firstDate: DateTime(1900),
                    lastDate: getCurrentTimestamp,
                    onChanged: (value) =>
                        safeSetState(() => _model.datePicked3 = value),
                  ),
                ),
                const SizedBox(height: 14.0),
                _EditDateCard(
                  title: 'Data de inserção do DIU',
                  value: _model.datePicked1 ?? userInfo.dataColocacao,
                  onTap: () => _pickDate(
                    initialDate: _model.datePicked1 ?? userInfo.dataColocacao,
                    firstDate: DateTime(1900),
                    lastDate: getCurrentTimestamp,
                    onChanged: (value) =>
                        safeSetState(() => _model.datePicked1 = value),
                  ),
                ),
                const SizedBox(height: 14.0),
                _EditDateCard(
                  title: 'Data prevista de remoção',
                  value: _model.datePicked2 ?? userInfo.dataPrevistaRemocao,
                  onTap: () => _pickDate(
                    initialDate:
                        _model.datePicked2 ?? userInfo.dataPrevistaRemocao,
                    firstDate: DateTime(1900),
                    lastDate: DateTime(2050),
                    onChanged: (value) =>
                        safeSetState(() => _model.datePicked2 = value),
                  ),
                ),
                const SizedBox(height: 14.0),
                _EditTextCard(
                  title: 'Fabricante',
                  controller: _model.textController!,
                  focusNode: _model.textFieldFocusNode!,
                  hintText: 'Informe o fabricante registrado para esse DIU',
                ),
                const SizedBox(height: 14.0),
                _EditTextCard(
                  title: 'Lote do DIU',
                  controller: _model.textController2!,
                  focusNode: _model.textFieldFocusNode2!,
                  hintText: 'Ex.: LT-2026-014',
                ),
                const SizedBox(height: 14.0),
                _HistoryManagerCard(
                  history: _replaceLastPeriodInHistory(
                    userInfo.historicoMenstruacoes,
                    userInfo.dataUltimaMenstruacao,
                    _model.datePicked3 ?? userInfo.dataUltimaMenstruacao,
                  ),
                  onAddTap: () => _addHistoryDate(userInfo),
                  onRemoveTap: (date) => _removeHistoryDate(userInfo, date),
                ),
                const SizedBox(height: 14.0),
                _EditCycleCard(
                  title: 'Ajuste avançado do ciclo',
                  minValue: 20,
                  maxValue: 45,
                  helperText:
                      'O histórico menstrual vem primeiro. Esse número entra só como apoio quando você já conhece uma média aproximada.',
                  value: _model.countControllerValue ?? userInfo.qtdDiasCiclo,
                  onDecrease: () => safeSetState(() {
                    final current = _model.countControllerValue ?? 28;
                    if (current > 20) {
                      _model.countControllerValue = current - 1;
                    }
                  }),
                  onIncrease: () => safeSetState(() {
                    final current = _model.countControllerValue ?? 28;
                    if (current < 45) {
                      _model.countControllerValue = current + 1;
                    }
                  }),
                ),
                const SizedBox(height: 14.0),
                _EditCycleCard(
                  title: 'Ajuste avançado do sangramento',
                  minValue: 2,
                  maxValue: 10,
                  helperText:
                      'Ajuda a desenhar a faixa prevista da menstruação, mas não substitui os registros reais.',
                  value: _model.countControllerValue2 ??
                      userInfo.duracaoMenstruacaoMedia,
                  onDecrease: () => safeSetState(() {
                    final current = _model.countControllerValue2 ?? 5;
                    if (current > 2) {
                      _model.countControllerValue2 = current - 1;
                    }
                  }),
                  onIncrease: () => safeSetState(() {
                    final current = _model.countControllerValue2 ?? 5;
                    if (current < 10) {
                      _model.countControllerValue2 = current + 1;
                    }
                  }),
                ),
                const SizedBox(height: 20.0),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () => _save(userInfo),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFFC8347D),
                      minimumSize: const Size.fromHeight(54.0),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(18.0),
                      ),
                    ),
                    child: const Text('Salvar informações'),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _pickDate({
    required DateTime? initialDate,
    required DateTime firstDate,
    required DateTime lastDate,
    required ValueChanged<DateTime> onChanged,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: initialDate ?? getCurrentTimestamp,
      firstDate: firstDate,
      lastDate: lastDate,
    );
    if (picked == null) {
      return;
    }

    onChanged(DateTime(picked.year, picked.month, picked.day));
  }

  Future<void> _addHistoryDate(UserMainInformationsRecord userInfo) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (picked == null) {
      return;
    }

    final selectedDate = DateTime(picked.year, picked.month, picked.day);
    final history = _mergeMenstrualHistory(
      userInfo.historicoMenstruacoes,
      userInfo.dataUltimaMenstruacao,
      selectedDate,
    );

    try {
      await userInfo.reference.update(
        _userInfoUpdateData(
          dataUltimaMenstruacao:
              history.isNotEmpty ? history.last : selectedDate,
          historicoMenstruacoes: history,
        ),
      );
      _showMessage(
        'Menstruação registrada em ${dateTimeFormat("d/M/y", selectedDate, locale: safeLocaleCode(context))}.',
      );
    } catch (_) {
      _showMessage(
        'Não foi possível registrar essa menstruação agora.',
        error: true,
      );
    }
  }

  Future<void> _removeHistoryDate(
    UserMainInformationsRecord userInfo,
    DateTime targetDate,
  ) async {
    final history = _normalizedHistory(
      userInfo.historicoMenstruacoes,
      userInfo.dataUltimaMenstruacao,
    )..removeWhere((item) => item.isAtSameMomentAs(targetDate));

    try {
      await userInfo.reference.update(
        _userInfoUpdateData(
          dataUltimaMenstruacao: history.isNotEmpty ? history.last : null,
          historicoMenstruacoes: history,
        ),
      );
      _showMessage('Registro menstrual removido.');
    } catch (_) {
      _showMessage(
        'Não foi possível remover esse registro menstrual agora.',
        error: true,
      );
    }
  }

  Future<void> _save(UserMainInformationsRecord userInfo) async {
    final updatedLastPeriod =
        _model.datePicked3 ?? userInfo.dataUltimaMenstruacao;
    try {
      await userInfo.reference.update(
        _userInfoUpdateData(
          dataUltimaMenstruacao: updatedLastPeriod,
          qtdDiasCiclo: _model.countControllerValue ?? userInfo.qtdDiasCiclo,
          duracaoMenstruacaoMedia:
              _model.countControllerValue2 ?? userInfo.duracaoMenstruacaoMedia,
          dataColocacao: _model.datePicked1 ?? userInfo.dataColocacao,
          dataPrevistaRemocao:
              _model.datePicked2 ?? userInfo.dataPrevistaRemocao,
          fabricante: _model.textController!.text.trim(),
          historicoMenstruacoes: _replaceLastPeriodInHistory(
            userInfo.historicoMenstruacoes,
            userInfo.dataUltimaMenstruacao,
            updatedLastPeriod,
          ),
          lote: _model.textController2!.text.trim(),
        ),
      );
      if (!mounted) {
        return;
      }
      context.safePop();
    } catch (_) {
      _showMessage(
        'Não foi possível salvar as informações do DIU agora.',
        error: true,
      );
    }
  }
}

class _EditDateCard extends StatelessWidget {
  const _EditDateCard({
    required this.title,
    required this.value,
    required this.onTap,
  });

  final String title;
  final DateTime? value;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0x1FC8347D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF452738),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12.0),
          OutlinedButton.icon(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48.0),
              foregroundColor: const Color(0xFF8E1652),
              side: const BorderSide(color: Color(0x33C8347D)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
              ),
            ),
            icon: const Icon(Icons.calendar_month_rounded),
            label: Text(
              value != null
                  ? dateTimeFormat(
                      "d/M/y",
                      value,
                      locale: safeLocaleCode(context),
                    )
                  : 'Selecionar data',
            ),
          ),
        ],
      ),
    );
  }
}

class _EditCycleCard extends StatelessWidget {
  const _EditCycleCard({
    required this.title,
    required this.minValue,
    required this.maxValue,
    required this.helperText,
    required this.value,
    required this.onDecrease,
    required this.onIncrease,
  });

  final String title;
  final int minValue;
  final int maxValue;
  final String helperText;
  final int value;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0x1FC8347D)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: FlutterFlowTheme.of(context).titleMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF452738),
                        letterSpacing: 0.0,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                const SizedBox(height: 6.0),
                Text(
                  helperText,
                  style: FlutterFlowTheme.of(context).bodyMedium.override(
                        fontFamily: 'Readex Pro',
                        color: const Color(0xFF715768),
                        letterSpacing: 0.0,
                        lineHeight: 1.45,
                      ),
                ),
                const SizedBox(height: 6.0),
                Text(
                  '$value dias',
                  style: FlutterFlowTheme.of(context).headlineSmall.override(
                        fontFamily: 'Outfit',
                        color: const Color(0xFF8E1652),
                        letterSpacing: -0.2,
                        fontWeight: FontWeight.w700,
                      ),
                ),
              ],
            ),
          ),
          IconButton(
            onPressed: onDecrease,
            icon: const Icon(Icons.remove_rounded),
          ),
          IconButton(
            onPressed: onIncrease,
            icon: const Icon(Icons.add_rounded),
          ),
        ],
      ),
    );
  }
}

class _HistoryManagerCard extends StatelessWidget {
  const _HistoryManagerCard({
    required this.history,
    required this.onAddTap,
    required this.onRemoveTap,
  });

  final List<DateTime> history;
  final Future<void> Function() onAddTap;
  final Future<void> Function(DateTime date) onRemoveTap;

  @override
  Widget build(BuildContext context) {
    final recentHistory = history.reversed.take(8).toList();

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0x1FC8347D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Histórico menstrual',
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF452738),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 6.0),
          Text(
            'Essas datas alimentam o aprendizado progressivo do ciclo e deixam a previsão menos dependente de médias manuais.',
            style: FlutterFlowTheme.of(context).bodyMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF715768),
                  letterSpacing: 0.0,
                  lineHeight: 1.45,
                ),
          ),
          const SizedBox(height: 14.0),
          if (recentHistory.isEmpty)
            const Text(
              'Nenhum registro extra além da última menstruação.',
              style: TextStyle(
                color: Color(0xFF8A829A),
              ),
            )
          else
            Wrap(
              spacing: 10.0,
              runSpacing: 10.0,
              children: recentHistory
                  .map(
                    (date) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 8.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFFDF0F5),
                        borderRadius: BorderRadius.circular(999.0),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            dateTimeFormat(
                              'd/M/y',
                              date,
                              locale: safeLocaleCode(context),
                            ),
                            style: const TextStyle(
                              color: Color(0xFF8E1652),
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(width: 8.0),
                          InkWell(
                            onTap: () => onRemoveTap(date),
                            child: const Icon(
                              Icons.close_rounded,
                              size: 16.0,
                              color: Color(0xFF8E1652),
                            ),
                          ),
                        ],
                      ),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 14.0),
          OutlinedButton.icon(
            onPressed: onAddTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(48.0),
              foregroundColor: const Color(0xFF8E1652),
              side: const BorderSide(color: Color(0x33C8347D)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
              ),
            ),
            icon: const Icon(Icons.add_rounded),
            label: const Text('Registrar menstruação'),
          ),
        ],
      ),
    );
  }
}

List<DateTime> _normalizedHistory(
  List<DateTime> historicoAtual,
  DateTime? currentLastPeriod,
) {
  final normalized = <DateTime>[
    ...historicoAtual.map((date) => DateTime(date.year, date.month, date.day)),
    if (currentLastPeriod != null)
      DateTime(
        currentLastPeriod.year,
        currentLastPeriod.month,
        currentLastPeriod.day,
      ),
  ];

  final unique = <DateTime>[];
  for (final date in normalized) {
    if (!unique.any((item) => item.isAtSameMomentAs(date))) {
      unique.add(date);
    }
  }

  unique.sort((a, b) => a.compareTo(b));
  return unique;
}

List<DateTime> _mergeMenstrualHistory(
  List<DateTime> historicoAtual,
  DateTime? currentLastPeriod,
  DateTime? updatedLastPeriod,
) {
  final unique = _normalizedHistory(historicoAtual, currentLastPeriod);
  if (updatedLastPeriod != null &&
      !unique.any((item) => item.isAtSameMomentAs(updatedLastPeriod))) {
    unique.add(
      DateTime(
        updatedLastPeriod.year,
        updatedLastPeriod.month,
        updatedLastPeriod.day,
      ),
    );
    unique.sort((a, b) => a.compareTo(b));
  }
  if (unique.length > 12) {
    return unique.sublist(unique.length - 12);
  }
  return unique;
}

Map<String, dynamic> _userInfoUpdateData({
  DateTime? dataColocacao,
  DateTime? dataPrevistaRemocao,
  String? fabricante,
  DateTime? dataUltimaMenstruacao,
  int? qtdDiasCiclo,
  int? duracaoMenstruacaoMedia,
  String? comments,
  List<DateTime>? historicoMenstruacoes,
  String? lote,
}) {
  final data = createUserMainInformationsRecordData(
    dataColocacao: dataColocacao,
    dataPrevistaRemocao: dataPrevistaRemocao,
    fabricante: fabricante,
    dataUltimaMenstruacao: dataUltimaMenstruacao,
    qtdDiasCiclo: qtdDiasCiclo,
    duracaoMenstruacaoMedia: duracaoMenstruacaoMedia,
    comments: comments,
    historicoMenstruacoes: historicoMenstruacoes,
    lote: lote,
  );

  if (dataColocacao == null) {
    data['dataColocacao'] = FieldValue.delete();
  }
  if (dataPrevistaRemocao == null) {
    data['dataPrevistaRemocao'] = FieldValue.delete();
  }
  if (dataUltimaMenstruacao == null) {
    data['dataUltimaMenstruacao'] = FieldValue.delete();
  }
  if (lote != null && lote.trim().isEmpty) {
    data['lote'] = FieldValue.delete();
  }

  return data;
}

List<DateTime> _replaceLastPeriodInHistory(
  List<DateTime> historicoAtual,
  DateTime? currentLastPeriod,
  DateTime? updatedLastPeriod,
) {
  final unique = _normalizedHistory(historicoAtual, null);
  if (currentLastPeriod != null) {
    final normalizedCurrent = DateTime(
      currentLastPeriod.year,
      currentLastPeriod.month,
      currentLastPeriod.day,
    );
    unique.removeWhere((item) => item.isAtSameMomentAs(normalizedCurrent));
  }
  if (updatedLastPeriod != null) {
    final normalizedUpdated = DateTime(
      updatedLastPeriod.year,
      updatedLastPeriod.month,
      updatedLastPeriod.day,
    );
    if (!unique.any((item) => item.isAtSameMomentAs(normalizedUpdated))) {
      unique.add(normalizedUpdated);
    }
  }
  unique.sort((a, b) => a.compareTo(b));
  if (unique.length > 12) {
    return unique.sublist(unique.length - 12);
  }
  return unique;
}

class _EditTextCard extends StatelessWidget {
  const _EditTextCard({
    required this.title,
    required this.controller,
    required this.focusNode,
    required this.hintText,
  });

  final String title;
  final TextEditingController controller;
  final FocusNode focusNode;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(22.0),
        border: Border.all(color: const Color(0x1FC8347D)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: FlutterFlowTheme.of(context).titleMedium.override(
                  fontFamily: 'Readex Pro',
                  color: const Color(0xFF452738),
                  letterSpacing: 0.0,
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 12.0),
          TextFormField(
            controller: controller,
            focusNode: focusNode,
            decoration: InputDecoration(
              hintText: hintText,
              filled: true,
              fillColor: Colors.white.withValues(alpha: 0.82),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18.0),
                borderSide: const BorderSide(color: Color(0x1FC8347D)),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18.0),
                borderSide: const BorderSide(color: Color(0x1FC8347D)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18.0),
                borderSide:
                    const BorderSide(color: Color(0xFFC8347D), width: 1.5),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
