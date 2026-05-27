import 'dart:math' as math;

import '/auth/firebase_auth/auth_util.dart';
import 'package:firebase_auth/firebase_auth.dart' as fb_auth;
import '/backend/backend.dart';
import '/components/edit_diu/edit_diu_widget.dart';
import '/components/home_post_feed.dart';
import '/components/premium_dock.dart';
import '/custom_code/actions/index.dart' as actions;
import '/flutter_flow/custom_functions.dart' as functions;
import '/flutter_flow/flutter_flow_calendar.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/pages/onboarding/onboarding_widget.dart' show kOnboardingDataKey;
import 'package:carousel_slider/carousel_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'c_main_model.dart';
export 'c_main_model.dart';

class CMainWidget extends StatefulWidget {
  const CMainWidget({super.key});

  @override
  State<CMainWidget> createState() => _CMainWidgetState();
}

class _CMainWidgetState extends State<CMainWidget> {
  late CMainModel _model;
  final CarouselSliderController _carouselController =
      CarouselSliderController();
  bool _notificationsScheduled = false;
  // Prevent repeated auto-save attempts in the same session
  bool _autoSaveAttempted = false;

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => CMainModel());
  }

  /// Called when Firestore has no UserMainInformationsRecord for this user.
  /// Tries to save any cached onboarding data from SharedPreferences so the
  /// user doesn't have to fill in the config form manually.
  Future<void> _tryAutoSaveFromOnboardingCache() async {
    if (currentUserReference == null) return;
    final prefs = await SharedPreferences.getInstance();
    final raw = prefs.getString(kOnboardingDataKey);
    if (raw == null) return;

    try {
      final data = jsonDecode(raw) as Map<String, dynamic>;

      DateTime? lastPeriod;
      if (data['lastPeriod'] is String) {
        lastPeriod = DateTime.tryParse(data['lastPeriod'] as String);
      }
      if (lastPeriod == null) return; // still not enough data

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
      final cycleDays = (data['cycleDays'] as int?) ?? 28;
      final bleedingDays = (data['bleedingDays'] as int?) ?? 5;

      await currentUserReference!.update(createUsersRecordData(
        clickInfo: true,
      ));

      await UserMainInformationsRecord.collection.doc().set({
        ...createUserMainInformationsRecordData(
          dataUltimaMenstruacao: lastPeriod,
          qtdDiasCiclo: cycleDays,
          duracaoMenstruacaoMedia: bleedingDays,
          dataColocacao: placementDate,
          dataPrevistaRemocao: removalDate,
          fabricante: manufacturer.isNotEmpty ? manufacturer : null,
          historicoMenstruacoes: [lastPeriod],
          lote: lot.isNotEmpty ? lot : null,
        ),
        ...mapToFirestore({
          'referenciaUsuario': [currentUserReference],
        }),
      });

      await prefs.remove(kOnboardingDataKey);
    } catch (_) {
      // Best-effort — if it fails, show the config card normally
    }
  }

  @override
  void dispose() {
    _model.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final compact = width < 760.0;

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
          SafeArea(
            child: ListView(
              padding: EdgeInsets.fromLTRB(
                compact ? 16.0 : 24.0,
                16.0,
                compact ? 16.0 : 24.0,
                132.0,
              ),
              children: [
                _MainHeader(
                  compact: compact,
                  onMenuTap: () => _openMoreSheet(context),
                ),
                const SizedBox(height: 20.0),
                _buildUserInfoSection(compact),
                const SizedBox(height: 18.0),
                _EditorialQuickStrip(
                  compact: compact,
                  onDiuTap: () {
                    if (currentUserReference == null) {
                      context.goNamed('b_homepageCredencials');
                      return;
                    }
                    _openEditDiuSheet();
                  },
                  onSymptomsTap: () => context.pushNamed('z-side_sintomas'),
                  onExamsTap: () => context.pushNamed('z-side_exames'),
                  onGuideTap: () => context.pushNamed('z-side_saibaMais'),
                ),
                const SizedBox(height: 18.0),
                HomePostFeed(
                  carouselHeight: compact ? 248.0 : 360.0,
                  carouselViewportFraction: compact ? 0.92 : 0.64,
                  isCompact: compact,
                  carouselController: _carouselController,
                  onPageChanged: (_) {},
                ),
              ],
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: DiuPremiumDock(
              currentTab: DiuPremiumDockTab.home,
              onMenuTap: () => _openMoreSheet(context),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserInfoSection(bool compact) {
    if (currentUserReference == null) {
      return _NoUserInfoCard(
        title: 'Entre para liberar seu painel do ciclo',
        description:
            'Faça login para registrar a última menstruação e as informações do seu DIU. Assim o app abre as previsões e começa a personalizar a home.',
        secondaryDescription:
            'Depois disso, cada novo registro menstrual ajuda o app a aprender seu ritmo real, sem depender só de uma média fixa.',
        buttonLabel: 'Entrar agora',
        onTap: () => context.goNamed('b_homepageCredencials'),
      );
    }

    return StreamBuilder<List<UserMainInformationsRecord>>(
      stream: queryUserMainInformationsRecord(
        queryBuilder: (userMainInformationsRecord) => userMainInformationsRecord
            .where('referenciaUsuario', arrayContains: currentUserReference),
        singleRecord: true,
      ),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const SizedBox(
            height: 170.0,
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

        if (snapshot.data!.isEmpty) {
          // First try to recover data from the onboarding cache silently.
          // The StreamBuilder will rebuild automatically once Firestore is written.
          if (!_autoSaveAttempted) {
            _autoSaveAttempted = true;
            WidgetsBinding.instance.addPostFrameCallback((_) {
              _tryAutoSaveFromOnboardingCache();
            });
          }
          return _NoUserInfoCard(
            title: 'Faltam suas informações do DIU e do ciclo',
            description:
                'Configure a última menstruação, o fabricante e o lote para iniciar as previsões. O app começa com uma estimativa leve e aprende a cada ciclo registrado.',
            secondaryDescription:
                'Se quiser, você também pode ajustar a média do sangramento. Mas o principal é manter o histórico menstrual vivo.',
            buttonLabel: 'Configurar agora',
            onTap: () => context.goNamed('e_inicial_config'),
          );
        }

        final userInfo = snapshot.data!.first;
        final estimatedCycleLength = functions.calcularDuracaoCicloEstimada(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final nextPeriod = functions.calcularProximaMenstruacao(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final fertileRange = functions.calcularPeriodoFertil(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final cycleDay = functions.calcularDiaAtualDoCiclo(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final ovulationDay = functions.calcularOvulacaoProvavel(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final predictedPeriodRange = functions.calcularFaixaMenstruacaoPrevista(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.duracaoMenstruacaoMedia,
          userInfo.historicoMenstruacoes,
        );
        final predictionConfidence = functions.calcularConfiancaPrevisao(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final phase = functions.calcularFaseDoCiclo(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.duracaoMenstruacaoMedia,
          userInfo.historicoMenstruacoes,
        );
        final daysToNext = functions.calcularDiasParaProximaMenstruacao(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final delayDays = functions.calcularAtrasoEmDias(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final progress = functions.calcularProgressoCiclo(
          userInfo.dataUltimaMenstruacao,
          userInfo.qtdDiasCiclo,
          userInfo.historicoMenstruacoes,
        );
        final recordedHistory = _mergeAndSortMenstrualHistory(
          userInfo.historicoMenstruacoes,
          userInfo.dataUltimaMenstruacao,
          null,
        );

        // Check DIU removal proximity
        final daysToRemoval =
            userInfo.dataPrevistaRemocao?.difference(DateTime.now()).inDays;
        final showRemovalAlert =
            daysToRemoval != null && daysToRemoval <= 90 && daysToRemoval >= 0;

        // Schedule smart notifications once per session
        if (!_notificationsScheduled && nextPeriod != null) {
          _notificationsScheduled = true;
          WidgetsBinding.instance.addPostFrameCallback((_) {
            actions.scheduleCycleNotifications(
              nextPeriodDate: nextPeriod,
              fertilePeriodStart: fertileRange?.start,
              ovulationDate: ovulationDay,
              removalDate: userInfo.dataPrevistaRemocao,
            );
          });
        }

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (showRemovalAlert) ...[
              _DiuRemovalAlert(daysToRemoval: daysToRemoval),
              const SizedBox(height: 14),
            ],
            _CycleRingCard(
              userInfo: userInfo,
              cycleDay: cycleDay,
              estimatedCycleLength: estimatedCycleLength,
              phase: phase,
              daysToNext: daysToNext,
              delayDays: delayDays,
              progress: progress,
              nextPeriod: nextPeriod,
              predictedPeriodRange: predictedPeriodRange,
              fertileRange: fertileRange,
              ovulationDay: ovulationDay,
              predictionConfidence: predictionConfidence,
              compact: compact,
              onRegisterTap: () => _registerMenstruation(userInfo),
              onEditTap: _openEditDiuSheet,
            ),
            const SizedBox(height: 14.0),
            _CycleCalendarBoard(
              compact: compact,
              nextPeriodRange: predictedPeriodRange,
              fertileRange: fertileRange,
              ovulationDay: ovulationDay,
              recordedPeriods: recordedHistory,
              predictionConfidence: predictionConfidence,
              onOpenFullCalendar: () => _openFullCycleCalendar(
                nextPeriodRange: predictedPeriodRange,
                fertileRange: fertileRange,
                ovulationDay: ovulationDay,
                recordedPeriods: recordedHistory,
                predictionConfidence: predictionConfidence,
              ),
            ),
            const SizedBox(height: 14.0),
            _CycleHistoryCard(
              userInfo: userInfo,
              compact: compact,
              estimatedCycleLength: estimatedCycleLength,
              predictionConfidence: predictionConfidence,
              onRegisterTap: () => _registerMenstruation(userInfo),
              onEditTap: _openEditDiuSheet,
            ),
            const SizedBox(height: 14),
            _ExportHistoryButton(userInfo: userInfo, nextPeriod: nextPeriod),
          ],
        );
      },
    );
  }

  Future<void> _openEditDiuSheet() async {
    if (currentUserReference == null) {
      context.goNamed('b_homepageCredencials');
      return;
    }

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.viewInsetsOf(context).bottom,
          ),
          child: const EditDiuWidget(),
        );
      },
    );
  }

  Future<void> _registerMenstruation(
    UserMainInformationsRecord userInfo,
  ) async {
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
    final history = _mergeAndSortMenstrualHistory(
      userInfo.historicoMenstruacoes,
      userInfo.dataUltimaMenstruacao,
      selectedDate,
    );
    final updatedLastPeriod = history.isNotEmpty ? history.last : selectedDate;

    try {
      await userInfo.reference.update(
        createUserMainInformationsRecordData(
          dataUltimaMenstruacao: updatedLastPeriod,
          historicoMenstruacoes: history,
        ),
      );

      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'Menstruação registrada em ${dateTimeFormat("d/M/y", selectedDate)}.',
          ),
        ),
      );
    } catch (_) {
      if (!mounted) {
        return;
      }

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Não foi possível registrar a menstruação agora.'),
          backgroundColor: Color(0xFFB3261E),
        ),
      );
    }
  }

  Future<void> _openFullCycleCalendar({
    required DateTimeRange? nextPeriodRange,
    required DateTimeRange? fertileRange,
    required DateTime? ovulationDay,
    required List<DateTime> recordedPeriods,
    required String predictionConfidence,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return _ExpandedCycleCalendarSheet(
          nextPeriodRange: nextPeriodRange,
          fertileRange: fertileRange,
          ovulationDay: ovulationDay,
          recordedPeriods: recordedPeriods,
          predictionConfidence: predictionConfidence,
        );
      },
    );
  }

  Future<void> _openMoreSheet(BuildContext context) async {
    await showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) {
        return Container(
          padding: const EdgeInsets.fromLTRB(18.0, 18.0, 18.0, 24.0),
          decoration: const BoxDecoration(
            color: Color(0xFF241A33),
            borderRadius: BorderRadius.vertical(top: Radius.circular(32.0)),
          ),
          child: SafeArea(
            top: false,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 46.0,
                  height: 5.0,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.28),
                    borderRadius: BorderRadius.circular(999.0),
                  ),
                ),
                const SizedBox(height: 18.0),
                _SheetTile(
                  label: 'Itens salvos',
                  subtitle: 'Leituras e materiais guardados por você',
                  icon: Icons.bookmark_rounded,
                  onTap: () {
                    Navigator.pop(context);
                    this.context.pushNamed('z-side_savedItems');
                  },
                ),
                _SheetTile(
                  label: 'Projeto',
                  subtitle: 'Sobre a iniciativa e parceiros',
                  icon: Icons.favorite_rounded,
                  onTap: () {
                    Navigator.pop(context);
                    this.context.pushNamed('z-side_projeto');
                  },
                ),
                _SheetTile(
                  label: 'Veja mais',
                  subtitle: 'Materiais extras e aprofundamentos',
                  icon: Icons.auto_awesome_rounded,
                  onTap: () {
                    Navigator.pop(context);
                    this.context.pushNamed('z-side_saibaMais');
                  },
                ),
                _SheetTile(
                  label: 'Suporte',
                  subtitle: 'Ajuda, orientações e dúvidas frequentes',
                  icon: Icons.support_agent_rounded,
                  onTap: () {
                    Navigator.pop(context);
                    this.context.pushNamed('z_side_support');
                  },
                ),
                _SheetTile(
                  label: 'Administrador',
                  subtitle: 'Acesso ao painel editorial',
                  icon: Icons.shield_rounded,
                  onTap: () {
                    Navigator.pop(context);
                    this.context.pushNamed('a_acesso_adm');
                  },
                ),
                const SizedBox(height: 8),
                Container(
                    height: 1, color: Colors.white.withValues(alpha: 0.10)),
                const SizedBox(height: 8),
                _SheetTile(
                  label: 'Excluir conta',
                  subtitle: 'Remove permanentemente seus dados',
                  icon: Icons.delete_forever_rounded,
                  color: const Color(0xFFFF5252),
                  onTap: () async {
                    Navigator.pop(context);
                    await _confirmDeleteAccount();
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  Future<void> _confirmDeleteAccount() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: const Color(0xFF1E1628),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Text(
          'Excluir conta',
          style: TextStyle(
            fontFamily: 'Outfit',
            fontWeight: FontWeight.w800,
            color: Colors.white,
            fontSize: 20,
          ),
        ),
        content: const Text(
          'Esta ação é permanente. Todos os seus dados de ciclo, sintomas, exames e notificações serão excluídos e não poderão ser recuperados.',
          style: TextStyle(
            fontFamily: 'Readex Pro',
            color: Color(0xFFBBB0CC),
            fontSize: 14,
            height: 1.5,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text(
              'Cancelar',
              style: TextStyle(
                fontFamily: 'Readex Pro',
                color: Color(0xFF9B90AD),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(ctx, true),
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFFF5252),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
            child: const Text(
              'Excluir',
              style: TextStyle(
                fontFamily: 'Readex Pro',
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    try {
      // Delete Firestore user data
      if (currentUserReference != null) {
        final infoSnap = await queryUserMainInformationsRecord(
          queryBuilder: (q) => q.where(
            'referenciaUsuario',
            arrayContains: currentUserReference,
          ),
        ).first;
        for (final doc in infoSnap) {
          await doc.reference.delete();
        }
        await currentUserReference!.delete();
      }
      // Delete Firebase Auth user
      await fb_auth.FirebaseAuth.instance.currentUser?.delete();
      if (mounted) context.goNamed('onboarding');
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível excluir a conta agora. Tente fazer login novamente e repetir a ação.',
            ),
          ),
        );
      }
    }
  }
}

class _MainHeader extends StatelessWidget {
  const _MainHeader({
    required this.compact,
    required this.onMenuTap,
  });

  final bool compact;
  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final todayLabel = dateTimeFormat(
      'd MMM',
      DateTime.now(),
      locale: 'pt_BR',
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: compact ? 42.0 : 54.0,
          height: compact ? 42.0 : 54.0,
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [Color(0xFFFF93B0), Color(0xFFFF6F93)],
            ),
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: const [
              BoxShadow(
                color: Color(0x22FF6F93),
                blurRadius: 18.0,
                offset: Offset(0.0, 10.0),
              ),
            ],
          ),
          child: const Icon(Icons.monitor_heart_rounded, color: Colors.white),
        ),
        const SizedBox(width: 14.0),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'DIU ConecTa',
                style: TextStyle(
                  color: const Color(0xFF241A33),
                  fontSize: compact ? 22.0 : 32.0,
                  fontWeight: FontWeight.w800,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 4.0),
              Text(
                'Hoje, $todayLabel • ciclo, DIU e sintomas no mesmo painel',
                style: TextStyle(
                  color: Color(0xFF786E88),
                  fontSize: compact ? 12.5 : 14.5,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
        Container(
          width: compact ? 44.0 : 48.0,
          height: compact ? 44.0 : 48.0,
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.9),
            borderRadius: BorderRadius.circular(16.0),
            boxShadow: const [
              BoxShadow(
                color: Color(0x140E0A1F),
                blurRadius: 16.0,
                offset: Offset(0.0, 10.0),
              ),
            ],
          ),
          child: IconButton(
            onPressed: onMenuTap,
            icon: const Icon(Icons.grid_view_rounded),
            color: const Color(0xFF352B46),
          ),
        ),
      ],
    );
  }
}

