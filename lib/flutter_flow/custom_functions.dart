import 'dart:math' as math;

import 'package:flutter/material.dart';

int _resolverDuracaoCiclo(int? qtdDiasCiclo) {
  if (qtdDiasCiclo == null || qtdDiasCiclo < 20) {
    return 28;
  }

  return qtdDiasCiclo > 45 ? 45 : qtdDiasCiclo;
}

int _resolverDuracaoMenstruacao(int? duracaoMenstruacaoMedia) {
  if (duracaoMenstruacaoMedia == null || duracaoMenstruacaoMedia < 2) {
    return 5;
  }

  return duracaoMenstruacaoMedia > 10 ? 10 : duracaoMenstruacaoMedia;
}

DateTime? _normalizarData(DateTime? value) {
  if (value == null) {
    return null;
  }

  return DateTime(value.year, value.month, value.day);
}

List<DateTime> _normalizarHistoricoMenstrual(
  List<DateTime>? historicoMenstruacoes,
  DateTime? dataUltimaMenstruacao,
) {
  final datas = <DateTime>[
    if (dataUltimaMenstruacao != null)
      DateTime(
        dataUltimaMenstruacao.year,
        dataUltimaMenstruacao.month,
        dataUltimaMenstruacao.day,
      ),
    ...?historicoMenstruacoes?.map(
      (date) => DateTime(date.year, date.month, date.day),
    ),
  ];

  final unicas = <DateTime>[];
  for (final data in datas) {
    if (!unicas.any((item) => item.isAtSameMomentAs(data))) {
      unicas.add(data);
    }
  }

  unicas.sort((a, b) => a.compareTo(b));
  return unicas;
}

DateTime? _ultimoRegistroMenstrual(
  DateTime? dataUltimaMenstruacao,
  List<DateTime>? historicoMenstruacoes,
) {
  final historico = _normalizarHistoricoMenstrual(
    historicoMenstruacoes,
    dataUltimaMenstruacao,
  );
  if (historico.isEmpty) {
    return _normalizarData(dataUltimaMenstruacao);
  }

  return historico.last;
}

List<int> _calcularIntervalosDeCiclo(List<DateTime> historico) {
  if (historico.length < 2) {
    return const [];
  }

  final intervalos = <int>[];
  for (var index = 1; index < historico.length; index++) {
    final intervalo = historico[index].difference(historico[index - 1]).inDays;
    if (intervalo >= 20 && intervalo <= 45) {
      intervalos.add(intervalo);
    }
  }

  return intervalos;
}

List<int> _recortarIntervalosRecentes(
  List<int> intervalos, {
  int maxItens = 6,
}) {
  if (intervalos.length <= maxItens) {
    return intervalos;
  }

  return intervalos.sublist(intervalos.length - maxItens);
}

List<int> _obterIntervalosRecentesDoHistorico(
  DateTime? dataUltimaMenstruacao,
  List<DateTime>? historicoMenstruacoes,
) {
  return _recortarIntervalosRecentes(
    _calcularIntervalosDeCiclo(
      _normalizarHistoricoMenstrual(
        historicoMenstruacoes,
        dataUltimaMenstruacao,
      ),
    ),
  );
}

double _calcularMediaPonderadaIntervalos(List<int> intervalos) {
  if (intervalos.isEmpty) {
    return 28;
  }

  final recentes = _recortarIntervalosRecentes(intervalos);
  var somaPonderada = 0.0;
  var somaPesos = 0.0;

  for (var index = 0; index < recentes.length; index++) {
    final peso = 1.0 + ((index + 1) / recentes.length) * 1.6;
    somaPonderada += recentes[index] * peso;
    somaPesos += peso;
  }

  return somaPonderada / somaPesos;
}

double _calcularDesvioPadrao(List<int> intervalos) {
  if (intervalos.length < 2) {
    return 0;
  }

  final recentes = _recortarIntervalosRecentes(intervalos);
  final media =
      recentes.reduce((acumulado, item) => acumulado + item) / recentes.length;
  final somaQuadrados = recentes.fold<double>(
    0,
    (acumulado, item) => acumulado + math.pow(item - media, 2),
  );

  return math.sqrt(somaQuadrados / recentes.length);
}

