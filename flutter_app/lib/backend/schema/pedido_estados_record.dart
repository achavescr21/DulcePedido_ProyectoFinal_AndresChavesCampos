import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidoEstadosRecord extends FirestoreRecord {
  PedidoEstadosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "pedidoId" field.
  String? _pedidoId;
  String get pedidoId => _pedidoId ?? '';
  bool hasPedidoId() => _pedidoId != null;

  // "pedidoRef" field.
  DocumentReference? _pedidoRef;
  DocumentReference? get pedidoRef => _pedidoRef;
  bool hasPedidoRef() => _pedidoRef != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "fecha" field.
  DateTime? _fecha;
  DateTime? get fecha => _fecha;
  bool hasFecha() => _fecha != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _pedidoId = snapshotData['pedidoId'] as String?;
    _pedidoRef = snapshotData['pedidoRef'] as DocumentReference?;
    _estado = snapshotData['estado'] as String?;
    _fecha = snapshotData['fecha'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedido_estados');

  static Stream<PedidoEstadosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidoEstadosRecord.fromSnapshot(s));

  static Future<PedidoEstadosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidoEstadosRecord.fromSnapshot(s));

  static PedidoEstadosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidoEstadosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidoEstadosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidoEstadosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidoEstadosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidoEstadosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidoEstadosRecordData({
  String? uid,
  String? pedidoId,
  DocumentReference? pedidoRef,
  String? estado,
  DateTime? fecha,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'pedidoId': pedidoId,
      'pedidoRef': pedidoRef,
      'estado': estado,
      'fecha': fecha,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidoEstadosRecordDocumentEquality
    implements Equality<PedidoEstadosRecord> {
  const PedidoEstadosRecordDocumentEquality();

  @override
  bool equals(PedidoEstadosRecord? e1, PedidoEstadosRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.pedidoId == e2?.pedidoId &&
        e1?.pedidoRef == e2?.pedidoRef &&
        e1?.estado == e2?.estado &&
        e1?.fecha == e2?.fecha;
  }

  @override
  int hash(PedidoEstadosRecord? e) => const ListEquality()
      .hash([e?.uid, e?.pedidoId, e?.pedidoRef, e?.estado, e?.fecha]);

  @override
  bool isValidKey(Object? o) => o is PedidoEstadosRecord;
}
