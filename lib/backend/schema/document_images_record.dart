import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DocumentImagesRecord extends FirestoreRecord {
  DocumentImagesRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "document_image_url" field.
  String? _documentImageUrl;
  String get documentImageUrl => _documentImageUrl ?? '';
  bool hasDocumentImageUrl() => _documentImageUrl != null;

  DocumentReference get parentReference => reference.parent.parent!;

  void _initializeFields() {
    _documentImageUrl = snapshotData['document_image_url'] as String?;
  }

  static Query<Map<String, dynamic>> collection([DocumentReference? parent]) =>
      parent != null
          ? parent.collection('documentImages')
          : FirebaseFirestore.instance.collectionGroup('documentImages');

  static DocumentReference createDoc(DocumentReference parent, {String? id}) =>
      parent.collection('documentImages').doc(id);

  static Stream<DocumentImagesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DocumentImagesRecord.fromSnapshot(s));

  static Future<DocumentImagesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DocumentImagesRecord.fromSnapshot(s));

  static DocumentImagesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DocumentImagesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DocumentImagesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DocumentImagesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DocumentImagesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DocumentImagesRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDocumentImagesRecordData({
  String? documentImageUrl,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'document_image_url': documentImageUrl,
    }.withoutNulls,
  );

  return firestoreData;
}

class DocumentImagesRecordDocumentEquality
    implements Equality<DocumentImagesRecord> {
  const DocumentImagesRecordDocumentEquality();

  @override
  bool equals(DocumentImagesRecord? e1, DocumentImagesRecord? e2) {
    return e1?.documentImageUrl == e2?.documentImageUrl;
  }

  @override
  int hash(DocumentImagesRecord? e) =>
      const ListEquality().hash([e?.documentImageUrl]);

  @override
  bool isValidKey(Object? o) => o is DocumentImagesRecord;
}