int _resolverDuracaoCicloEstimado(
  DateTime? dataUltimaMenstruacao,
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
) {
  final duracaoManualValida =
      qtdDiasCiclo != null && qtdDiasCiclo >= 20 && qtdDiasCiclo <= 45
          ? qtdDiasCiclo
          : null;
  final intervalos = _obterIntervalosRecentesDoHistorico(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );

  if (intervalos.isEmpty) {
    return _resolverDuracaoCiclo(duracaoManualValida);
  }

  final mediaPonderada = _calcularMediaPonderadaIntervalos(intervalos);
  if (duracaoManualValida == null || intervalos.length >= 3) {
    return mediaPonderada.round().clamp(20, 45);
  }

  final fatorHistorico = intervalos.length / 3;
  final combinado = (mediaPonderada * fatorHistorico) +
      (duracaoManualValida * (1 - fatorHistorico));
  return combinado.round().clamp(20, 45);
}

int _calcularVariacaoCicloInterna(
  DateTime? dataUltimaMenstruacao,
  List<DateTime>? historicoMenstruacoes,
) {
  final intervalos = _obterIntervalosRecentesDoHistorico(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );

  if (intervalos.length < 2) {
    return 0;
  }

  return intervalos.reduce(math.max) - intervalos.reduce(math.min);
}

