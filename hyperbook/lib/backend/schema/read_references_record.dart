import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';
import 'index.dart';

class ReadReferencesRecord extends FirestoreRecord {
  ReadReferencesRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "chapter" field.
  DocumentReference? _chapter;
  DocumentReference? get chapter => _chapter;
  bool hasChapter() => _chapter != null;

  // "readStateIndex" field.
  int? _readStateIndex;
  int get readStateIndex => _readStateIndex ?? 0;
  bool hasReadStateIndex() => _readStateIndex != null;

  // "hyperbook" field.
  DocumentReference? _hyperbook;
  DocumentReference? get hyperbook => _hyperbook;
  bool hasHyperbook() => _hyperbook != null;

  // "canRead" field.
  bool? _canRead;
  bool get canRead => _canRead ?? false;
  bool hasCanRead() => _canRead != null;

  // "canWrite" field.
  bool? _canWrite;
  bool get canWrite => _canWrite ?? false;
  bool hasCanWrite() => _canWrite != null;

  // "canComment" field.
  bool? _canComment;
  bool get canComment => _canComment ?? false;
  bool hasCanComment() => _canComment != null;

  // "xCoord" field.
  double? _xCoord;
  double get xCoord => _xCoord ?? 0.0;
  bool hasXCoord() => _xCoord != null;

  // "yCoord" field.
  double? _yCoord;
  double get yCoord => _yCoord ?? 0.0;
  bool hasYCoord() => _yCoord != null;

  // "role" field.
  String? _role;
  String get role => _role ?? '';
  bool hasRole() => _role != null;

  // "canInsertLink" field.
  bool? _canInsertLink;
  bool get canInsertLink => _canInsertLink ?? false;
  bool hasCanInsertLink() => _canInsertLink != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _chapter = snapshotData['chapter'] as DocumentReference?;
    _readStateIndex = castToType<int>(snapshotData['readStateIndex']);
    _hyperbook = snapshotData['hyperbook'] as DocumentReference?;
    _canRead = castToType<bool>(snapshotData['canRead']);
    _canWrite = castToType<bool>(snapshotData['canWrite']);
    _canComment = castToType<bool>(snapshotData['canComment']);
    _xCoord = castToType<double>(snapshotData['xCoord']);
    _yCoord = castToType<double>(snapshotData['yCoord']);
    _role = snapshotData['role'] as String?;
    _canInsertLink = castToType<bool>(snapshotData['canInsertLink']);
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('readReferences')
          : FirebaseFirestore.instance.collectionGroup('readReferences');

  static DocumentReference createDoc(DocumentReference parent) =>
      parent.collection('readReferences').doc();

  static Stream<ReadReferencesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((DocumentSnapshot<Object?> s) =>
          ReadReferencesRecord.fromSnapshot(s));

  static Future<ReadReferencesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((DocumentSnapshot<Object?> s) =>
          ReadReferencesRecord.fromSnapshot(s));

  static ReadReferencesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      ReadReferencesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data()! as Map<String, dynamic>),
      );

  static ReadReferencesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      ReadReferencesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'ReadReferencesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(Object other) =>
      other is ReadReferencesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createReadReferencesRecordData({
  DocumentReference? chapter,
  int? readStateIndex,
  DocumentReference? hyperbook,
  bool? canRead,
  bool? canWrite,
  bool? canComment,
  double? xCoord,
  double? yCoord,
  String? role,
  bool? canInsertLink,
}) {
  final Map<String, dynamic> firestoreData = mapToFirestore(
    <String, dynamic>{
      'chapter': chapter,
      'readStateIndex': readStateIndex,
      'hyperbook': hyperbook,
      'canRead': canRead,
      'canWrite': canWrite,
      'canComment': canComment,
      'xCoord': xCoord,
      'yCoord': yCoord,
      'role': role,
      'canInsertLink': canInsertLink,
    }.withoutNulls,
  );

  return firestoreData;
}

class ReadReferencesRecordDocumentEquality
    implements Equality<ReadReferencesRecord> {
  const ReadReferencesRecordDocumentEquality();

  @override
  bool equals(ReadReferencesRecord? e1, ReadReferencesRecord? e2) {
    return e1?.chapter == e2?.chapter &&
        e1?.readStateIndex == e2?.readStateIndex &&
        e1?.hyperbook == e2?.hyperbook &&
        e1?.canRead == e2?.canRead &&
        e1?.canWrite == e2?.canWrite &&
        e1?.canComment == e2?.canComment &&
        e1?.xCoord == e2?.xCoord &&
        e1?.yCoord == e2?.yCoord &&
        e1?.role == e2?.role &&
         e1?.canInsertLink == e2?.canInsertLink;
  }

  @override
  int hash(ReadReferencesRecord? e) =>
      const ListEquality().hash([e?.chapter, e?.readStateIndex, e?.hyperbook]);

  @override
  bool isValidKey(Object? o) => o is ReadReferencesRecord;
}
