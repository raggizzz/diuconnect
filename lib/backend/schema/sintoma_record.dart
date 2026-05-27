import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class SintomaRecord extends FirestoreRecord {
  SintomaRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "sintoma" field.
  String? _sintoma;
  String get sintoma => _sintoma ?? '';
  bool hasSintoma() => _sintoma != null;

  // "intensidade" field.
  String? _intensidade;
  String get intensidade => _intensidade ?? '';
  bool hasIntensidade() => _intensidade != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "sintomaUserReference" field.
  List<DocumentReference>? _sintomaUserReference;
  List<DocumentReference> get sintomaUserReference =>
      _sintomaUserReference ?? const [];
  bool hasSintomaUserReference() => _sintomaUserReference != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  void _initializeFields() {
    _sintoma = snapshotData['sintoma'] as String?;
    _intensidade = snapshotData['intensidade'] as String?;
    _comment = snapshotData['comment'] as String?;
    _sintomaUserReference = getDataList(snapshotData['sintomaUserReference']);
    _data = snapshotData['data'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('sintoma');

  static Stream<SintomaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => SintomaRecord.fromSnapshot(s));

  static Future<SintomaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => SintomaRecord.fromSnapshot(s));

  static SintomaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      SintomaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static SintomaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      SintomaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'SintomaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is SintomaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createSintomaRecordData({
  String? sintoma,
  String? intensidade,
  String? comment,
  DateTime? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'sintoma': sintoma,
      'intensidade': intensidade,
      'comment': comment,
      'data': data,
    }.withoutNulls,
  );

  return firestoreData;
}

class SintomaRecordDocumentEquality implements Equality<SintomaRecord> {
  const SintomaRecordDocumentEquality();

  @override
  bool equals(SintomaRecord? e1, SintomaRecord? e2) {
    const listEquality = ListEquality();
    return e1?.sintoma == e2?.sintoma &&
        e1?.intensidade == e2?.intensidade &&
        e1?.comment == e2?.comment &&
        listEquality.equals(
            e1?.sintomaUserReference, e2?.sintomaUserReference) &&
        e1?.data == e2?.data;
  }

  @override
  int hash(SintomaRecord? e) => const ListEquality().hash([
        e?.sintoma,
        e?.intensidade,
        e?.comment,
        e?.sintomaUserReference,
        e?.data
      ]);

  @override
  bool isValidKey(Object? o) => o is SintomaRecord;
}
