// Automatic FlutterFlow imports
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/custom_code/widgets/index.dart'; // Imports other custom widgets
import '/custom_code/actions/index.dart'; // Imports custom actions
import '/flutter_flow/custom_functions.dart'; // Imports custom functions
import 'package:flutter/material.dart' hide RepeatMode;
// Begin custom widget code
// DO NOT REMOVE OR MODIFY THE CODE ABOVE!

class DulceEstado extends StatelessWidget {
  const DulceEstado({
    super.key,
    this.width,
    this.height,
    required this.estado,
  });

  final double? width;
  final double? height;
  final String estado;

  @override
  Widget build(BuildContext context) {
    const nombres = {
      'pendiente': 'Pendiente',
      'preparacion': 'En preparación',
      'listo': 'Listo para retirar',
      'entregado': 'Entregado',
    };

    return SizedBox(
      width: width,
      height: height,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          nombres[estado] ?? estado,
          style: Theme.of(context).textTheme.labelLarge,
        ),
      ),
    );
  }
}
