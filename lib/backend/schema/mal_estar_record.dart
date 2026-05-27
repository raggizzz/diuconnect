import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class MalEstarRecord extends FirestoreRecord {
  MalEstarRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "intensidade" field.
  String? _intensidade;
  String get intensidade => _intensidade ?? '';
  bool hasIntensidade() => _intensidade != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "malEstarUserReference" field.
  List<DocumentReference>? _malEstarUserReference;
  List<DocumentReference> get malEstarUserReference =>
      _malEstarUserReference ?? const [];
  bool hasMalEstarUserReference() => _malEstarUserReference != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  void _initializeFields() {
    _tipo = snapshotData['tipo'] as String?;
    _intensidade = snapshotData['intensidade'] as String?;
    _comment = snapshotData['comment'] as String?;
    _malEstarUserReference = getDataList(snapshotData['malEstarUserReference']);
    _data = snapshotData['data'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('malEstar');

  static Stream<MalEstarRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => MalEstarRecord.fromSnapshot(s));

  static Future<MalEstarRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => MalEstarRecord.fromSnapshot(s));

  static MalEstarRecord fromSnapshot(DocumentSnapshot snapshot) =>
      MalEstarRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static MalEstarRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      MalEstarRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'MalEstarRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is MalEstarRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createMalEstarRecordData({
  String? tipo,
  String? intensidade,
  String? comment,
  DateTime? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'tipo': tipo,
      'intensidade': intensidade,
      'comment': comment,
      'data': data,
    }.withoutNulls,
  );

  return firestoreData;
}

class MalEstarRecordDocumentEquality implements Equality<MalEstarRecord> {
  const MalEstarRecordDocumentEquality();

  @override
  bool equals(MalEstarRecord? e1, MalEstarRecord? e2) {
    const listEquality = ListEquality();
    return e1?.tipo == e2?.tipo &&
        e1?.intensidade == e2?.intensidade &&
        e1?.comment == e2?.comment &&
        listEquality.equals(
            e1?.malEstarUserReference, e2?.malEstarUserReference) &&
        e1?.data == e2?.data;
  }

  @override
  int hash(MalEstarRecord? e) => const ListEquality().hash(
      [e?.tipo, e?.intensidade, e?.comment, e?.malEstarUserReference, e?.data]);

  @override
  bool isValidKey(Object? o) => o is MalEstarRecord;
}