class _EditorialQuickStrip extends StatelessWidget {
  const _EditorialQuickStrip({
    required this.compact,
    required this.onDiuTap,
    required this.onSymptomsTap,
    required this.onExamsTap,
    required this.onGuideTap,
  });

  final bool compact;
  final VoidCallback onDiuTap;
  final VoidCallback onSymptomsTap;
  final VoidCallback onExamsTap;
  final VoidCallback onGuideTap;

  @override
  Widget build(BuildContext context) {
    final actions = [
      (
        label: 'Meu DIU',
        subtitle: 'Lote e dados',
        icon: Icons.health_and_safety_rounded,
        color: const Color(0xFFFF6F93),
        onTap: onDiuTap,
      ),
      (
        label: 'Sintomas',
        subtitle: 'Como você está',
        icon: Icons.favorite_rounded,
        color: const Color(0xFFC8579B),
        onTap: onSymptomsTap,
      ),
      (
        label: 'Exames',
        subtitle: 'Consultas e registros',
        icon: Icons.assignment_rounded,
        color: const Color(0xFF5B7CDA),
        onTap: onExamsTap,
      ),
      (
        label: 'Guias',
        subtitle: 'Leituras do DIU',
        icon: Icons.menu_book_rounded,
        color: const Color(0xFF9C61D7),
        onTap: onGuideTap,
      ),
    ];

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 16.0 : 20.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(28.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 18.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Acessos rápidos',
            style: TextStyle(
              color: const Color(0xFF241A33),
              fontSize: compact ? 20.0 : 22.0,
              fontWeight: FontWeight.w800,
              letterSpacing: -0.4,
            ),
          ),
          const SizedBox(height: 6.0),
          Text(
            'Tudo o que mais importa no DIU, no ciclo e nas leituras principais.',
            style: TextStyle(
              color: const Color(0xFF746C86),
              fontSize: compact ? 13.0 : 14.0,
              fontWeight: FontWeight.w600,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16.0),
          LayoutBuilder(
            builder: (context, constraints) {
              final crossAxisCount = constraints.maxWidth < 520 ? 2 : 4;
              final spacing = compact ? 12.0 : 14.0;

              return GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: actions.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  crossAxisSpacing: spacing,
                  mainAxisSpacing: spacing,
                  childAspectRatio: constraints.maxWidth < 520 ? 1.08 : 1.0,
                ),
                itemBuilder: (context, index) {
                  final action = actions[index];
                  return _QuickActionCard(
                    label: action.label,
                    subtitle: action.subtitle,
                    icon: action.icon,
                    color: action.color,
                    onTap: action.onTap,
                  );
                },
              );
            },
          ),
        ],
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(24.0),
        onTap: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                Colors.white,
                color.withValues(alpha: 0.08),
              ],
            ),
            borderRadius: BorderRadius.circular(24.0),
            border: Border.all(color: color.withValues(alpha: 0.18)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 46.0,
                  height: 46.0,
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(16.0),
                  ),
                  child: Icon(icon, color: color, size: 24.0),
                ),
                const Spacer(),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF261D35),
                    fontSize: 16.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4.0),
                Text(
                  subtitle,
                  style: const TextStyle(
                    color: Color(0xFF766F86),
                    fontSize: 12.5,
                    fontWeight: FontWeight.w600,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  const _SectionTitle({
    required this.eyebrow,
    required this.title,
    required this.actionLabel,
    required this.onTap,
  });

  final String eyebrow;
  final String title;
  final String actionLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final compact = constraints.maxWidth < 620.0;

        return Wrap(
          spacing: 12.0,
          runSpacing: 12.0,
          crossAxisAlignment: WrapCrossAlignment.center,
          children: [
            ConstrainedBox(
              constraints: BoxConstraints(
                maxWidth: compact ? constraints.maxWidth : 620.0,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    eyebrow,
                    style: const TextStyle(
                      color: Color(0xFFC53E78),
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 4.0),
                  Text(
                    title,
                    style: TextStyle(
                      color: const Color(0xFF241A33),
                      fontSize: compact ? 22.0 : 24.0,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ),
            FilledButton.tonalIcon(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFFFEEF4),
                foregroundColor: const Color(0xFFC53E78),
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 12.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              icon: const Icon(Icons.add_circle_outline_rounded, size: 18.0),
              label: Text(actionLabel),
            ),
          ],
        );
      },
    );
  }
}

