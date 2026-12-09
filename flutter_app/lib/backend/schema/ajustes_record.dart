import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class AjustesRecord extends FirestoreRecord {
  AjustesRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "clave" field.
  String? _clave;
  String get clave => _clave ?? '';
  bool hasClave() => _clave != null;

  // "instrucciones" field.
  String? _instrucciones;
  String get instrucciones => _instrucciones ?? '';
  bool hasInstrucciones() => _instrucciones != null;

  void _initializeFields() {
    _clave = snapshotData['clave'] as String?;
    _instrucciones = snapshotData['instrucciones'] as String?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('ajustes');

  static Stream<AjustesRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => AjustesRecord.fromSnapshot(s));

  static Future<AjustesRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => AjustesRecord.fromSnapshot(s));

  static AjustesRecord fromSnapshot(DocumentSnapshot snapshot) =>
      AjustesRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static AjustesRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      AjustesRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'AjustesRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is AjustesRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createAjustesRecordData({
  String? clave,
  String? instrucciones,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'clave': clave,
      'instrucciones': instrucciones,
    }.withoutNulls,
  );

  return firestoreData;
}

class AjustesRecordDocumentEquality implements Equality<AjustesRecord> {
  const AjustesRecordDocumentEquality();

  @override
  bool equals(AjustesRecord? e1, AjustesRecord? e2) {
    return e1?.clave == e2?.clave && e1?.instrucciones == e2?.instrucciones;
  }

  @override
  int hash(AjustesRecord? e) =>
      const ListEquality().hash([e?.clave, e?.instrucciones]);

  @override
  bool isValidKey(Object? o) => o is AjustesRecord;
}
