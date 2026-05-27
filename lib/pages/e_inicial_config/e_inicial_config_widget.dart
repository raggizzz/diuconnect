import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/onboarding/onboarding_widget.dart' show kOnboardingDataKey;
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'e_inicial_config_model.dart';
export 'e_inicial_config_model.dart';

class EInicialConfigWidget extends StatefulWidget {
  const EInicialConfigWidget({super.key});

  @override
  State<EInicialConfigWidget> createState() => _EInicialConfigWidgetState();
}

class _EInicialConfigWidgetState extends State<EInicialConfigWidget> {
  late EInicialConfigModel _model;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => EInicialConfigModel());
    _model.textController ??= TextEditingController();
    _model.textFieldFocusNode ??= FocusNode();
    _model.textController2 ??= TextEditingController();
    _model.textFieldFocusNode2 ??= FocusNode();
    // Pre-populate from onboarding cache if available
    _loadFromOnboardingCache();
  }

  /// Reads any onboarding data still in SharedPreferences and pre-fills
  /// the form fields. This runs when the user skipped the period date in
  /// onboarding (so Firestore was never written) but filled other fields.
  Future<void> _loadFromOnboardingCache() async {
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(kOnboardingDataKey);
    if (raw == null || !mounted) return;
    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;

      DateTime? lastPeriod;
      if (data['lastPeriod'] is String) {
        lastPeriod = DateTime.tryParse(data['lastPeriod'] as String);
      }
      DateTime? placementDate;
      if (data['diuPlacementDate'] is String) {
        placementDate = DateTime.tryParse(data['diuPlacementDate'] as String);
      }
      DateTime? removalDate;
      if (data['diuRemovalDate'] is String) {
        removalDate = DateTime.tryParse(data['diuRemovalDate'] as String);
      }
      final manufacturer = (data['manufacturer'] as String? ?? '').trim();
      final lot = (data['lot'] as String? ?? '').trim();
      final cycleDays = data['cycleDays'] as int?;
      final bleedingDays = data['bleedingDays'] as int?;

      safeSetState(() {
        if (lastPeriod != null) _model.datePicked1 = lastPeriod;
        if (placementDate != null) _model.datePicked2 = placementDate;
        if (removalDate != null) _model.datePicked3 = removalDate;
        if (manufacturer.isNotEmpty) {
          _model.textController?.text = manufacturer;
        }
        if (lot.isNotEmpty) {
          _model.textController2?.text = lot;
        }
        if (cycleDays != null) _model.countControllerValue = cycleDays;
        if (bleedingDays != null) _model.countControllerValue2 = bleedingDays;
      });
    } catch (_) {
      // Malformed cache — ignore
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final compact = screenWidth < 700.0;

    return GestureDetector(
      onTap: () {
        FocusScope.of(context).unfocus();
        FocusManager.instance.primaryFocus?.unfocus();
      },
      child: Scaffold(
        backgroundColor: const Color(0xFFF8F5FF),
        body: DecoratedBox(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Color(0xFFFBFAFE),
                Color(0xFFF1ECFB),
                Color(0xFFE8E0F8),
              ],
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                top: -100.0,
                left: -70.0,
                child: _GlowCircle(
                  size: 260.0,
                  color: const Color(0x169C87F5),
                ),
              ),
              Positioned(
                bottom: -150.0,
                right: -80.0,
                child: _GlowCircle(
                  size: 330.0,
                  color: const Color(0x129B86E8),
                ),
              ),
              SafeArea(
                child: Center(
                  child: SingleChildScrollView(
                    padding: EdgeInsets.symmetric(
                      horizontal: compact ? 14.0 : 18.0,
                      vertical: compact ? 12.0 : 18.0,
                    ),
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 1100.0),
                      child: LayoutBuilder(
                        builder: (context, constraints) {
                          final wide = constraints.maxWidth >= 920.0;
                          return wide
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Expanded(
                                      flex: 5,
                                      child: _ConfigShowcase(),
                                    ),
                                    const SizedBox(width: 24.0),
                                    Expanded(
                                      flex: 6,
                                      child: _ConfigFormCard(
                                        model: _model,
                                        onBackTap: () => context.safePop(),
                                        onSelectLastPeriod: _pickLastPeriodDate,
                                        onSelectInsertDate: _pickInsertDate,
                                        onSelectRemovalDate: _pickRemovalDate,
                                        onDecreaseCycle: () => safeSetState(() {
                                          final current =
                                              _model.countControllerValue ?? 28;
                                          if (current > 20) {
                                            _model.countControllerValue =
                                                current - 1;
                                          }
                                        }),
                                        onIncreaseCycle: () => safeSetState(() {
                                          final current =
                                              _model.countControllerValue ?? 28;
                                          if (current < 45) {
                                            _model.countControllerValue =
                                                current + 1;
                                          }
                                        }),
                                        onDecreaseBleeding: () =>
                                            safeSetState(() {
                                          final current =
                                              _model.countControllerValue2 ?? 5;
                                          if (current > 2) {
                                            _model.countControllerValue2 =
                                                current - 1;
                                          }
                                        }),
                                         onIncreaseBleeding: () =>
                                             safeSetState(() {
                                           final current =
                                               _model.countControllerValue2 ?? 5;
                                           if (current < 10) {
                                             _model.countControllerValue2 =
                                                 current + 1;
                                           }
                                         }),
                                         onToggleAdvanced: () => safeSetState(
                                           () => _model.showAdvancedCycleSettings =
                                               !_model.showAdvancedCycleSettings,
                                         ),
                                         onSaveTap: _saveInitialConfig,
                                       ),
                                     ),
                                  ],
                                )
                              : Column(
                                  children: [
                                    const _ConfigShowcase(compact: true),
                                    const SizedBox(height: 18.0),
                                    _ConfigFormCard(
                                      model: _model,
                                      onBackTap: () => context.safePop(),
                                      onSelectLastPeriod: _pickLastPeriodDate,
                                      onSelectInsertDate: _pickInsertDate,
                                      onSelectRemovalDate: _pickRemovalDate,
                                      onDecreaseCycle: () => safeSetState(() {
                                        final current =
                                            _model.countControllerValue ?? 28;
                                        if (current > 20) {
                                          _model.countControllerValue =
                                              current - 1;
                                        }
                                      }),
                                      onIncreaseCycle: () => safeSetState(() {
                                        final current =
                                            _model.countControllerValue ?? 28;
                                        if (current < 45) {
                                          _model.countControllerValue =
                                              current + 1;
                                        }
                                      }),
                                      onDecreaseBleeding: () =>
                                          safeSetState(() {
                                        final current =
                                            _model.countControllerValue2 ?? 5;
                                        if (current > 2) {
                                          _model.countControllerValue2 =
                                              current - 1;
                                        }
                                      }),
                                       onIncreaseBleeding: () =>
                                           safeSetState(() {
                                         final current =
                                             _model.countControllerValue2 ?? 5;
                                         if (current < 10) {
                                           _model.countControllerValue2 =
                                               current + 1;
                                         }
                                       }),
                                       onToggleAdvanced: () => safeSetState(
                                         () => _model.showAdvancedCycleSettings =
                                             !_model.showAdvancedCycleSettings,
                                       ),
                                       onSaveTap: _saveInitialConfig,
                                     ),
                                   ],
                                );
                        },
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _pickLastPeriodDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _model.datePicked1 ?? getCurrentTimestamp,
      firstDate: DateTime(1900),
      lastDate: getCurrentTimestamp,
    );

    if (picked == null) {
      return;
    }

    safeSetState(() {
      _model.datePicked1 = DateTime(
        picked.year,
        picked.month,
        picked.day,
      );
    });
  }

  Future<void> _pickInsertDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _model.datePicked2 ?? getCurrentTimestamp,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );

    if (picked == null) {
      return;
    }

    safeSetState(() {
      _model.datePicked2 = DateTime(
        picked.year,
        picked.month,
        picked.day,
      );
    });
  }

  Future<void> _pickRemovalDate() async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _model.datePicked3 ?? getCurrentTimestamp,
      firstDate: DateTime(1900),
      lastDate: DateTime(2200),
    );

    if (picked == null) {
      return;
    }

    safeSetState(() {
      _model.datePicked3 = DateTime(
        picked.year,
        picked.month,
        picked.day,
      );
    });
  }

  Future<void> _saveInitialConfig() async {
    final manufacturer = _model.textController.text.trim();
    final lote = _model.textController2.text.trim();

    if (_model.datePicked1 == null ||
        _model.datePicked2 == null ||
        _model.datePicked3 == null ||
        manufacturer.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Preencha os campos obrigatórios antes de salvar.'),
        ),
      );
      return;
    }

    if (_model.datePicked1!.isAfter(DateTime.now())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A data da última menstruação não pode ser no futuro.'),
        ),
      );
      return;
    }

    if (_model.datePicked3!.isBefore(_model.datePicked2!)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A data de remoção deve ser posterior à data de colocação do DIU.'),
        ),
      );
      return;
    }

    final cycleDays = _model.countControllerValue ?? 0;
    if (cycleDays < 15 || cycleDays > 50) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('A duração do ciclo deve estar entre 15 e 50 dias.'),
        ),
      );
      return;
    }

    if (currentUserReference == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível identificar a conta atual. Tente entrar novamente.'),
        ),
      );
      return;
    }

    await currentUserReference!.update(createUsersRecordData(
      clickInfo: true,
    ));

    await UserMainInformationsRecord.collection.doc().set({
      ...createUserMainInformationsRecordData(
        dataUltimaMenstruacao: _model.datePicked1,
        qtdDiasCiclo: _model.countControllerValue,
        duracaoMenstruacaoMedia: _model.countControllerValue2,
        dataColocacao: _model.datePicked2,
        dataPrevistaRemocao: _model.datePicked3,
        fabricante: manufacturer,
        historicoMenstruacoes: [_model.datePicked1!],
        lote: lote.isNotEmpty ? lote : null,
      ),
      ...mapToFirestore({
        'referenciaUsuario': [currentUserReference],
      }),
    });

    if (!mounted) {
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Configuração inicial salva com sucesso!'),
      ),
    );
    context.safePop();
  }
}