class _CycleCalendarBoard extends StatelessWidget {
  const _CycleCalendarBoard({
    required this.compact,
    required this.nextPeriodRange,
    required this.fertileRange,
    required this.ovulationDay,
    required this.recordedPeriods,
    required this.predictionConfidence,
    required this.onOpenFullCalendar,
  });

  final bool compact;
  final DateTimeRange? nextPeriodRange;
  final DateTimeRange? fertileRange;
  final DateTime? ovulationDay;
  final List<DateTime> recordedPeriods;
  final String predictionConfidence;
  final VoidCallback onOpenFullCalendar;

  @override
  Widget build(BuildContext context) {
    final markers = _buildCycleMarkers(
      nextPeriodRange: nextPeriodRange,
      fertileRange: fertileRange,
      ovulationDay: ovulationDay,
      recordedPeriods: recordedPeriods,
    );

    return Container(
      padding: EdgeInsets.all(compact ? 18.0 : 22.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 18.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (compact) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Wrap(
                  spacing: 12.0,
                  runSpacing: 12.0,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    const Text(
                      'Calendário do ciclo',
                      style: TextStyle(
                        color: Color(0xFF241A33),
                        fontSize: 22.0,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    FilledButton.tonalIcon(
                      onPressed: onOpenFullCalendar,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFFFEEF4),
                        foregroundColor: const Color(0xFFC53E78),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18.0),
                        ),
                      ),
                      icon: const Icon(
                        Icons.calendar_month_rounded,
                        size: 18.0,
                      ),
                      label: const Text('Abrir completo'),
                    ),
                  ],
                ),
                const SizedBox(height: 6.0),
                Text(
                  _confidenceCaption(predictionConfidence),
                  style: const TextStyle(
                    color: Color(0xFF6D667D),
                    fontSize: 14.0,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12.0),
                _ConfidencePill(label: predictionConfidence),
              ],
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Calendário do ciclo',
                        style: TextStyle(
                          color: Color(0xFF241A33),
                          fontSize: 22.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      Text(
                        _confidenceCaption(predictionConfidence),
                        style: const TextStyle(
                          color: Color(0xFF6D667D),
                          fontSize: 14.0,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    _ConfidencePill(label: predictionConfidence),
                    const SizedBox(width: 10.0),
                    FilledButton.tonalIcon(
                      onPressed: onOpenFullCalendar,
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFFFFEEF4),
                        foregroundColor: const Color(0xFFC53E78),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(18.0),
                        ),
                      ),
                      icon: const Icon(
                        Icons.calendar_month_rounded,
                        size: 18.0,
                      ),
                      label: const Text('Abrir completo'),
                    ),
                  ],
                ),
              ],
            ),
          ],
          const SizedBox(height: 18.0),
          FlutterFlowCalendar(
            color: const Color(0xFFFF6F93),
            initialDate: nextPeriodRange?.start ?? DateTime.now(),
            weekFormat: false,
            weekStartsMonday: true,
            twoRowHeader: true,
            titleStyle: const TextStyle(
              color: Color(0xFF241A33),
              fontSize: 18.0,
              fontWeight: FontWeight.w800,
            ),
            dateStyle: const TextStyle(
              color: Color(0xFF332B41),
              fontWeight: FontWeight.w600,
            ),
            selectedDateStyle: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
            ),
            inactiveDateStyle: const TextStyle(
              color: Color(0xFFA69DB3),
            ),
            dayOfWeekStyle: const TextStyle(
              color: Color(0xFF8A829A),
              fontWeight: FontWeight.w600,
            ),
            rowHeight: compact ? 46.0 : 54.0,
            locale: 'pt_BR',
            markers: markers,
          ),
          const SizedBox(height: 14.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FA),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Text(
              'Navegue pelos meses deslizando para os lados ou toque em "Abrir completo" para ver o calendário em destaque.',
              style: const TextStyle(
                color: Color(0xFF6D667D),
                fontSize: 13.5,
                height: 1.45,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(height: 14.0),
          Wrap(
            spacing: 10.0,
            runSpacing: 10.0,
            children: const [
              _LegendChip(
                color: Color(0xFFFF6F93),
                label: 'Menstruação prevista',
              ),
              _LegendChip(
                color: Color(0xFFB7A9C8),
                label: 'Registrado',
              ),
              _LegendChip(
                color: Color(0xFF8B74FF),
                label: 'Período fértil',
              ),
              _LegendChip(
                color: Color(0xFF241A33),
                label: 'Ovulação provável',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _CycleHistoryCard extends StatelessWidget {
  const _CycleHistoryCard({
    required this.userInfo,
    required this.compact,
    required this.estimatedCycleLength,
    required this.predictionConfidence,
    required this.onRegisterTap,
    required this.onEditTap,
  });

  final UserMainInformationsRecord userInfo;
  final bool compact;
  final int estimatedCycleLength;
  final String predictionConfidence;
  final Future<void> Function() onRegisterTap;
  final Future<void> Function() onEditTap;

  @override
  Widget build(BuildContext context) {
    final history = _mergeAndSortMenstrualHistory(
      userInfo.historicoMenstruacoes,
      userInfo.dataUltimaMenstruacao,
      null,
    ).reversed.take(6).toList();

    return Container(
      padding: EdgeInsets.all(compact ? 18.0 : 22.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.94),
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x100E0A1F),
            blurRadius: 18.0,
            offset: Offset(0.0, 12.0),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (compact) ...[
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Histórico menstrual vivo',
                  style: TextStyle(
                    color: Color(0xFF241A33),
                    fontSize: 22.0,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 6.0),
                Text(
                  'O app está aprendendo com ${history.length} registro(s). Hoje ele estima $estimatedCycleLength dias, mas vai refinando essa previsão a cada novo ciclo.',
                  style: const TextStyle(
                    color: Color(0xFF6D667D),
                    fontSize: 14.0,
                    height: 1.45,
                  ),
                ),
                const SizedBox(height: 12.0),
                _ConfidencePill(label: predictionConfidence),
              ],
            ),
          ] else ...[
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Histórico menstrual vivo',
                        style: TextStyle(
                          color: Color(0xFF241A33),
                          fontSize: 22.0,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 6.0),
                      Text(
                        'O app está aprendendo com ${history.length} registro(s). Hoje ele estima $estimatedCycleLength dias, mas vai refinando essa previsão a cada novo ciclo.',
                        style: const TextStyle(
                          color: Color(0xFF6D667D),
                          fontSize: 14.0,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                _ConfidencePill(label: predictionConfidence),
              ],
            ),
          ],
          const SizedBox(height: 18.0),
          if (history.isEmpty)
            const Text(
              'Ainda não há registros suficientes. Com 2 ou 3 ciclos registrados, a previsão já começa a ficar muito mais personalizada.',
              style: TextStyle(
                color: Color(0xFF8A829A),
                fontSize: 14.0,
                height: 1.45,
              ),
            )
          else
            Wrap(
              spacing: 10.0,
              runSpacing: 10.0,
              children: history
                  .map(
                    (date) => Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14.0,
                        vertical: 10.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF7F3FB),
                        borderRadius: BorderRadius.circular(999.0),
                      ),
                      child: Text(
                        dateTimeFormat('d/M/y', date),
                        style: const TextStyle(
                          color: Color(0xFF4C445A),
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  )
                  .toList(),
            ),
          const SizedBox(height: 18.0),
          Wrap(
            spacing: 12.0,
            runSpacing: 12.0,
            children: [
              FilledButton.icon(
                onPressed: onRegisterTap,
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFFF6F93),
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18.0,
                    vertical: 16.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                icon: const Icon(Icons.add_rounded),
                label: const Text('Registrar menstruação'),
              ),
              OutlinedButton.icon(
                onPressed: onEditTap,
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xFF241A33),
                  side: const BorderSide(color: Color(0x33241A33)),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 18.0,
                    vertical: 16.0,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18.0),
                  ),
                ),
                icon: const Icon(Icons.tune_rounded),
                label: const Text('Gerenciar histórico'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ExpandedCycleCalendarSheet extends StatelessWidget {
  const _ExpandedCycleCalendarSheet({
    required this.nextPeriodRange,
    required this.fertileRange,
    required this.ovulationDay,
    required this.recordedPeriods,
    required this.predictionConfidence,
  });

  final DateTimeRange? nextPeriodRange;
  final DateTimeRange? fertileRange;
  final DateTime? ovulationDay;
  final List<DateTime> recordedPeriods;
  final String predictionConfidence;

  @override
  Widget build(BuildContext context) {
    final markers = _buildCycleMarkers(
      nextPeriodRange: nextPeriodRange,
      fertileRange: fertileRange,
      ovulationDay: ovulationDay,
      recordedPeriods: recordedPeriods,
    );
    final compact = MediaQuery.sizeOf(context).width < 700.0;

    return Container(
      height: MediaQuery.sizeOf(context).height * 0.9,
      decoration: const BoxDecoration(
        color: Color(0xFFF7F3FB),
        borderRadius: BorderRadius.vertical(top: Radius.circular(34.0)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            compact ? 18.0 : 24.0,
            16.0,
            compact ? 18.0 : 24.0,
            24.0,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 48.0,
                  height: 5.0,
                  decoration: BoxDecoration(
                    color: const Color(0xFFD5CBDD),
                    borderRadius: BorderRadius.circular(999.0),
                  ),
                ),
              ),
              const SizedBox(height: 18.0),
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'Calendário menstrual completo',
                          style: TextStyle(
                            color: Color(0xFF241A33),
                            fontSize: 24.0,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 6.0),
                        Text(
                          _confidenceCaption(predictionConfidence),
                          style: const TextStyle(
                            color: Color(0xFF6D667D),
                            fontSize: 14.0,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: const Color(0xFF352B46),
                  ),
                ],
              ),
              const SizedBox(height: 16.0),
              Wrap(
                spacing: 10.0,
                runSpacing: 10.0,
                children: [
                  _ConfidencePill(label: predictionConfidence),
                  if (_formatRange(nextPeriodRange) != null)
                    _MiniPill(
                      label: 'Menstruação: ${_formatRange(nextPeriodRange)!}',
                    ),
                  if (_formatRange(fertileRange) != null)
                    _MiniPill(
                      label: 'Fértil: ${_formatRange(fertileRange)!}',
                    ),
                  if (_formatDate(ovulationDay) != null)
                    _MiniPill(
                      label: 'Ovulação: ${_formatDate(ovulationDay)!}',
                    ),
                ],
              ),
              const SizedBox(height: 18.0),
              Expanded(
                child: Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(compact ? 16.0 : 20.0),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.96),
                    borderRadius: BorderRadius.circular(28.0),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x120E0A1F),
                        blurRadius: 22.0,
                        offset: Offset(0.0, 14.0),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      FlutterFlowCalendar(
                        color: const Color(0xFFFF6F93),
                        initialDate: nextPeriodRange?.start ?? DateTime.now(),
                        weekFormat: false,
                        weekStartsMonday: true,
                        twoRowHeader: true,
                        titleStyle: const TextStyle(
                          color: Color(0xFF241A33),
                          fontSize: 20.0,
                          fontWeight: FontWeight.w800,
                        ),
                        dateStyle: const TextStyle(
                          color: Color(0xFF332B41),
                          fontWeight: FontWeight.w600,
                        ),
                        selectedDateStyle: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                        inactiveDateStyle: const TextStyle(
                          color: Color(0xFFA69DB3),
                        ),
                        dayOfWeekStyle: const TextStyle(
                          color: Color(0xFF8A829A),
                          fontWeight: FontWeight.w600,
                        ),
                        rowHeight: compact ? 46.0 : 56.0,
                        locale: 'pt_BR',
                        markers: markers,
                      ),
                      const SizedBox(height: 18.0),
                      Wrap(
                        spacing: 10.0,
                        runSpacing: 10.0,
                        children: const [
                          _LegendChip(
                            color: Color(0xFFFF6F93),
                            label: 'Menstruação prevista',
                          ),
                          _LegendChip(
                            color: Color(0xFFB7A9C8),
                            label: 'Registrado',
                          ),
                          _LegendChip(
                            color: Color(0xFF8B74FF),
                            label: 'Período fértil',
                          ),
                          _LegendChip(
                            color: Color(0xFF241A33),
                            label: 'Ovulação provável',
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€
// CYCLE RING CARD — hero visual principal
// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _CycleRingCard extends StatelessWidget {
  const _CycleRingCard({
    required this.userInfo,
    required this.cycleDay,
    required this.estimatedCycleLength,
    required this.phase,
    required this.daysToNext,
    required this.delayDays,
    required this.progress,
    required this.nextPeriod,
    required this.predictedPeriodRange,
    required this.fertileRange,
    required this.ovulationDay,
    required this.predictionConfidence,
    required this.compact,
    required this.onRegisterTap,
    required this.onEditTap,
  });

  final UserMainInformationsRecord userInfo;
  final int? cycleDay;
  final int estimatedCycleLength;
  final String phase;
  final int? daysToNext;
  final int delayDays;
  final double progress;
  final DateTime? nextPeriod;
  final DateTimeRange? predictedPeriodRange;
  final DateTimeRange? fertileRange;
  final DateTime? ovulationDay;
  final String predictionConfidence;
  final bool compact;
  final VoidCallback onRegisterTap;
  final Future<void> Function() onEditTap;

  Color get _phaseColor {
    switch (phase) {
      case 'Menstrual':
        return const Color(0xFFFF6F93);
      case 'Folicular':
        return const Color(0xFFFF9EBB);
      case 'Ovulacao':
        return const Color(0xFF8B74FF);
      case 'Lutea':
        return const Color(0xFF5E9ED6);
      case 'Atraso':
        return const Color(0xFFFFA647);
      default:
        return const Color(0xFFFF9EBB);
    }
  }

  String get _phaseLabel {
    switch (phase) {
      case 'Menstrual':
        return 'Fase Menstrual';
      case 'Folicular':
        return 'Fase Folicular';
      case 'Ovulacao':
        return 'Ovulação';
      case 'Lutea':
        return 'Fase Lútea';
      case 'Atraso':
        return 'Possível atraso';
      default:
        return 'Ciclo em andamento';
    }
  }

  String _countdownLabel() {
    if (delayDays > 0) {
      return '$delayDays dia${delayDays == 1 ? '' : 's'} de atraso';
    }
    if (daysToNext == null) return 'calculando...';
    if (daysToNext == 0) return 'hoje!';
    return 'em $daysToNext dia${daysToNext == 1 ? '' : 's'}';
  }

  @override
  Widget build(BuildContext context) {
    final phaseColor = _phaseColor;
    final ringSize = compact ? 192.0 : 232.0;

    return Container(
      padding: EdgeInsets.all(compact ? 20.0 : 26.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.97),
        borderRadius: BorderRadius.circular(32.0),
        border: Border.all(color: Colors.white.withValues(alpha: 0.94)),
        boxShadow: [
          BoxShadow(
            color: phaseColor.withValues(alpha: 0.12),
            blurRadius: 36.0,
            offset: const Offset(0.0, 20.0),
          ),
          const BoxShadow(
            color: Color(0x0C0E0A1F),
            blurRadius: 18.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        children: [
          // Cabeçalho: fase + botão editar
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: phaseColor.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(999.0),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      width: 8.0,
                      height: 8.0,
                      decoration: BoxDecoration(
                        color: phaseColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                    const SizedBox(width: 8.0),
                    Text(
                      _phaseLabel,
                      style: TextStyle(
                        color: phaseColor,
                        fontWeight: FontWeight.w700,
                        fontSize: 13.0,
                      ),
                    ),
                  ],
                ),
              ),
              Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(14.0),
                  onTap: onEditTap,
                  child: Container(
                    padding: const EdgeInsets.all(10.0),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F0FA),
                      borderRadius: BorderRadius.circular(14.0),
                    ),
                    child: const Icon(
                      Icons.tune_rounded,
                      size: 20.0,
                      color: Color(0xFF352B46),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 28.0),

          // Anel circular animado
          Center(
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0.0, end: progress.clamp(0.0, 1.0)),
              duration: const Duration(milliseconds: 1400),
              curve: Curves.easeOutCubic,
              builder: (context, value, child) {
                return SizedBox(
                  width: ringSize,
                  height: ringSize,
                  child: CustomPaint(
                    painter: _CycleRingPainter(
                      progress: value,
                      color: phaseColor,
                    ),
                    child: child,
                  ),
                );
              },
              child: Center(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      cycleDay?.toString() ?? '-',
                      style: TextStyle(
                        color: const Color(0xFF241A33),
                        fontSize: compact ? 54.0 : 66.0,
                        fontWeight: FontWeight.w900,
                        height: 1.0,
                        letterSpacing: -2.0,
                      ),
                    ),
                    const SizedBox(height: 4.0),
                    const Text(
                      'dia do ciclo',
                      style: TextStyle(
                        color: Color(0xFF8A829A),
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 14.0),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12.0,
                        vertical: 6.0,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F0FA),
                        borderRadius: BorderRadius.circular(999.0),
                      ),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(
                          begin: 0.0,
                          end: progress.clamp(0.0, 1.0),
                        ),
                        duration: const Duration(milliseconds: 1400),
                        builder: (context, value, _) {
                          return Text(
                            _countdownLabel(),
                            style: TextStyle(
                              color: phaseColor,
                              fontSize: 12.0,
                              fontWeight: FontWeight.w800,
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 28.0),

          // 3 métricas: próxima, fértil, ovulação
          _CycleRingStats(
            nextPeriod: nextPeriod,
            fertileRange: fertileRange,
            ovulationDay: ovulationDay,
            compact: compact,
          ),
          const SizedBox(height: 20.0),

          // Chip de confiança
          Align(
            alignment: Alignment.centerLeft,
            child: _ConfidencePill(label: predictionConfidence),
          ),
          const SizedBox(height: 16.0),

          // Botão registrar menstruação
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: onRegisterTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF241A33),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16.0),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              icon: const Icon(Icons.add_rounded, size: 18.0),
              label: const Text(
                'Registrar menstruação',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CycleRingStats extends StatelessWidget {
  const _CycleRingStats({
    required this.nextPeriod,
    required this.fertileRange,
    required this.ovulationDay,
    required this.compact,
  });

  final DateTime? nextPeriod;
  final DateTimeRange? fertileRange;
  final DateTime? ovulationDay;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final items = [
      _RingStatItem(
        icon: Icons.water_drop_rounded,
        label: 'Próxima',
        value: _formatDate(nextPeriod) ?? '-',
        color: const Color(0xFFFF6F93),
      ),
      _RingStatItem(
        icon: Icons.eco_rounded,
        label: 'Fértil',
        value: _formatRange(fertileRange) ?? '-',
        color: const Color(0xFF8B74FF),
      ),
      _RingStatItem(
        icon: Icons.track_changes_rounded,
        label: 'Ovulação',
        value: _formatDate(ovulationDay) ?? '-',
        color: const Color(0xFF5E9ED6),
      ),
    ];

    return Container(
      padding: EdgeInsets.symmetric(
        vertical: compact ? 14.0 : 18.0,
        horizontal: compact ? 8.0 : 12.0,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFF8F5FC),
        borderRadius: BorderRadius.circular(22.0),
      ),
      child: Row(
        children: [
          for (var i = 0; i < items.length; i++) ...[
            Expanded(child: _RingStatCell(item: items[i], compact: compact)),
            if (i < items.length - 1)
              Container(
                width: 1.0,
                height: 44.0,
                color: const Color(0xFFE3DCF0),
              ),
          ],
        ],
      ),
    );
  }
}

class _RingStatItem {
  const _RingStatItem({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  final IconData icon;
  final String label;
  final String value;
  final Color color;
}

class _RingStatCell extends StatelessWidget {
  const _RingStatCell({required this.item, required this.compact});

  final _RingStatItem item;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 34.0,
          height: 34.0,
          decoration: BoxDecoration(
            color: item.color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(12.0),
          ),
          child: Icon(item.icon, color: item.color, size: 18.0),
        ),
        const SizedBox(height: 8.0),
        Text(
          item.label,
          style: const TextStyle(
            color: Color(0xFF8A829A),
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4.0),
        Text(
          item.value,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: const Color(0xFF241A33),
            fontSize: compact ? 12.5 : 13.5,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }
}

class _CycleRingPainter extends CustomPainter {
  const _CycleRingPainter({
    required this.progress,
    required this.color,
  });

  final double progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.shortestSide / 2) - 16.0;
    const strokeWidth = 14.0;

    // Track (trilha cinza suave)
    final trackPaint = Paint()
      ..color = color.withValues(alpha: 0.10)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    if (progress <= 0) return;

    // Glow difuso atrás do arco
    final glowPaint = Paint()
      ..color = color.withValues(alpha: 0.07)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 14.0
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 10.0);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      glowPaint,
    );

    // Arco principal
    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -math.pi / 2,
      2 * math.pi * progress,
      false,
      progressPaint,
    );

    // Ponto brilhante no final do arco
    final angle = -math.pi / 2 + 2 * math.pi * progress;
    final dotX = center.dx + radius * math.cos(angle);
    final dotY = center.dy + radius * math.sin(angle);
    final dotPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
    canvas.drawCircle(Offset(dotX, dotY), strokeWidth / 2 - 1, dotPaint);
    final dotRingPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(Offset(dotX, dotY), strokeWidth / 2 - 1, dotRingPaint);
  }

  @override
  bool shouldRepaint(_CycleRingPainter oldDelegate) {
    return oldDelegate.progress != progress || oldDelegate.color != color;
  }
}

// â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€â”€

class _LegendChip extends StatelessWidget {
  const _LegendChip({
    required this.color,
    required this.label,
  });

  final Color color;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
      decoration: BoxDecoration(
        color: const Color(0xFFF7F3FB),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8.0,
            height: 8.0,
            decoration: BoxDecoration(
              color: color,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 8.0),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF4C445A),
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _ConfidencePill extends StatelessWidget {
  const _ConfidencePill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final color = _confidenceColor(label);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14.0, vertical: 10.0),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Text(
        'Confiança $label',
        style: TextStyle(
          color: color,
          fontWeight: FontWeight.w800,
        ),
      ),
    );
  }
}

class _NoUserInfoCard extends StatelessWidget {
  const _NoUserInfoCard({
    required this.title,
    required this.description,
    required this.secondaryDescription,
    required this.buttonLabel,
    required this.onTap,
  });

  final String title;
  final String description;
  final String secondaryDescription;
  final String buttonLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final compact = MediaQuery.sizeOf(context).width < 760.0;

    return Container(
      padding: EdgeInsets.all(compact ? 20.0 : 24.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.92),
        borderRadius: BorderRadius.circular(30.0),
        boxShadow: const [
          BoxShadow(
            color: Color(0x120E0A1F),
            blurRadius: 20.0,
            offset: Offset(0.0, 14.0),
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
              color: const Color(0xFFFFEEF4),
              borderRadius: BorderRadius.circular(999.0),
            ),
            child: const Text(
              'Configuração inicial',
              style: TextStyle(
                color: Color(0xFFC53E78),
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
          const SizedBox(height: 16.0),
          Container(
            width: 54.0,
            height: 54.0,
            decoration: BoxDecoration(
              color: const Color(0xFFFFEEF4),
              borderRadius: BorderRadius.circular(18.0),
            ),
            child: const Icon(
              Icons.favorite_rounded,
              color: Color(0xFFC53E78),
            ),
          ),
          const SizedBox(height: 16.0),
          Text(
            title,
            style: TextStyle(
              color: Color(0xFF241A33),
              fontSize: compact ? 22.0 : 24.0,
              fontWeight: FontWeight.w800,
            ),
          ),
          const SizedBox(height: 10.0),
          Text(
            description,
            style: const TextStyle(
              color: Color(0xFF6D667D),
              fontSize: 15.0,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 8.0),
          Text(
            secondaryDescription,
            style: const TextStyle(
              color: Color(0xFF8A829A),
              fontSize: 13.0,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 16.0),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14.0),
            decoration: BoxDecoration(
              color: const Color(0xFFF8F3FA),
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ChecklistLine(label: 'Última menstruação'),
                SizedBox(height: 8.0),
                _ChecklistLine(
                    label: 'Estimativa inicial do ciclo e do sangramento'),
                SizedBox(height: 8.0),
                _ChecklistLine(label: 'Fabricante e lote do DIU'),
              ],
            ),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onTap,
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFF241A33),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20.0,
                  vertical: 16.0,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0),
                ),
              ),
              child: Text(buttonLabel),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChecklistLine extends StatelessWidget {
  const _ChecklistLine({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 8.0,
          height: 8.0,
          decoration: const BoxDecoration(
            color: Color(0xFFFF6F93),
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 10.0),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              color: Color(0xFF5C546A),
              fontSize: 13.0,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ],
    );
  }
}

class _EditButton extends StatelessWidget {
  const _EditButton({required this.onTap});

  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return FilledButton.icon(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        backgroundColor: const Color(0xFF241A33),
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 16.0),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18.0),
        ),
      ),
      icon: const Icon(Icons.edit_rounded, size: 18.0),
      label: const Text('Editar informações'),
    );
  }
}

