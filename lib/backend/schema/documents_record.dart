import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class DocumentsRecord extends FirestoreRecord {
  DocumentsRecord._(
    super.reference,
    super.data,
  ) {
    _initializeFields();
  }

  // "document_name" field.
  String? _documentName;
  String get documentName => _documentName ?? '';
  bool hasDocumentName() => _documentName != null;

  // "document_id" field.
  String? _documentId;
  String get documentId => _documentId ?? '';
  bool hasDocumentId() => _documentId != null;

  // "document_type" field.
  String? _documentType;
  String get documentType => _documentType ?? '';
  bool hasDocumentType() => _documentType != null;

  // "document_expires_on" field.
  DateTime? _documentExpiresOn;
  DateTime? get documentExpiresOn => _documentExpiresOn;
  bool hasDocumentExpiresOn() => _documentExpiresOn != null;

  // "document_upload_timestamp" field.
  DateTime? _documentUploadTimestamp;
  DateTime? get documentUploadTimestamp => _documentUploadTimestamp;
  bool hasDocumentUploadTimestamp() => _documentUploadTimestamp != null;

  // "document_owner_id" field.
  DocumentReference? _documentOwnerId;
  DocumentReference? get documentOwnerId => _documentOwnerId;
  bool hasDocumentOwnerId() => _documentOwnerId != null;

  // "document_image" field.
  String? _documentImage;
  String get documentImage => _documentImage ?? '';
  bool hasDocumentImage() => _documentImage != null;

  void _initializeFields() {
    _documentName = snapshotData['document_name'] as String?;
    _documentId = snapshotData['document_id'] as String?;
    _documentType = snapshotData['document_type'] as String?;
    _documentExpiresOn = snapshotData['document_expires_on'] as DateTime?;
    _documentUploadTimestamp =
        snapshotData['document_upload_timestamp'] as DateTime?;
    _documentOwnerId = snapshotData['document_owner_id'] as DocumentReference?;
    _documentImage = snapshotData['document_image'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('Documents');

  static Stream<DocumentsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => DocumentsRecord.fromSnapshot(s));

  static Future<DocumentsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => DocumentsRecord.fromSnapshot(s));

  static DocumentsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      DocumentsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static DocumentsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      DocumentsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'DocumentsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is DocumentsRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createDocumentsRecordData({
  String? documentName,
  String? documentId,
  String? documentType,
  DateTime? documentExpiresOn,
  DateTime? documentUploadTimestamp,
  DocumentReference? documentOwnerId,
  String? documentImage,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'document_name': documentName,
      'document_id': documentId,
      'document_type': documentType,
      'document_expires_on': documentExpiresOn,
      'document_upload_timestamp': documentUploadTimestamp,
      'document_owner_id': documentOwnerId,
      'document_image': documentImage,
    }.withoutNulls,
  );

  return firestoreData;
}

class DocumentsRecordDocumentEquality implements Equality<DocumentsRecord> {
  const DocumentsRecordDocumentEquality();

  @override
  bool equals(DocumentsRecord? e1, DocumentsRecord? e2) {
    return e1?.documentName == e2?.documentName &&
        e1?.documentId == e2?.documentId &&
        e1?.documentType == e2?.documentType &&
        e1?.documentExpiresOn == e2?.documentExpiresOn &&
        e1?.documentUploadTimestamp == e2?.documentUploadTimestamp &&
        e1?.documentOwnerId == e2?.documentOwnerId &&
        e1?.documentImage == e2?.documentImage;
  }

  @override
  int hash(DocumentsRecord? e) => const ListEquality().hash([
        e?.documentName,
        e?.documentId,
        e?.documentType,
        e?.documentExpiresOn,
        e?.documentUploadTimestamp,
        e?.documentOwnerId,
        e?.documentImage
      ]);

  @override
  bool isValidKey(Object? o) => o is DocumentsRecord;
}
