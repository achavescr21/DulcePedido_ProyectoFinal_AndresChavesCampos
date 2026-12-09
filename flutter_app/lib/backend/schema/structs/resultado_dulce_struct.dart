// ignore_for_file: unnecessary_getters_setters

import 'package:cloud_firestore/cloud_firestore.dart' hide Type;

import '/backend/schema/util/firestore_util.dart';
import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ResultadoDulceStruct extends FFFirebaseStruct {
  ResultadoDulceStruct({
    bool? ok,
    String? mensaje,
    DocumentReference? pedidoRef,
    FirestoreUtilData firestoreUtilData = const FirestoreUtilData(),
  })  : _ok = ok,
        _mensaje = mensaje,
        _pedidoRef = pedidoRef,
        super(firestoreUtilData);

  // "ok" field.
  bool? _ok;
  bool get ok => _ok ?? false;
  set ok(bool? val) => _ok = val;

  bool hasOk() => _ok != null;

  // "mensaje" field.
  String? _mensaje;
  String get mensaje => _mensaje ?? '';
  set mensaje(String? val) => _mensaje = val;

  bool hasMensaje() => _mensaje != null;

  // "pedidoRef" field.
  DocumentReference? _pedidoRef;
  DocumentReference? get pedidoRef => _pedidoRef;
  set pedidoRef(DocumentReference? val) => _pedidoRef = val;

  bool hasPedidoRef() => _pedidoRef != null;

  static ResultadoDulceStruct fromMap(Map<String, dynamic> data) =>
      ResultadoDulceStruct(
        ok: data['ok'] as bool?,
        mensaje: data['mensaje'] as String?,
        pedidoRef: data['pedidoRef'] as DocumentReference?,
      );

  static ResultadoDulceStruct? maybeFromMap(dynamic data) => data is Map
      ? ResultadoDulceStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'ok': _ok,
        'mensaje': _mensaje,
        'pedidoRef': _pedidoRef,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'ok': serializeParam(
          _ok,
          ParamType.bool,
        ),
        'mensaje': serializeParam(
          _mensaje,
          ParamType.String,
        ),
        'pedidoRef': serializeParam(
          _pedidoRef,
          ParamType.DocumentReference,
        ),
      }.withoutNulls;

  static ResultadoDulceStruct fromSerializableMap(Map<String, dynamic> data) =>
      ResultadoDulceStruct(
        ok: deserializeParam(
          data['ok'],
          ParamType.bool,
          false,
        ),
        mensaje: deserializeParam(
          data['mensaje'],
          ParamType.String,
          false,
        ),
        pedidoRef: deserializeParam(
          data['pedidoRef'],
          ParamType.DocumentReference,
          false,
          collectionNamePath: ['pedidos'],
        ),
      );

  @override
  String toString() => 'ResultadoDulceStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ResultadoDulceStruct &&
        ok == other.ok &&
        mensaje == other.mensaje &&
        pedidoRef == other.pedidoRef;
  }

  @override
  int get hashCode => const ListEquality().hash([ok, mensaje, pedidoRef]);
}

ResultadoDulceStruct createResultadoDulceStruct({
  bool? ok,
  String? mensaje,
  DocumentReference? pedidoRef,
  Map<String, dynamic> fieldValues = const {},
  bool clearUnsetFields = true,
  bool create = false,
  bool delete = false,
}) =>
    ResultadoDulceStruct(
      ok: ok,
      mensaje: mensaje,
      pedidoRef: pedidoRef,
      firestoreUtilData: FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
        delete: delete,
        fieldValues: fieldValues,
      ),
    );

ResultadoDulceStruct? updateResultadoDulceStruct(
  ResultadoDulceStruct? resultadoDulce, {
  bool clearUnsetFields = true,
  bool create = false,
}) =>
    resultadoDulce
      ?..firestoreUtilData = FirestoreUtilData(
        clearUnsetFields: clearUnsetFields,
        create: create,
      );

void addResultadoDulceStructData(
  Map<String, dynamic> firestoreData,
  ResultadoDulceStruct? resultadoDulce,
  String fieldName, [
  bool forFieldValue = false,
]) {
  firestoreData.remove(fieldName);
  if (resultadoDulce == null) {
    return;
  }
  if (resultadoDulce.firestoreUtilData.delete) {
    firestoreData[fieldName] = FieldValue.delete();
    return;
  }
  final clearFields =
      !forFieldValue && resultadoDulce.firestoreUtilData.clearUnsetFields;
  if (clearFields) {
    firestoreData[fieldName] = <String, dynamic>{};
  }
  final resultadoDulceData =
      getResultadoDulceFirestoreData(resultadoDulce, forFieldValue);
  final nestedData =
      resultadoDulceData.map((k, v) => MapEntry('$fieldName.$k', v));

  final mergeFields = resultadoDulce.firestoreUtilData.create || clearFields;
  firestoreData
      .addAll(mergeFields ? mergeNestedFields(nestedData) : nestedData);
}

Map<String, dynamic> getResultadoDulceFirestoreData(
  ResultadoDulceStruct? resultadoDulce, [
  bool forFieldValue = false,
]) {
  if (resultadoDulce == null) {
    return {};
  }
  final firestoreData = mapToFirestore(resultadoDulce.toMap());

  // Add any Firestore field values
  mapToFirestore(resultadoDulce.firestoreUtilData.fieldValues)
      .forEach((k, v) => firestoreData[k] = v);

  return forFieldValue ? mergeNestedFields(firestoreData) : firestoreData;
}

List<Map<String, dynamic>> getResultadoDulceListFirestoreData(
  List<ResultadoDulceStruct>? resultadoDulces,
) =>
    resultadoDulces
        ?.map((e) => getResultadoDulceFirestoreData(e, true))
        .toList() ??
    [];
