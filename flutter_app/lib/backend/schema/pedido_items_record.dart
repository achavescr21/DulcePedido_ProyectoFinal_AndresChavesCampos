import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidoItemsRecord extends FirestoreRecord {
  PedidoItemsRecord._(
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

  // "productoId" field.
  String? _productoId;
  String get productoId => _productoId ?? '';
  bool hasProductoId() => _productoId != null;

  // "productoRef" field.
  DocumentReference? _productoRef;
  DocumentReference? get productoRef => _productoRef;
  bool hasProductoRef() => _productoRef != null;

  // "nombre" field.
  String? _nombre;
  String get nombre => _nombre ?? '';
  bool hasNombre() => _nombre != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  // "precio" field.
  int? _precio;
  int get precio => _precio ?? 0;
  bool hasPrecio() => _precio != null;

  // "subtotal" field.
  int? _subtotal;
  int get subtotal => _subtotal ?? 0;
  bool hasSubtotal() => _subtotal != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _pedidoId = snapshotData['pedidoId'] as String?;
    _pedidoRef = snapshotData['pedidoRef'] as DocumentReference?;
    _productoId = snapshotData['productoId'] as String?;
    _productoRef = snapshotData['productoRef'] as DocumentReference?;
    _nombre = snapshotData['nombre'] as String?;
    _cantidad = castToType<int>(snapshotData['cantidad']);
    _precio = castToType<int>(snapshotData['precio']);
    _subtotal = castToType<int>(snapshotData['subtotal']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedido_items');

  static Stream<PedidoItemsRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidoItemsRecord.fromSnapshot(s));

  static Future<PedidoItemsRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidoItemsRecord.fromSnapshot(s));

  static PedidoItemsRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidoItemsRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidoItemsRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidoItemsRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidoItemsRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidoItemsRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidoItemsRecordData({
  String? uid,
  String? pedidoId,
  DocumentReference? pedidoRef,
  String? productoId,
  DocumentReference? productoRef,
  String? nombre,
  int? cantidad,
  int? precio,
  int? subtotal,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'pedidoId': pedidoId,
      'pedidoRef': pedidoRef,
      'productoId': productoId,
      'productoRef': productoRef,
      'nombre': nombre,
      'cantidad': cantidad,
      'precio': precio,
      'subtotal': subtotal,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidoItemsRecordDocumentEquality implements Equality<PedidoItemsRecord> {
  const PedidoItemsRecordDocumentEquality();

  @override
  bool equals(PedidoItemsRecord? e1, PedidoItemsRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.pedidoId == e2?.pedidoId &&
        e1?.pedidoRef == e2?.pedidoRef &&
        e1?.productoId == e2?.productoId &&
        e1?.productoRef == e2?.productoRef &&
        e1?.nombre == e2?.nombre &&
        e1?.cantidad == e2?.cantidad &&
        e1?.precio == e2?.precio &&
        e1?.subtotal == e2?.subtotal;
  }

  @override
  int hash(PedidoItemsRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.pedidoId,
        e?.pedidoRef,
        e?.productoId,
        e?.productoRef,
        e?.nombre,
        e?.cantidad,
        e?.precio,
        e?.subtotal
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidoItemsRecord;
}
