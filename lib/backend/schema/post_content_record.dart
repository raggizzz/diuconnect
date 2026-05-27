import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PostContentRecord extends FirestoreRecord {
  PostContentRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "Title" field.
  String? _title;
  String get title => _title ?? '';
  bool hasTitle() => _title != null;

  // "Body1" field.
  String? _body1;
  String get body1 => _body1 ?? '';
  bool hasBody1() => _body1 != null;

  // "Body2" field.
  String? _body2;
  String get body2 => _body2 ?? '';
  bool hasBody2() => _body2 != null;

  // "PostIndex" field.
  int? _postIndex;
  int get postIndex => _postIndex ?? 0;
  bool hasPostIndex() => _postIndex != null;

  // "editTime" field.
  DateTime? _editTime;
  DateTime? get editTime => _editTime;
  bool hasEditTime() => _editTime != null;

  // "personWhoEdited" field.
  String? _personWhoEdited;
  String get personWhoEdited => _personWhoEdited ?? '';
  bool hasPersonWhoEdited() => _personWhoEdited != null;

  // "isItBookmarked" field.
  List<DocumentReference>? _isItBookmarked;
  List<DocumentReference> get isItBookmarked => _isItBookmarked ?? const [];
  bool hasIsItBookmarked() => _isItBookmarked != null;

  // "img" field.
  String? _img;
  String get img => _img ?? '';
  bool hasImg() => _img != null;

  // "banner" field.
  String? _banner;
  String get banner => _banner ?? '';
  bool hasBanner() => _banner != null;

  void _initializeFields() {
    _title = snapshotData['Title'] as String?;
    _body1 = snapshotData['Body1'] as String?;
    _body2 = snapshotData['Body2'] as String?;
    _postIndex = castToType<int>(snapshotData['PostIndex']);
    _editTime = snapshotData['editTime'] as DateTime?;
    _personWhoEdited = snapshotData['personWhoEdited'] as String?;
    _isItBookmarked = getDataList(snapshotData['isItBookmarked']);
    _img = snapshotData['img'] as String?;
    _banner = snapshotData['banner'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('post_content');

  static Stream<PostContentRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PostContentRecord.fromSnapshot(s));

  static Future<PostContentRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PostContentRecord.fromSnapshot(s));

  static PostContentRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PostContentRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PostContentRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PostContentRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PostContentRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PostContentRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPostContentRecordData({
  String? title,
  String? body1,
  String? body2,
  int? postIndex,
  DateTime? editTime,
  String? personWhoEdited,
  String? img,
  String? banner,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'Title': title,
      'Body1': body1,
      'Body2': body2,
      'PostIndex': postIndex,
      'editTime': editTime,
      'personWhoEdited': personWhoEdited,
      'img': img,
      'banner': banner,
    }.withoutNulls,
  );

  return firestoreData;
}

class PostContentRecordDocumentEquality implements Equality<PostContentRecord> {
  const PostContentRecordDocumentEquality();

  @override
  bool equals(PostContentRecord? e1, PostContentRecord? e2) {
    const listEquality = ListEquality();
    return e1?.title == e2?.title &&
        e1?.body1 == e2?.body1 &&
        e1?.body2 == e2?.body2 &&
        e1?.postIndex == e2?.postIndex &&
        e1?.editTime == e2?.editTime &&
        e1?.personWhoEdited == e2?.personWhoEdited &&
        listEquality.equals(e1?.isItBookmarked, e2?.isItBookmarked) &&
        e1?.img == e2?.img &&
        e1?.banner == e2?.banner;
  }

  @override
  int hash(PostContentRecord? e) => const ListEquality().hash([
        e?.title,
        e?.body1,
        e?.body2,
        e?.postIndex,
        e?.editTime,
        e?.personWhoEdited,
        e?.isItBookmarked,
        e?.img,
        e?.banner
      ]);

  @override
  bool isValidKey(Object? o) => o is PostContentRecord;
}
