import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ExameRecord extends FirestoreRecord {
  ExameRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "data" field.
  DateTime? _data;
  DateTime? get data => _data;
  bool hasData() => _data != null;

  // "tipo" field.
  String? _tipo;
  String get tipo => _tipo ?? '';
  bool hasTipo() => _tipo != null;

  // "local" field.
  String? _local;
  String get local => _local ?? '';
  bool hasLocal() => _local != null;

  // "comment" field.
  String? _comment;
  String get comment => _comment ?? '';
  bool hasComment() => _comment != null;

  // "exameUserReference" field.
  List<DocumentReference>? _exameUserReference;
  List<DocumentReference> get exameUserReference =>
      _exameUserReference ?? const [];
  bool hasExameUserReference() => _exameUserReference != null;

  void _initializeFields() {
    _data = snapshotData['data'] as DateTime?;
    _tipo = snapshotData['tipo'] as String?;
    _local = snapshotData['local'] as String?;
    _comment = snapshotData['comment'] as String?;
    _exameUserReference = getDataList(snapshotData['exameUserReference']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('exame');

  static Stream<ExameRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => ExameRecord.fromSnapshot(s));

  static Future<ExameRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => ExameRecord.fromSnapshot(s));

  static ExameRecord fromSnapshot(DocumentSnapshot snapshot) => ExameRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static ExameRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ExameRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ExameRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is ExameRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createExameRecordData({
  DateTime? data,
  String? tipo,
  String? local,
  String? comment,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'data': data,
      'tipo': tipo,
      'local': local,
      'comment': comment,
    }.withoutNulls,
  );

  return firestoreData;
}

class ExameRecordDocumentEquality implements Equality<ExameRecord> {
  const ExameRecordDocumentEquality();

  @override
  bool equals(ExameRecord? e1, ExameRecord? e2) {
    const listEquality = ListEquality();
    return e1?.data == e2?.data &&
        e1?.tipo == e2?.tipo &&
        e1?.local == e2?.local &&
        e1?.comment == e2?.comment &&
        listEquality.equals(e1?.exameUserReference, e2?.exameUserReference);
  }

  @override
  int hash(ExameRecord? e) => const ListEquality()
      .hash([e?.data, e?.tipo, e?.local, e?.comment, e?.exameUserReference]);

  @override
  bool isValidKey(Object? o) => o is ExameRecord;
}
