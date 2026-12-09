import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class RecursosRecord extends FirestoreRecord {
  RecursosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "clave" field.
  String? _clave;
  String get clave => _clave ?? '';
  bool hasClave() => _clave != null;

  // "texto" field.
  String? _texto;
  String get texto => _texto ?? '';
  bool hasTexto() => _texto != null;

  void _initializeFields() {
    _clave = snapshotData['clave'] as String?;
    _texto = snapshotData['texto'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('recursos');

  static Stream<RecursosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => RecursosRecord.fromSnapshot(s));

  static Future<RecursosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => RecursosRecord.fromSnapshot(s));

  static RecursosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      RecursosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static RecursosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      RecursosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'RecursosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is RecursosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createRecursosRecordData({
  String? clave,
  String? texto,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'clave': clave,
      'texto': texto,
    }.withoutNulls,
  );

  return firestoreData;
}

class RecursosRecordDocumentEquality implements Equality<RecursosRecord> {
  const RecursosRecordDocumentEquality();

  @override
  bool equals(RecursosRecord? e1, RecursosRecord? e2) {
    return e1?.clave == e2?.clave && e1?.texto == e2?.texto;
  }

  @override
  int hash(RecursosRecord? e) =>
      const ListEquality().hash([e?.clave, e?.texto]);

  @override
  bool isValidKey(Object? o) => o is RecursosRecord;
}
