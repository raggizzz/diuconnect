import 'package:d_i_u_conecta/flutter_flow/custom_functions.dart' as functions;
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('retorna null quando a data base nao existe', () {
    expect(functions.calcularProximaMenstruacao(null), isNull);
    expect(functions.calcularPeriodoFertil(null), isNull);
    expect(functions.calcularDiaAtualDoCiclo(null), isNull);
  });

  test('usa a duracao do ciclo informada para prever a proxima menstruacao',
      () {
    final hoje = DateTime.now();
    final dataUltimaMenstruacao = hoje.subtract(const Duration(days: 33));
    final esperado = DateTime(
      dataUltimaMenstruacao.year,
      dataUltimaMenstruacao.month,
      dataUltimaMenstruacao.day,
    ).add(const Duration(days: 34));

    expect(
      functions.calcularProximaMenstruacao(dataUltimaMenstruacao, 34),
      esperado,
    );
  });

  test('calcula o periodo fertil a partir da proxima menstruacao prevista', () {
    final hoje = DateTime.now();
    final dataUltimaMenstruacao = hoje.subtract(const Duration(days: 10));
    final proximaMenstruacao =
        functions.calcularProximaMenstruacao(dataUltimaMenstruacao, 28)!;
    final periodoFertil =
        functions.calcularPeriodoFertil(dataUltimaMenstruacao, 28)!;
    final ovulacaoProvavel =
        proximaMenstruacao.subtract(const Duration(days: 14));

    expect(
      periodoFertil,
      DateTimeRange(
        start: ovulacaoProvavel.subtract(const Duration(days: 5)),
        end: ovulacaoProvavel.add(const Duration(days: 1)),
      ),
    );
  });

  test('informa o dia atual dentro do ciclo', () {
    final hoje = DateTime.now();
    final dataUltimaMenstruacao = hoje.subtract(const Duration(days: 8));

    expect(
      functions.calcularDiaAtualDoCiclo(dataUltimaMenstruacao, 28),
      9,
    );
  });

  test('aprende com o historico recente e prioriza os ciclos mais novos', () {
    final hoje = DateTime.now();
    final historico = [
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 88)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 64)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 34)),
      DateTime(hoje.year, hoje.month, hoje.day),
    ];

    expect(
      functions.calcularDuracaoCicloEstimada(
        historico.last,
        26,
        historico,
      ),
      30,
    );
  });

  test('marca confianca alta quando o historico recente esta estavel', () {
    final hoje = DateTime.now();
    final historico = [
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 140)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 112)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 84)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 56)),
      DateTime(hoje.year, hoje.month, hoje.day)
          .subtract(const Duration(days: 28)),
    ];

    expect(
      functions.calcularConfiancaPrevisao(
        historico.last,
        null,
        historico,
      ),
      'Alta',
    );
  });
}