class _ConfigShowcase extends StatelessWidget {
  const _ConfigShowcase({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 22.0 : 28.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(34.0),
        gradient: const LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFFFFFFFF),
            Color(0xFFF2EEFB),
          ],
        ),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 30.0,
            offset: Offset(0.0, 16.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset(
            'assets/images/Beige_Minimal_Company_Logo_.png',
            width: compact ? 152.0 : 176.0,
            fit: BoxFit.contain,
          ),
          const SizedBox(height: 18.0),
          Text(
            'Configuração inicial para deixar o app útil desde o primeiro uso.',
            style: theme.headlineSmall.override(
              fontFamily: 'Outfit',
              color: const Color(0xFF2F273B),
              letterSpacing: -0.2,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 14.0),
          Text(
            'Com essas informações, o app aprende seu padrão menstrual, organiza o calendário e conecta tudo ao acompanhamento do DIU.',
            style: theme.bodyLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6B6480),
              letterSpacing: 0.0,
              lineHeight: 1.5,
            ),
          ),
          const SizedBox(height: 22.0),
          ClipRRect(
            borderRadius: BorderRadius.circular(28.0),
            child: Container(
              color: Colors.white.withValues(alpha: 0.44),
              padding: const EdgeInsets.all(12.0),
              child: Image.asset(
                'assets/images/themainhomepage.png',
                height: compact ? 250.0 : 360.0,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          const _TipCard(
            icon: Icons.calendar_month_rounded,
            title: 'Aprendizado desde o primeiro uso',
            body:
                'A data da última menstruação inicia a previsão. Depois, o app aprende com cada novo ciclo registrado.',
          ),
          const SizedBox(height: 12.0),
          const _TipCard(
            icon: Icons.health_and_safety_outlined,
            title: 'Informações do DIU organizadas',
            body:
                'Fabricante, lote e datas importantes deixam o acompanhamento completo e fácil de consultar.',
          ),
        ],
      ),
    );
  }
}

