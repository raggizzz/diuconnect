import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PremadeExamRecord extends FirestoreRecord {
  PremadeExamRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  // "local" field.
  String? _local;
  String get local => _local ?? '';
  bool hasLocal() => _local != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "otherExamUserReference" field.
  List<DocumentReference>? _otherExamUserReference;
  List<DocumentReference> get otherExamUserReference =>
      _otherExamUserReference ?? const [];
  bool hasOtherExamUserReference() => _otherExamUserReference != null;

  void _initializeFields() {
    _data = snapshotData['data'] as DateTime?;
    _local = snapshotData['local'] as String?;
    _comment = snapshotData['comment'] as String?;
    _title = snapshotData['title'] as String?;
    _otherExamUserReference =
        getDataList(snapshotData['otherExamUserReference']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('premadeExam');

  static Stream<PremadeExamRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PremadeExamRecord.fromSnapshot(s));

  static Future<PremadeExamRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PremadeExamRecord.fromSnapshot(s));

  static PremadeExamRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PremadeExamRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PremadeExamRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PremadeExamRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PremadeExamRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PremadeExamRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPremadeExamRecordData({
  DateTime? data,
  String? local,
  String? comment,
  String? title,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data': data,
      'local': local,
      'comment': comment,
      'title': title,
    }.withoutNulls,
  );

  return firestoreData;
}

class PremadeExamRecordDocumentEquality implements Equality<PremadeExamRecord> {
  const PremadeExamRecordDocumentEquality();

  @override
  bool equals(PremadeExamRecord? e1, PremadeExamRecord? e2) {
    const listEquality = ListEquality();
    return e1?.data == e2?.data &&
        e1?.local == e2?.local &&
        e1?.comment == e2?.comment &&
        e1?.title == e2?.title &&
        listEquality.equals(
            e1?.otherExamUserReference, e2?.otherExamUserReference);
  }

  @override
  int hash(PremadeExamRecord? e) => const ListEquality().hash(
      [e?.data, e?.local, e?.comment, e?.title, e?.otherExamUserReference]);

  @override
  bool isValidKey(Object? o) => o is PremadeExamRecord;
}