class _MiniPill extends StatelessWidget {
  const _MiniPill({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 9.0),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(999.0),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: Color(0xFF4C445A),
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SheetTile extends StatelessWidget {
  const _SheetTile({
    required this.label,
    required this.subtitle,
    required this.icon,
    required this.onTap,
    this.color,
  });

  final String label;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final tileColor = color;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10.0),
      child: Material(
        color: tileColor != null
            ? tileColor.withValues(alpha: 0.15)
            : Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18.0),
        child: InkWell(
          borderRadius: BorderRadius.circular(18.0),
          onTap: onTap,
          child: Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 16.0, vertical: 16.0),
            child: Row(
              children: [
                Container(
                  width: 44.0,
                  height: 44.0,
                  decoration: BoxDecoration(
                    color: tileColor != null
                        ? tileColor.withValues(alpha: 0.2)
                        : Colors.white.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14.0),
                  ),
                  child:
                      Icon(icon, color: tileColor ?? Colors.white, size: 22.0),
                ),
                const SizedBox(width: 12.0),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TextStyle(
                          color: tileColor ?? Colors.white,
                          fontSize: 16.0,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4.0),
                      Text(
                        subtitle,
                        style: const TextStyle(
                          color: Color(0xFFE6DEEF),
                          fontSize: 12.5,
                          height: 1.35,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 16.0,
                  color: Color(0xFFE6DEEF),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

String _fallback(String value, String fallback) {
  return value.trim().isEmpty ? fallback : value.trim();
}

String? _formatDate(DateTime? date) {
  if (date == null) {
    return null;
  }
  return dateTimeFormat('d/M/y', date);
}

String? _formatRange(DateTimeRange? range) {
  if (range == null) {
    return null;
  }
  return '${dateTimeFormat('d/M', range.start)} - ${dateTimeFormat('d/M', range.end)}';
}

List<DateTime> _daysInRange(DateTimeRange? range) {
  if (range == null) {
    return const [];
  }

  final days = <DateTime>[];
  var current = DateTime(range.start.year, range.start.month, range.start.day);
  final end = DateTime(range.end.year, range.end.month, range.end.day);

  while (!current.isAfter(end)) {
    days.add(current);
    current = current.add(const Duration(days: 1));
  }

  return days;
}

List<FlutterFlowCalendarMarker> _buildCycleMarkers({
  required DateTimeRange? nextPeriodRange,
  required DateTimeRange? fertileRange,
  required DateTime? ovulationDay,
  required List<DateTime> recordedPeriods,
}) {
  return <FlutterFlowCalendarMarker>[
    ...recordedPeriods.map(
      (day) => FlutterFlowCalendarMarker(
        date: DateTime(day.year, day.month, day.day),
        color: const Color(0xFFB7A9C8),
      ),
    ),
    ..._daysInRange(nextPeriodRange).map(
      (day) => FlutterFlowCalendarMarker(
        date: day,
        color: const Color(0xFFFF6F93),
      ),
    ),
    ..._daysInRange(fertileRange).map(
      (day) => FlutterFlowCalendarMarker(
        date: day,
        color: const Color(0xFF8B74FF),
      ),
    ),
    if (ovulationDay != null)
      FlutterFlowCalendarMarker(
        date: ovulationDay,
        color: const Color(0xFF241A33),
      ),
  ];
}

Color _confidenceColor(String confidence) {
  switch (confidence) {
    case 'Alta':
      return const Color(0xFF3DB38C);
    case 'Média':
      return const Color(0xFFFFA647);
    default:
      return const Color(0xFFC85B88);
  }
}

String _confidenceCaption(String confidence) {
  switch (confidence) {
    case 'Alta':
      return 'A previsão está alta porque o histórico recente parece consistente e a variação do ciclo está baixa.';
    case 'Média':
      return 'A previsão está média: o app já tem base para estimar, mas ainda existe alguma oscilação entre os ciclos.';
    default:
      return 'A previsão ainda está baixa. Quanto mais datas reais de menstruação forem registradas, melhor o app fica.';
  }
}

List<DateTime> _mergeAndSortMenstrualHistory(
  List<DateTime> history,
  DateTime? currentLastPeriod,
  DateTime? newDate,
) {
  final normalized = <DateTime>[
    ...history.map((date) => DateTime(date.year, date.month, date.day)),
    if (currentLastPeriod != null)
      DateTime(
        currentLastPeriod.year,
        currentLastPeriod.month,
        currentLastPeriod.day,
      ),
    if (newDate != null)
      DateTime(
        newDate.year,
        newDate.month,
        newDate.day,
      ),
  ];

  final unique = <DateTime>[];
  for (final date in normalized) {
    if (!unique.any((item) => item.isAtSameMomentAs(date))) {
      unique.add(date);
    }
  }

  unique.sort((a, b) => a.compareTo(b));
  if (unique.length > 12) {
    return unique.sublist(unique.length - 12);
  }
  return unique;
}

// ─────────────────────────────────────────────────────────────────────────────
// DIU REMOVAL ALERT BANNER
// ─────────────────────────────────────────────────────────────────────────────

class _DiuRemovalAlert extends StatelessWidget {
  const _DiuRemovalAlert({required this.daysToRemoval});

  final int daysToRemoval;

  @override
  Widget build(BuildContext context) {
    final bodyText = daysToRemoval <= 30
        ? 'Está chegando a hora de agendar a consulta de remoção ou renovação do DIU.'
        : 'Considere agendar uma consulta nos próximos meses para a remoção do DIU.';

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFFFF3E0), Color(0xFFFFF8E1)],
        ),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(
          color: const Color(0xFFFFCC02).withValues(alpha: 0.4),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.event_available_rounded,
                color: Color(0xFFE65100),
                size: 22,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'DIU com remoção prevista em $daysToRemoval dias',
                  style: const TextStyle(
                    color: Color(0xFFE65100),
                    fontWeight: FontWeight.w800,
                    fontSize: 15,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            bodyText,
            style: const TextStyle(
              color: Color(0xFF5D4037),
              fontSize: 13.5,
              height: 1.45,
              fontWeight: FontWeight.w600,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () {},
              child: const Text(
                'Lembrar depois',
                style: TextStyle(
                  color: Color(0xFFE65100),
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────
// CLIPBOARD EXPORT BUTTON
// ─────────────────────────────────────────────────────────────────────────────

class _ExportHistoryButton extends StatelessWidget {
  const _ExportHistoryButton({
    required this.userInfo,
    required this.nextPeriod,
  });

  final UserMainInformationsRecord userInfo;
  final DateTime? nextPeriod;

  static String _buildExportText(
    UserMainInformationsRecord userInfo,
    DateTime? nextPeriod,
  ) {
    final today = dateTimeFormat('dd/MM/yyyy', DateTime.now());

    String fmtDate(DateTime? date) =>
        date != null ? dateTimeFormat('dd/MM/yyyy', date) : 'Não informada';

    final lastPeriod = fmtDate(userInfo.dataUltimaMenstruacao);
    final nextPeriodStr = nextPeriod != null
        ? dateTimeFormat('dd/MM/yyyy', nextPeriod)
        : 'Não calculada';

    final history = _mergeAndSortMenstrualHistory(
      userInfo.historicoMenstruacoes,
      userInfo.dataUltimaMenstruacao,
      null,
    ).reversed.take(12).toList();

    final historyLines = history.isEmpty
        ? '  • Nenhum registro'
        : history
            .map((d) => '  • ${dateTimeFormat("dd/MM/yyyy", d)}')
            .join('\n');

    final cycleLength =
        userInfo.qtdDiasCiclo > 0 ? '${userInfo.qtdDiasCiclo}' : '28';
    final fabricante = userInfo.fabricante.trim().isNotEmpty
        ? userInfo.fabricante
        : 'Não informado';
    final lote =
        userInfo.lote.trim().isNotEmpty ? userInfo.lote : 'Não informado';

    return '''=== DIU ConecTa — Histórico da Paciente ===
Data: $today

📅 CICLO ATUAL
• Última menstruação: $lastPeriod
• Duração estimada do ciclo: $cycleLength dias
• Próxima menstruação prevista: $nextPeriodStr
• Sangramento médio: ${userInfo.duracaoMenstruacaoMedia} dias

🔩 INFORMAÇÕES DO DIU
• Fabricante/Modelo: $fabricante
• Lote: $lote
• Data de colocação: ${fmtDate(userInfo.dataColocacao)}
• Previsão de remoção: ${fmtDate(userInfo.dataPrevistaRemocao)}

📋 HISTÓRICO DE MENSTRUAÇÕES
$historyLines

Gerado pelo app DIU ConecTa''';
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton.icon(
        onPressed: () async {
          final exportText = _buildExportText(userInfo, nextPeriod);
          await Clipboard.setData(ClipboardData(text: exportText));
          if (context.mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Histórico copiado! Cole no WhatsApp ou email da sua clínica.',
                ),
                duration: Duration(seconds: 4),
              ),
            );
          }
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFF6B4E8D),
          side: const BorderSide(color: Color(0xFFCEB8E8)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
        icon: const Icon(Icons.share_rounded),
        label: const Text(
          'Exportar histórico para clínica',
          style: TextStyle(fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}
