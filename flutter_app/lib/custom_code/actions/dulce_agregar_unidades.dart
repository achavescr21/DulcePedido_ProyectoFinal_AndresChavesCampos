// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/actions/index.dart'; // Imports other custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom action code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

import 'package:cloud_firestore/cloud_firestore.dart'
    show DocumentReference, FieldValue;
import 'package:firebase_core/firebase_core.dart' show FirebaseException;

Future<String> dulceAgregarUnidades(
  DocumentReference productoRef,
  int unidades,
) async {
  if (productoRef.parent.path != 'productos') {
    return 'No se encontró el producto.';
  }
  if (unidades < 1 || unidades > 999) {
    return 'Selecciona entre 1 y 999 unidades.';
  }

  try {
    await productoRef.update({
      'existencias': FieldValue.increment(unidades),
    });

    return unidades == 1
        ? 'Se agregó 1 unidad.'
        : 'Se agregaron $unidades unidades.';
  } on FirebaseException catch (e) {
    if (e.code == 'permission-denied') {
      return 'Tu cuenta no tiene permiso para actualizar las existencias.';
    }
    if (e.code == 'not-found') return 'El producto ya no existe.';
    return 'No se pudo actualizar el inventario. Inténtalo de nuevo.';
  }
}