DateTime? _proximaMenstruacaoBase(
  DateTime? dataUltimaMenstruacao,
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
) {
  final ultimaMenstruacao = _ultimoRegistroMenstrual(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  if (ultimaMenstruacao == null) {
    return null;
  }

  final duracaoCiclo = _resolverDuracaoCicloEstimado(
    ultimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  final hoje = _normalizarData(DateTime.now())!;

  if (ultimaMenstruacao.isAfter(hoje)) {
    return ultimaMenstruacao;
  }

  final diasPassados = hoje.difference(ultimaMenstruacao).inDays;
  var ciclos = (diasPassados / duracaoCiclo).ceil();
  if (ciclos < 1) ciclos = 1;
  var proximaMenstruacao =
      ultimaMenstruacao.add(Duration(days: ciclos * duracaoCiclo));
  if (!proximaMenstruacao.isAfter(hoje)) {
    proximaMenstruacao =
        proximaMenstruacao.add(Duration(days: duracaoCiclo));
  }
  return proximaMenstruacao;
}

int calcularDuracaoCicloEstimada(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  return _resolverDuracaoCicloEstimado(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
}

DateTime? calcularProximaMenstruacao(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  return _proximaMenstruacaoBase(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
}

DateTimeRange? calcularPeriodoFertil(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final proximaMenstruacao = calcularProximaMenstruacao(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (proximaMenstruacao == null) {
    return null;
  }

  final variacao = _calcularVariacaoCicloInterna(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );

  // Padrão Flo: 5 dias antes da ovulação + 1 dia depois
  // Ciclos irregulares (variação > 7 dias): janela expandida
  final diasAntes = variacao > 7 ? 6 : 5;
  final diasDepois = variacao > 7 ? 2 : 1;

  final ovulacao = proximaMenstruacao.subtract(const Duration(days: 14));
  final inicio = ovulacao.subtract(Duration(days: diasAntes));
  final fim = ovulacao.add(Duration(days: diasDepois));

  return DateTimeRange(
    start: DateTime(inicio.year, inicio.month, inicio.day),
    end: DateTime(fim.year, fim.month, fim.day),
  );
}

int? calcularDiaAtualDoCiclo(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final ultimaMenstruacao = _ultimoRegistroMenstrual(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  if (ultimaMenstruacao == null) {
    return null;
  }

  final hojeSemHorario = _normalizarData(DateTime.now())!;

  if (ultimaMenstruacao.isAfter(hojeSemHorario)) {
    return 1;
  }

  return hojeSemHorario.difference(ultimaMenstruacao).inDays + 1;
}

DateTime? calcularOvulacaoProvavel(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final proximaMenstruacao = calcularProximaMenstruacao(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (proximaMenstruacao == null) {
    return null;
  }

  final ovulacao = proximaMenstruacao.subtract(const Duration(days: 14));
  return DateTime(ovulacao.year, ovulacao.month, ovulacao.day);
}

DateTimeRange? calcularFaixaMenstruacaoPrevista(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  int? duracaoMenstruacaoMedia,
  List<DateTime>? historicoMenstruacoes,
]) {
  final proximaMenstruacao = calcularProximaMenstruacao(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (proximaMenstruacao == null) {
    return null;
  }

  final duracao = _resolverDuracaoMenstruacao(duracaoMenstruacaoMedia);
  final fim = proximaMenstruacao.add(Duration(days: duracao - 1));

  return DateTimeRange(
    start: proximaMenstruacao,
    end: DateTime(fim.year, fim.month, fim.day),
  );
}

int calcularVariacaoCiclo(
  DateTime? dataUltimaMenstruacao, [
  List<DateTime>? historicoMenstruacoes,
]) {
  return _calcularVariacaoCicloInterna(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
}

/// Fase atual do ciclo (estilo Flo): Menstrual, Folicular, Ovulacao, Lutea ou Atraso.
String calcularFaseDoCiclo(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  int? duracaoMenstruacaoMedia,
  List<DateTime>? historicoMenstruacoes,
]) {
  final diaAtual = calcularDiaAtualDoCiclo(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (diaAtual == null) return 'Desconhecida';

  final duracaoCiclo = _resolverDuracaoCicloEstimado(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  // Dia da ovulação contado a partir do início do ciclo (fase lútea = 14 dias fixos)
  final diaOvulacao = duracaoCiclo - 14;
  final duracaoSangramento = _resolverDuracaoMenstruacao(duracaoMenstruacaoMedia);

  if (diaAtual > duracaoCiclo) return 'Atraso';
  if (diaAtual <= duracaoSangramento) return 'Menstrual';
  if (diaAtual < diaOvulacao - 1) return 'Folicular';
  if (diaAtual <= diaOvulacao + 1) return 'Ovulacao';
  return 'Lutea';
}

/// Dias restantes para a próxima menstruação (valor positivo = faltam dias).
int? calcularDiasParaProximaMenstruacao(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final proximaMenstruacao = calcularProximaMenstruacao(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (proximaMenstruacao == null) return null;

  final hoje = _normalizarData(DateTime.now())!;
  return proximaMenstruacao.difference(hoje).inDays;
}

/// Dias de atraso em relação à menstruação esperada (0 se não houver atraso).
int calcularAtrasoEmDias(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final ultimaMenstruacao = _ultimoRegistroMenstrual(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  if (ultimaMenstruacao == null) return 0;

  final duracaoCiclo = _resolverDuracaoCicloEstimado(
    ultimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  final esperada = ultimaMenstruacao.add(Duration(days: duracaoCiclo));
  final hoje = _normalizarData(DateTime.now())!;
  if (!hoje.isAfter(esperada)) return 0;
  return hoje.difference(esperada).inDays;
}

/// Progresso do ciclo atual de 0.0 a 1.0 (para o anel visual).
double calcularProgressoCiclo(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  final diaAtual = calcularDiaAtualDoCiclo(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  if (diaAtual == null) return 0.0;

  final duracaoCiclo = calcularDuracaoCicloEstimada(
    dataUltimaMenstruacao,
    qtdDiasCiclo,
    historicoMenstruacoes,
  );
  return (diaAtual / duracaoCiclo).clamp(0.0, 1.0);
}

String calcularConfiancaPrevisao(
  DateTime? dataUltimaMenstruacao, [
  int? qtdDiasCiclo,
  List<DateTime>? historicoMenstruacoes,
]) {
  if (dataUltimaMenstruacao == null) {
    return 'Baixa';
  }

  final intervalos = _obterIntervalosRecentesDoHistorico(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  final variacao = _calcularVariacaoCicloInterna(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  final desvioPadrao = _calcularDesvioPadrao(intervalos);
  final ultimaMenstruacao = _ultimoRegistroMenstrual(
    dataUltimaMenstruacao,
    historicoMenstruacoes,
  );
  final hoje = _normalizarData(DateTime.now())!;
  final diasDesdeUltima = ultimaMenstruacao == null
      ? 9999
      : hoje.difference(ultimaMenstruacao).inDays;

  if (intervalos.length >= 4 &&
      variacao <= 4 &&
      desvioPadrao <= 2.5 &&
      diasDesdeUltima <= 90) {
    return 'Alta';
  }

  if ((intervalos.length >= 2 && variacao <= 8 && desvioPadrao <= 4.5) ||
      (qtdDiasCiclo != null && qtdDiasCiclo >= 20 && qtdDiasCiclo <= 45)) {
    return 'Média';
  }

  return 'Baixa';
}
