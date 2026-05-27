import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class EmotionalRecord extends FirestoreRecord {
  EmotionalRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "feeling" field.
  String? _feeling;
  String get feeling => _feeling ?? '';
  bool hasFeeling() => _feeling != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "emotionalUserReference" field.
  List<DocumentReference>? _emotionalUserReference;
  List<DocumentReference> get emotionalUserReference =>
      _emotionalUserReference ?? const [];
  bool hasEmotionalUserReference() => _emotionalUserReference != null;

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  void _initializeFields() {
    _feeling = snapshotData['feeling'] as String?;
    _comment = snapshotData['comment'] as String?;
    _emotionalUserReference =
        getDataList(snapshotData['emotionalUserReference']);
    _data = snapshotData['data'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('emotional');

  static Stream<EmotionalRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => EmotionalRecord.fromSnapshot(s));

  static Future<EmotionalRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => EmotionalRecord.fromSnapshot(s));

  static EmotionalRecord fromSnapshot(DocumentSnapshot snapshot) =>
      EmotionalRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static EmotionalRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      EmotionalRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'EmotionalRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is EmotionalRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createEmotionalRecordData({
  String? feeling,
  String? comment,
  DateTime? data,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'feeling': feeling,
      'comment': comment,
      'data': data,
    }.withoutNulls,
  );

  return firestoreData;
}

class EmotionalRecordDocumentEquality implements Equality<EmotionalRecord> {
  const EmotionalRecordDocumentEquality();

  @override
  bool equals(EmotionalRecord? e1, EmotionalRecord? e2) {
    const listEquality = ListEquality();
    return e1?.feeling == e2?.feeling &&
        e1?.comment == e2?.comment &&
        listEquality.equals(
            e1?.emotionalUserReference, e2?.emotionalUserReference) &&
        e1?.data == e2?.data;
  }

  @override
  int hash(EmotionalRecord? e) => const ListEquality()
      .hash([e?.feeling, e?.comment, e?.emotionalUserReference, e?.data]);

  @override
  bool isValidKey(Object? o) => o is EmotionalRecord;
}
