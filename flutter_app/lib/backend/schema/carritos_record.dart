import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class CarritosRecord extends FirestoreRecord {
  CarritosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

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

  // "imagenClave" field.
  String? _imagenClave;
  String get imagenClave => _imagenClave ?? '';
  bool hasImagenClave() => _imagenClave != null;

  // "precio" field.
  int? _precio;
  int get precio => _precio ?? 0;
  bool hasPrecio() => _precio != null;

  // "cantidad" field.
  int? _cantidad;
  int get cantidad => _cantidad ?? 0;
  bool hasCantidad() => _cantidad != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _productoId = snapshotData['productoId'] as String?;
    _productoRef = snapshotData['productoRef'] as DocumentReference?;
    _nombre = snapshotData['nombre'] as String?;
    _imagenClave = snapshotData['imagenClave'] as String?;
    _precio = castToType<int>(snapshotData['precio']);
    _cantidad = castToType<int>(snapshotData['cantidad']);
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('carritos');

  static Stream<CarritosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => CarritosRecord.fromSnapshot(s));

  static Future<CarritosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => CarritosRecord.fromSnapshot(s));

  static CarritosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      CarritosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static CarritosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      CarritosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'CarritosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is CarritosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createCarritosRecordData({
  String? uid,
  String? productoId,
  DocumentReference? productoRef,
  String? nombre,
  String? imagenClave,
  int? precio,
  int? cantidad,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'productoId': productoId,
      'productoRef': productoRef,
      'nombre': nombre,
      'imagenClave': imagenClave,
      'precio': precio,
      'cantidad': cantidad,
    }.withoutNulls,
  );

  return firestoreData;
}

class CarritosRecordDocumentEquality implements Equality<CarritosRecord> {
  const CarritosRecordDocumentEquality();

  @override
  bool equals(CarritosRecord? e1, CarritosRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.productoId == e2?.productoId &&
        e1?.productoRef == e2?.productoRef &&
        e1?.nombre == e2?.nombre &&
        e1?.imagenClave == e2?.imagenClave &&
        e1?.precio == e2?.precio &&
        e1?.cantidad == e2?.cantidad;
  }

  @override
  int hash(CarritosRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.productoId,
        e?.productoRef,
        e?.nombre,
        e?.imagenClave,
        e?.precio,
        e?.cantidad
      ]);

  @override
  bool isValidKey(Object? o) => o is CarritosRecord;
}