class _ConfigFormCard extends StatelessWidget {
  const _ConfigFormCard({
    required this.model,
    required this.onBackTap,
    required this.onSelectLastPeriod,
    required this.onSelectInsertDate,
    required this.onSelectRemovalDate,
    required this.onDecreaseCycle,
    required this.onIncreaseCycle,
    required this.onDecreaseBleeding,
    required this.onIncreaseBleeding,
    required this.onToggleAdvanced,
    required this.onSaveTap,
  });

  final EInicialConfigModel model;
  final VoidCallback onBackTap;
  final Future<void> Function() onSelectLastPeriod;
  final Future<void> Function() onSelectInsertDate;
  final Future<void> Function() onSelectRemovalDate;
  final VoidCallback onDecreaseCycle;
  final VoidCallback onIncreaseCycle;
  final VoidCallback onDecreaseBleeding;
  final VoidCallback onIncreaseBleeding;
  final VoidCallback onToggleAdvanced;
  final Future<void> Function() onSaveTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.82),
        borderRadius: BorderRadius.circular(32.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.7)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 26.0,
            offset: Offset(0.0, 14.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          OutlinedButton.icon(
            onPressed: onBackTap,
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF4A4358),
              backgroundColor: Colors.white.withValues(alpha: 0.66),
              side: const BorderSide(color: Color(0x1EA996F0)),
              padding: const EdgeInsets.symmetric(
                horizontal: 16.0,
                vertical: 12.0,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
              ),
            ),
            icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 16.0),
            label: const Text('Voltar'),
          ),
          const SizedBox(height: 20.0),
          Text(
            'Configuração inicial',
            style: theme.headlineMedium.override(
              fontFamily: 'Outfit',
              color: const Color(0xFF2F273B),
              letterSpacing: -0.3,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            'Comece pela última menstruação e pelas informações do DIU. A cada novo registro, o app aprende melhor o seu padrão menstrual.',
            style: theme.bodyLarge.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6B6480),
              letterSpacing: 0.0,
              lineHeight: 1.5,
            ),
          ),
          const SizedBox(height: 20.0),
          _DateFieldCard(
            title: 'Primeiro dia da última menstruação',
            subtitle:
                'Essa é a data base usada para prever o próximo ciclo e o período fértil.',
            value: model.datePicked1,
            onTap: onSelectLastPeriod,
          ),
          const SizedBox(height: 14.0),
          _DateFieldCard(
            title: 'Data de colocação do DIU',
            subtitle: 'Registra quando o DIU foi inserido. Pode ser retroativa.',
            value: model.datePicked2,
            onTap: onSelectInsertDate,
          ),
          const SizedBox(height: 14.0),
          _DateFieldCard(
            title: 'Data prevista para remoção',
            subtitle: 'Mantém uma referência útil para planejar consultas futuras.',
            value: model.datePicked3,
            onTap: onSelectRemovalDate,
          ),
          const SizedBox(height: 14.0),
          _TextFieldCard(
            title: 'Fabricante',
            subtitle: 'Campo obrigatório.',
            controller: model.textController,
            focusNode: model.textFieldFocusNode,
            hintText: 'Ex.: TCu 380A, Andalan ou modelo informado pela usuária',
          ),
          const SizedBox(height: 14.0),
          _TextFieldCard(
            title: 'Lote do DIU',
            subtitle: 'Opcional — mas útil para rastrear o dispositivo.',
            controller: model.textController2,
            focusNode: model.textFieldFocusNode2,
            hintText: 'Ex.: LT-2026-014',
          ),
          const SizedBox(height: 20.0),
          _LearningHintCard(
            title: 'Aprendizado automático do ciclo',
            description:
                'O app começa com a sua última menstruação e vai refinando a previsão conforme você registra novos ciclos. Você não precisa informar a média do ciclo para começar.',
          ),
          const SizedBox(height: 14.0),
          OutlinedButton.icon(
            onPressed: onToggleAdvanced,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50.0),
              foregroundColor: const Color(0xFF8E1652),
              side: const BorderSide(color: Color(0x33C8347D)),
              backgroundColor: Colors.white.withValues(alpha: 0.72),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.0),
              ),
            ),
            icon: Icon(
              model.showAdvancedCycleSettings
                  ? Icons.expand_less_rounded
                  : Icons.tune_rounded,
            ),
            label: Text(
              model.showAdvancedCycleSettings
                  ? 'Ocultar ajustes avançados'
                  : 'Mostrar ajustes avançados',
            ),
          ),
          if (model.showAdvancedCycleSettings) ...[
            const SizedBox(height: 14.0),
            _CycleCounterCard(
              title: 'Ajuste opcional do ciclo',
              description:
                  'Preencha só se você já souber uma média aproximada. Se deixar vazio, o app usa uma referência inicial e aprende com o histórico.',
              value: model.countControllerValue ?? 28,
              onDecrease: onDecreaseCycle,
              onIncrease: onIncreaseCycle,
            ),
            const SizedBox(height: 14.0),
            _CycleCounterCard(
              title: 'Ajuste opcional do sangramento',
              description:
                  'Isso ajuda a desenhar a faixa prevista da menstruação. Você pode revisar depois, sem atrapalhar o aprendizado do app.',
              value: model.countControllerValue2 ?? 5,
              onDecrease: onDecreaseBleeding,
              onIncrease: onIncreaseBleeding,
            ),
          ],
          const SizedBox(height: 20.0),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onSaveTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFF6F93),
                minimumSize: const Size.fromHeight(56.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              child: const Text('Salvar e continuar'),
            ),
          ),
        ],
      ),
    );
  }
}

