import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "uid" field.
  String? _uid;
  String get uid => _uid ?? '';
  bool hasUid() => _uid != null;

  // "codigo" field.
  String? _codigo;
  String get codigo => _codigo ?? '';
  bool hasCodigo() => _codigo != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "resumen" field.
  String? _resumen;
  String get resumen => _resumen ?? '';
  bool hasResumen() => _resumen != null;

  // "telefono" field.
  String? _telefono;
  String get telefono => _telefono ?? '';
  bool hasTelefono() => _telefono != null;

  // "observacion" field.
  String? _observacion;
  String get observacion => _observacion ?? '';
  bool hasObservacion() => _observacion != null;

  // "cliente" field.
  String? _cliente;
  String get cliente => _cliente ?? '';
  bool hasCliente() => _cliente != null;

  // "total" field.
  int? _total;
  int get total => _total ?? 0;
  bool hasTotal() => _total != null;

  // "fechaRetiro" field.
  DateTime? _fechaRetiro;
  DateTime? get fechaRetiro => _fechaRetiro;
  bool hasFechaRetiro() => _fechaRetiro != null;

  // "creadoEn" field.
  DateTime? _creadoEn;
  DateTime? get creadoEn => _creadoEn;
  bool hasCreadoEn() => _creadoEn != null;

  void _initializeFields() {
    _uid = snapshotData['uid'] as String?;
    _codigo = snapshotData['codigo'] as String?;
    _estado = snapshotData['estado'] as String?;
    _resumen = snapshotData['resumen'] as String?;
    _telefono = snapshotData['telefono'] as String?;
    _observacion = snapshotData['observacion'] as String?;
    _cliente = snapshotData['cliente'] as String?;
    _total = castToType<int>(snapshotData['total']);
    _fechaRetiro = snapshotData['fechaRetiro'] as DateTime?;
    _creadoEn = snapshotData['creadoEn'] as DateTime?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord && reference.path == other.reference.path;
}

Map<String, dynamic> createPedidosRecordData({
  String? uid,
  String? codigo,
  String? estado,
  String? resumen,
  String? telefono,
  String? observacion,
  String? cliente,
  int? total,
  DateTime? fechaRetiro,
  DateTime? creadoEn,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'uid': uid,
      'codigo': codigo,
      'estado': estado,
      'resumen': resumen,
      'telefono': telefono,
      'observacion': observacion,
      'cliente': cliente,
      'total': total,
      'fechaRetiro': fechaRetiro,
      'creadoEn': creadoEn,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    return e1?.uid == e2?.uid &&
        e1?.codigo == e2?.codigo &&
        e1?.estado == e2?.estado &&
        e1?.resumen == e2?.resumen &&
        e1?.telefono == e2?.telefono &&
        e1?.observacion == e2?.observacion &&
        e1?.cliente == e2?.cliente &&
        e1?.total == e2?.total &&
        e1?.fechaRetiro == e2?.fechaRetiro &&
        e1?.creadoEn == e2?.creadoEn;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality().hash([
        e?.uid,
        e?.codigo,
        e?.estado,
        e?.resumen,
        e?.telefono,
        e?.observacion,
        e?.cliente,
        e?.total,
        e?.fechaRetiro,
        e?.creadoEn
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}
