import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ColicaRecord extends FirestoreRecord {
  ColicaRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "intensidade" field.
  String? _intensidade;
  String get intensidade => _intensidade ?? '';
  bool hasIntensidade() => _intensidade != null;

  // "localizacao" field.
  String? _localizacao;
  String get localizacao => _localizacao ?? '';
  bool hasLocalizacao() => _localizacao != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "colicaUserReference" field.
  List<DocumentReference>? _colicaUserReference;
  List<DocumentReference> get colicaUserReference =>
      _colicaUserReference ?? const [];
  bool hasColicaUserReference() => _colicaUserReference != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  void _initializeFields() {
    _intensidade = snapshotData['intensidade'] as String?;
    _localizacao = snapshotData['localizacao'] as String?;
    _comment = snapshotData['comment'] as String?;
    _colicaUserReference = getDataList(snapshotData['colicaUserReference']);
    _data = snapshotData['data'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('colica');

  static Stream<ColicaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ColicaRecord.fromSnapshot(s));

  static Future<ColicaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ColicaRecord.fromSnapshot(s));

  static ColicaRecord fromSnapshot(DocumentSnapshot snapshot) => ColicaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ColicaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ColicaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ColicaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ColicaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createColicaRecordData({
  String? intensidade,
  String? localizacao,
  String? comment,
  DateTime? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'intensidade': intensidade,
      'localizacao': localizacao,
      'comment': comment,
      'data': data,
    }.withoutNulls,
  );

  return firestoreData;
}

class ColicaRecordDocumentEquality implements Equality<ColicaRecord> {
  const ColicaRecordDocumentEquality();

  @override
  bool equals(ColicaRecord? e1, ColicaRecord? e2) {
    const listEquality = ListEquality();
    return e1?.intensidade == e2?.intensidade &&
        e1?.localizacao == e2?.localizacao &&
        e1?.comment == e2?.comment &&
        listEquality.equals(e1?.colicaUserReference, e2?.colicaUserReference) &&
        e1?.data == e2?.data;
  }

  @override
  int hash(ColicaRecord? e) => const ListEquality().hash([
        e?.intensidade,
        e?.localizacao,
        e?.comment,
        e?.colicaUserReference,
        e?.data
      ]);

  @override
  bool isValidKey(Object? o) => o is ColicaRecord;
}