class _DateFieldCard extends StatelessWidget {
  const _DateFieldCard({
    required this.title,
    required this.subtitle,
    required this.value,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final DateTime? value;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0F5),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.titleMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF4A3140),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6.0),
          Text(
            subtitle,
            style: theme.bodyMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6C5160),
              letterSpacing: 0.0,
              lineHeight: 1.45,
            ),
          ),
          const SizedBox(height: 14.0),
          OutlinedButton.icon(
            onPressed: onTap,
            style: OutlinedButton.styleFrom(
              minimumSize: const Size.fromHeight(50.0),
              foregroundColor: const Color(0xFF8E1652),
              side: const BorderSide(color: Color(0x33C8347D)),
              backgroundColor: Colors.white.withValues(alpha: 0.72),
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

class _LearningHintCard extends StatelessWidget {
  const _LearningHintCard({
    required this.title,
    required this.description,
  });

  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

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
            style: theme.titleMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF4A3140),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            description,
            style: theme.bodyMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6C5160),
              letterSpacing: 0.0,
              lineHeight: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}

class _CycleCounterCard extends StatelessWidget {
  const _CycleCounterCard({
    required this.title,
    required this.description,
    required this.value,
    required this.onDecrease,
    required this.onIncrease,
  });

  final String title;
  final String description;
  final int value;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0F5),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.titleMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF4A3140),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6.0),
          Text(
            description,
            style: theme.bodyMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6C5160),
              letterSpacing: 0.0,
              lineHeight: 1.45,
            ),
          ),
          const SizedBox(height: 14.0),
          Container(
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.76),
              borderRadius: BorderRadius.circular(18.0),
            ),
            padding:
                const EdgeInsets.symmetric(horizontal: 12.0, vertical: 10.0),
            child: Row(
              children: [
                IconButton(
                  onPressed: onDecrease,
                  icon: const Icon(Icons.remove_rounded),
                ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        '$value dias',
                        style: theme.headlineSmall.override(
                          fontFamily: 'Outfit',
                          color: const Color(0xFF8E1652),
                          letterSpacing: -0.2,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      Text(
                        'Use a média que melhor representa seu ciclo.',
                        textAlign: TextAlign.center,
                        style: theme.bodySmall.override(
                          fontFamily: 'Readex Pro',
                          color: const Color(0xFF6C5160),
                          letterSpacing: 0.0,
                        ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: onIncrease,
                  icon: const Icon(Icons.add_rounded),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _TextFieldCard extends StatelessWidget {
  const _TextFieldCard({
    required this.title,
    required this.subtitle,
    required this.controller,
    required this.focusNode,
    required this.hintText,
  });

  final String title;
  final String subtitle;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String hintText;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18.0),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF0F5),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.titleMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF4A3140),
              letterSpacing: 0.0,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 6.0),
          Text(
            subtitle,
            style: theme.bodyMedium.override(
              fontFamily: 'Readex Pro',
              color: const Color(0xFF6C5160),
              letterSpacing: 0.0,
            ),
          ),
          const SizedBox(height: 14.0),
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

class _TipCard extends StatelessWidget {
  const _TipCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = FlutterFlowTheme.of(context);

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.68),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42.0,
            height: 42.0,
            decoration: BoxDecoration(
              color: const Color(0x14C8347D),
              borderRadius: BorderRadius.circular(14.0),
            ),
            child: Icon(icon, color: const Color(0xFFC8347D)),
          ),
          const SizedBox(width: 12.0),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.bodyLarge.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF7B2452),
                    letterSpacing: 0.0,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  body,
                  style: theme.bodyMedium.override(
                    fontFamily: 'Readex Pro',
                    color: const Color(0xFF6F5670),
                    letterSpacing: 0.0,
                    lineHeight: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowCircle extends StatelessWidget {
  const _GlowCircle({
    required this.size,
    required this.color,
  });

  final double size;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [
            color,
            color.withValues(alpha: 0.0),
          ],
        ),
      ),
    );
  }
}

