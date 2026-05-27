import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class UserMainInformationsRecord extends FirestoreRecord {
  UserMainInformationsRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "dataColocacao" field.
  DateTime? _dataColocacao;
  DateTime? get dataColocacao => _dataColocacao;
  bool hasDataColocacao() => _dataColocacao != null;

  // "dataPrevistaRemocao" field.
  DateTime? _dataPrevistaRemocao;
  DateTime? get dataPrevistaRemocao => _dataPrevistaRemocao;
  bool hasDataPrevistaRemocao() => _dataPrevistaRemocao != null;

  // "fabricante" field.
  String? _fabricante;
  String get fabricante => _fabricante ?? '';
  bool hasFabricante() => _fabricante != null;

  // "dataUltimaMenstruacao" field.
  DateTime? _dataUltimaMenstruacao;
  DateTime? get dataUltimaMenstruacao => _dataUltimaMenstruacao;
  bool hasDataUltimaMenstruacao() => _dataUltimaMenstruacao != null;

  // "qtdDiasCiclo" field.
  int? _qtdDiasCiclo;
  int get qtdDiasCiclo => _qtdDiasCiclo ?? 0;
  bool hasQtdDiasCiclo() => _qtdDiasCiclo != null;

  // "duracaoMenstruacaoMedia" field.
  int? _duracaoMenstruacaoMedia;
  int get duracaoMenstruacaoMedia => _duracaoMenstruacaoMedia ?? 5;
  bool hasDuracaoMenstruacaoMedia() => _duracaoMenstruacaoMedia != null;

  // "referenciaUsuario" field.
  List<DocumentReference>? _referenciaUsuario;
  List<DocumentReference> get referenciaUsuario =>
      _referenciaUsuario ?? const [];
  bool hasReferenciaUsuario() => _referenciaUsuario != null;

  // "historicoMenstruacoes" field.
  List<DateTime>? _historicoMenstruacoes;
  List<DateTime> get historicoMenstruacoes =>
      _historicoMenstruacoes ?? const [];
  bool hasHistoricoMenstruacoes() => _historicoMenstruacoes != null;

  // "comments" field.
  String? _comments;
  String get comments => _comments ?? '';
  bool hasComments() => _comments != null;

  // "lote" field.
  String? _lote;
  String get lote => _lote ?? '';
  bool hasLote() => _lote != null;

  void _initializeFields() {
    _dataColocacao = snapshotData['dataColocacao'] as DateTime?;
    _dataPrevistaRemocao = snapshotData['dataPrevistaRemocao'] as DateTime?;
    _fabricante = snapshotData['fabricante'] as String?;
    _dataUltimaMenstruacao = snapshotData['dataUltimaMenstruacao'] as DateTime?;
    _qtdDiasCiclo = castToType<int>(snapshotData['qtdDiasCiclo']);
    _duracaoMenstruacaoMedia =
        castToType<int>(snapshotData['duracaoMenstruacaoMedia']);
    _referenciaUsuario = getDataList(snapshotData['referenciaUsuario']);
    _historicoMenstruacoes = getDataList<DateTime>(
      snapshotData['historicoMenstruacoes'],
    );
    _comments = snapshotData['comments'] as String?;
    _lote = snapshotData['lote'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('user_main_informations');

  static Stream<UserMainInformationsRecord> getDocument(
          DocumentReference ref) =>
      ref.snapshots().map((s) => UserMainInformationsRecord.fromSnapshot(s));

  static Future<UserMainInformationsRecord> getDocumentOnce(
          DocumentReference ref) =>
      ref.get().then((s) => UserMainInformationsRecord.fromSnapshot(s));

  static UserMainInformationsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      UserMainInformationsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static UserMainInformationsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      UserMainInformationsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'UserMainInformationsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is UserMainInformationsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createUserMainInformationsRecordData({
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
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'dataColocacao': dataColocacao,
      'dataPrevistaRemocao': dataPrevistaRemocao,
      'fabricante': fabricante,
      'dataUltimaMenstruacao': dataUltimaMenstruacao,
      'qtdDiasCiclo': qtdDiasCiclo,
      'duracaoMenstruacaoMedia': duracaoMenstruacaoMedia,
      'comments': comments,
      'historicoMenstruacoes': historicoMenstruacoes,
      'lote': lote,
    }.withoutNulls,
  );

  return firestoreData;
}

class UserMainInformationsRecordDocumentEquality
    implements Equality<UserMainInformationsRecord> {
  const UserMainInformationsRecordDocumentEquality();

  @override
  bool equals(UserMainInformationsRecord? e1, UserMainInformationsRecord? e2) {
    const listEquality = ListEquality();
    return e1?.dataColocacao == e2?.dataColocacao &&
        e1?.dataPrevistaRemocao == e2?.dataPrevistaRemocao &&
        e1?.fabricante == e2?.fabricante &&
        e1?.dataUltimaMenstruacao == e2?.dataUltimaMenstruacao &&
        e1?.qtdDiasCiclo == e2?.qtdDiasCiclo &&
        e1?.duracaoMenstruacaoMedia == e2?.duracaoMenstruacaoMedia &&
        listEquality.equals(e1?.referenciaUsuario, e2?.referenciaUsuario) &&
        listEquality.equals(
            e1?.historicoMenstruacoes, e2?.historicoMenstruacoes) &&
        e1?.comments == e2?.comments &&
        e1?.lote == e2?.lote;
  }

  @override
  int hash(UserMainInformationsRecord? e) => const ListEquality().hash([
        e?.dataColocacao,
        e?.dataPrevistaRemocao,
        e?.fabricante,
        e?.dataUltimaMenstruacao,
        e?.qtdDiasCiclo,
        e?.duracaoMenstruacaoMedia,
        e?.referenciaUsuario,
        e?.historicoMenstruacoes,
        e?.comments,
        e?.lote
      ]);

  @override
  bool isValidKey(Object? o) => o is UserMainInformationsRecord;
}
