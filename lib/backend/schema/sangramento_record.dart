import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SangramentoRecord extends FirestoreRecord {
  SangramentoRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "intensidade" field.
  String? _intensidade;
  String get intensidade => _intensidade ?? '';
  bool hasIntensidade() => _intensidade != null;

  // "duracao" field.
  int? _duracao;
  int get duracao => _duracao ?? 0;
  bool hasDuracao() => _duracao != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "sangrUserReference" field.
  List<DocumentReference>? _sangrUserReference;
  List<DocumentReference> get sangrUserReference =>
      _sangrUserReference ?? const [];
  bool hasSangrUserReference() => _sangrUserReference != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  void _initializeFields() {
    _intensidade = snapshotData['intensidade'] as String?;
    _duracao = castToType<int>(snapshotData['duracao']);
    _comment = snapshotData['comment'] as String?;
    _sangrUserReference = getDataList(snapshotData['sangrUserReference']);
    _data = snapshotData['data'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('sangramento');

  static Stream<SangramentoRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SangramentoRecord.fromSnapshot(s));

  static Future<SangramentoRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SangramentoRecord.fromSnapshot(s));

  static SangramentoRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SangramentoRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SangramentoRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SangramentoRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SangramentoRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SangramentoRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSangramentoRecordData({
  String? intensidade,
  int? duracao,
  String? comment,
  DateTime? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'intensidade': intensidade,
      'duracao': duracao,
      'comment': comment,
      'data': data,
    }.withoutNulls,
  );

  return firestoreData;
}

class SangramentoRecordDocumentEquality implements Equality<SangramentoRecord> {
  const SangramentoRecordDocumentEquality();

  @override
  bool equals(SangramentoRecord? e1, SangramentoRecord? e2) {
    const listEquality = ListEquality();
    return e1?.intensidade == e2?.intensidade &&
        e1?.duracao == e2?.duracao &&
        e1?.comment == e2?.comment &&
        listEquality.equals(e1?.sangrUserReference, e2?.sangrUserReference) &&
        e1?.data == e2?.data;
  }

  @override
  int hash(SangramentoRecord? e) => const ListEquality().hash(
      [e?.intensidade, e?.duracao, e?.comment, e?.sangrUserReference, e?.data]);

  @override
  bool isValidKey(Object? o) => o is SangramentoRecord;
}
