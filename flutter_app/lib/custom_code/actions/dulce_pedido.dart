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

import 'package:cloud_firestore/cloud_firestore.dart' as dp;
import 'package:firebase_auth/firebase_auth.dart' as dpAuth;
import 'package:firebase_core/firebase_core.dart' show FirebaseException;

Future<ResultadoDulceStruct> dulcePedido(
  String operacion,
  dp.DocumentReference? refProducto,
  dp.DocumentReference? refPedido,
  DateTime? fechaRetiro,
  String? telefono,
  String? observacion,
  String? claveSolicitud,
) async {
  ResultadoDulceStruct error(String mensaje) =>
      ResultadoDulceStruct(ok: false, mensaje: mensaje);
  ResultadoDulceStruct bien(String mensaje, [dp.DocumentReference? ref]) =>
      ResultadoDulceStruct(ok: true, mensaje: mensaje, pedidoRef: ref);

  final uid = dpAuth.FirebaseAuth.instance.currentUser?.uid;
  if (uid == null) return error('Inicia sesión para continuar.');
  final db = dp.FirebaseFirestore.instance;
  final carrito = db.collection('carritos');
  final pedidos = db.collection('pedidos');
  final perfil = db.collection('users').doc(uid);
  final eventos = db.collection('pedido_estados');
  dp.DocumentReference<Map<String, dynamic>>? pedidoEnCurso;
  final cantidadesEnCurso = <String, int>{};
  const etapas = ['pendiente', 'preparacion', 'listo', 'entregado'];

  try {
    if (['agregar', 'sumar', 'restar', 'quitar'].contains(operacion)) {
      if (refProducto == null || refProducto.parent.path != 'productos') {
        return error('No se seleccionó un producto.');
      }
      final producto = db.collection('productos').doc(refProducto.id);
      final fila = carrito.doc(uid + '_' + producto.id);
      return await db.runTransaction<ResultadoDulceStruct>((tx) async {
        final anterior = await tx.get(fila);
        if (operacion == 'quitar') {
          if (anterior.exists) tx.delete(fila);
          return bien('Producto retirado del carrito.');
        }
        final previa = anterior.data()?['cantidad'] as int? ?? 0;
        if (operacion == 'restar') {
          if (previa <= 1) return error('Para eliminarlo usa Quitar.');
          tx.update(fila, {'cantidad': previa - 1});
          return bien('Cantidad actualizada.');
        }
        final p = (await tx.get(producto)).data();
        final existencias = p?['existencias'];
        final precio = p?['precio'];
        final nombre = p?['nombre'];
        if (p?['disponible'] != true ||
            existencias is! int ||
            precio is! int ||
            precio < 1 ||
            nombre is! String ||
            nombre.trim().isEmpty) {
          return error('El producto no está disponible.');
        }
        if (operacion == 'agregar' && previa > 0) {
          return bien(
              'Ya está en el carrito. Puedes ajustar la cantidad allí.');
        }
        final cantidad = previa + 1;
        if (cantidad > existencias)
          return error('No hay más unidades disponibles.');
        tx.set(fila, {
          'uid': uid,
          'productoId': producto.id,
          'productoRef': producto,
          'nombre': nombre,
          'imagenClave': p?['imagenClave'] as String? ?? '',
          'precio': precio,
          'cantidad': cantidad,
        });
        return bien(operacion == 'agregar'
            ? 'Producto agregado al carrito.'
            : 'Cantidad actualizada.');
      });
    }

    if (operacion == 'confirmar') {
      final clave = claveSolicitud?.trim() ?? '';
      final contacto = (telefono ?? '').trim().replaceAll(RegExp(r'[\s-]'), '');
      final nota = (observacion ?? '').trim();
      if (fechaRetiro == null || contacto.isEmpty) {
        return error('Indica la fecha, la hora y el teléfono.');
      }
      if (!fechaRetiro.isAfter(DateTime.now())) {
        return error('Selecciona una fecha y una hora futuras para retirar.');
      }
      if (!RegExp(r'^\d{8}$').hasMatch(contacto)) {
        return error('Escribe un teléfono de 8 dígitos.');
      }
      if (nota.length > 300 || !RegExp(r'^[0-9a-f]{24}$').hasMatch(clave)) {
        return error('Revisa la nota o vuelve a abrir la pantalla de retiro.');
      }
      final pedido = pedidos.doc(uid + '_' + clave);
      final anterior =
          await pedido.get(const dp.GetOptions(source: dp.Source.server));
      if (anterior.exists)
        return bien('El pedido ya quedó registrado.', pedido);

      const maxProductos = 9;
      final candidatos = await carrito
          .where('uid', isEqualTo: uid)
          .limit(maxProductos + 1)
          .get(const dp.GetOptions(source: dp.Source.server));
      final filas = candidatos.docs.map((doc) => doc.reference).toList();
      if (filas.length > maxProductos) {
        return error(
            'El pedido admite hasta $maxProductos productos distintos.');
      }
      pedidoEnCurso = pedido;

      return await db.runTransaction<ResultadoDulceStruct>((tx) async {
        final yaGuardado = await tx.get(pedido);
        if (yaGuardado.exists)
          return bien('El pedido ya quedó registrado.', pedido);
        if (filas.isEmpty) return error('El carrito está vacío.');
        final usuario = (await tx.get(perfil)).data();
        if (usuario == null)
          return error('No encontramos tu perfil. Vuelve a iniciar sesión.');
        final nombreCliente = usuario['display_name'] as String? ?? '';
        final nombreFinal =
            nombreCliente.trim().isEmpty ? 'Cliente' : nombreCliente.trim();
        final lineas = <Map<String, dynamic>>[];
        final resumen = <String>[];
        final existenciasRestantes = <String, int>{};
        cantidadesEnCurso.clear();
        int total = 0;
        for (final ref in filas) {
          final fila = (await tx.get(ref)).data();
          if (fila == null) {
            return error(
                'El carrito cambió. Vuelve a revisarlo antes de confirmar.');
          }
          final refActual = fila['productoRef'];
          final cantidad = fila['cantidad'];
          if (fila['uid'] != uid ||
              refActual is! dp.DocumentReference ||
              refActual.parent.path != 'productos' ||
              cantidad is! int ||
              cantidad < 1) {
            return error('Revisa los productos del carrito.');
          }
          final producto = db.collection('productos').doc(refActual.id);
          if (ref.id != '${uid}_${producto.id}' ||
              existenciasRestantes.containsKey(producto.id)) {
            return error('Revisa los productos del carrito.');
          }
          final p = (await tx.get(producto)).data();
          final unidades = p?['existencias'];
          final precio = p?['precio'];
          final nombre = p?['nombre'];
          if (p?['disponible'] != true ||
              unidades is! int ||
              unidades < cantidad ||
              precio is! int ||
              precio < 1 ||
              nombre is! String) {
            return error(
                'Cambió la disponibilidad. Vuelve al carrito y revisa las cantidades.');
          }
          if (precio != fila['precio']) {
            return error(
                'Cambió un precio. Quita ese producto y agrégalo de nuevo.');
          }
          final subtotal = precio * cantidad;
          existenciasRestantes[producto.id] = unidades - cantidad;
          cantidadesEnCurso[producto.id] = cantidad;
          total += subtotal;
          resumen.add('$cantidad × $nombre');
          lineas.add({
            'uid': uid,
            'pedidoId': pedido.id,
            'pedidoRef': pedido,
            'productoId': producto.id,
            'productoRef': producto,
            'nombre': nombre,
            'cantidad': cantidad,
            'precio': precio,
            'subtotal': subtotal,
            'creadoEn': dp.FieldValue.serverTimestamp(),
          });
        }
        if (lineas.isEmpty) return error('El carrito está vacío.');
        tx.set(pedido, {
          'uid': uid,
          'codigo': 'DP-' + clave.substring(0, 12).toUpperCase(),
          'estado': 'pendiente',
          'total': total,
          'resumen': resumen.join('\n'),
          'fechaRetiro': dp.Timestamp.fromDate(fechaRetiro),
          'telefono': contacto,
          'observacion': nota,
          'cliente': nombreFinal,
          'creadoEn': dp.FieldValue.serverTimestamp(),
        });
        for (final linea in lineas) {
          final producto = linea['productoRef'] as dp.DocumentReference;
          final restantes = existenciasRestantes[producto.id]!;
          tx.update(producto, {
            'existencias': restantes,
            'disponible': restantes > 0,
            'claveUltimoDescuento': clave,
          });
          tx.set(
              db.collection('pedido_items').doc(pedido.id + '_' + producto.id),
              linea);
        }
        tx.set(eventos.doc(pedido.id + '_pendiente'), {
          'uid': uid,
          'pedidoId': pedido.id,
          'pedidoRef': pedido,
          'estado': 'pendiente',
          'fecha': dp.FieldValue.serverTimestamp(),
        });
        for (final ref in filas) {
          tx.delete(ref);
        }
        return bien('Pedido enviado.', pedido);
      });
    }

    if (operacion == 'avanzar') {
      if (refPedido == null || refPedido.parent.path != 'pedidos') {
        return error('No se seleccionó un pedido.');
      }
      final pedido = pedidos.doc(refPedido.id);
      return await db.runTransaction<ResultadoDulceStruct>((tx) async {
        final usuario = (await tx.get(perfil)).data();
        if (usuario?['rol'] != 'administrador') {
          return error('Tu cuenta no puede cambiar el estado.');
        }
        final abierto = (await tx.get(pedido)).data();
        if (abierto == null) return error('No se encontró el pedido.');
        final indice = etapas.indexOf(abierto['estado'] as String? ?? '');
        if (indice < 0 || indice == etapas.length - 1) {
          return error('El pedido no tiene un estado siguiente.');
        }
        final siguiente = etapas[indice + 1];
        tx.update(pedido, {'estado': siguiente});
        tx.set(eventos.doc(pedido.id + '_' + siguiente), {
          'uid': abierto['uid'],
          'pedidoId': pedido.id,
          'pedidoRef': pedido,
          'estado': siguiente,
          'fecha': dp.FieldValue.serverTimestamp(),
        });
        return bien('Estado actualizado.', pedido);
      });
    }
    return error('Acción no reconocida.');
  } on FirebaseException catch (e) {
    if (e.code == 'permission-denied') {
      final pedido = pedidoEnCurso;
      if (pedido != null && cantidadesEnCurso.isNotEmpty) {
        try {
          const servidor = dp.GetOptions(source: dp.Source.server);
          if ((await pedido.get(servidor)).exists) {
            return bien('El pedido ya quedó registrado.', pedido);
          }
          for (final fila in cantidadesEnCurso.entries) {
            final p =
                (await db.collection('productos').doc(fila.key).get(servidor))
                    .data();
            final unidades = p?['existencias'];
            if (p?['disponible'] != true ||
                unidades is! int ||
                unidades < fila.value) {
              return error(
                'Cambió la disponibilidad. Vuelve al carrito y revisa las cantidades.',
              );
            }
          }
        } on FirebaseException {}
      }
      return error('Tu cuenta no tiene permiso para esta acción.');
    }
    if (e.code == 'unavailable' || e.code == 'deadline-exceeded') {
      return error(
          'No hay conexión con Firebase. Revisa la conexión e inténtalo de nuevo.');
    }
    return error('No se pudo completar la acción. Inténtalo de nuevo.');
  } catch (_) {
    return error('Revisa la configuración de los datos e inténtalo de nuevo.');
  }
}
