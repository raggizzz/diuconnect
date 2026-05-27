import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AutoexameRecord extends FirestoreRecord {
  AutoexameRecord._(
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

  // "autoexameUserReference" field.
  List<DocumentReference>? _autoexameUserReference;
  List<DocumentReference> get autoexameUserReference =>
      _autoexameUserReference ?? const [];
  bool hasAutoexameUserReference() => _autoexameUserReference != null;

  // "title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  void _initializeFields() {
    _data = snapshotData['data'] as DateTime?;
    _comment = snapshotData['comment'] as String?;
    _autoexameUserReference =
        getDataList(snapshotData['autoexameUserReference']);
    _title = snapshotData['title'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('autoexame');

  static Stream<AutoexameRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AutoexameRecord.fromSnapshot(s));

  static Future<AutoexameRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AutoexameRecord.fromSnapshot(s));

  static AutoexameRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AutoexameRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AutoexameRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AutoexameRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AutoexameRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AutoexameRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createAutoexameRecordData({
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

class AutoexameRecordDocumentEquality implements Equality<AutoexameRecord> {
  const AutoexameRecordDocumentEquality();

  @override
  bool equals(AutoexameRecord? e1, AutoexameRecord? e2) {
    const listEquality = ListEquality();
    return e1?.data == e2?.data &&
        e1?.comment == e2?.comment &&
        listEquality.equals(
            e1?.autoexameUserReference, e2?.autoexameUserReference) &&
        e1?.title == e2?.title;
  }

  @override
  int hash(AutoexameRecord? e) => const ListEquality()
      .hash([e?.data, e?.comment, e?.autoexameUserReference, e?.title]);

  @override
  bool isValidKey(Object? o) => o is AutoexameRecord;
}
