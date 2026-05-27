import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ConsultaRecord extends FirestoreRecord {
  ConsultaRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "consultaUserReference" field.
  List<DocumentReference>? _consultaUserReference;
  List<DocumentReference> get consultaUserReference =>
      _consultaUserReference ?? const [];
  bool hasConsultaUserReference() => _consultaUserReference != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  void _initializeFields() {
    _data = snapshotData['data'] as DateTime?;
    _comment = snapshotData['comment'] as String?;
    _consultaUserReference = getDataList(snapshotData['consultaUserReference']);
    _title = snapshotData['title'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('consulta');

  static Stream<ConsultaRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ConsultaRecord.fromSnapshot(s));

  static Future<ConsultaRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ConsultaRecord.fromSnapshot(s));

  static ConsultaRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ConsultaRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ConsultaRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ConsultaRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ConsultaRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ConsultaRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createConsultaRecordData({
  DateTime? data,
  String? comment,
  String? title,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data': data,
      'comment': comment,
      'title': title,
    }.withoutNulls,
  );

  return firestoreData;
}

class ConsultaRecordDocumentEquality implements Equality<ConsultaRecord> {
  const ConsultaRecordDocumentEquality();

  @override
  bool equals(ConsultaRecord? e1, ConsultaRecord? e2) {
    const listEquality = ListEquality();
    return e1?.data == e2?.data &&
        e1?.comment == e2?.comment &&
        listEquality.equals(
            e1?.consultaUserReference, e2?.consultaUserReference) &&
        e1?.title == e2?.title;
  }

  @override
  int hash(ConsultaRecord? e) => const ListEquality()
      .hash([e?.data, e?.comment, e?.consultaUserReference, e?.title]);

  @override
  bool isValidKey(Object? o) => o is ConsultaRecord;
}
