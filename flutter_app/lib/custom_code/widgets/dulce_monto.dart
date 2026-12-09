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

class DulceMonto extends StatelessWidget {
  const DulceMonto({
    super.key,
    this.width,
    this.height,
    required this.monto,
  });

  final double? width;
  final double? height;
  final int monto;

  @override
  Widget build(BuildContext context) {
    final letras = monto.toString();
    final partes = <String>[];

    for (var fin = letras.length; fin > 0; fin -= 3) {
      partes.insert(
        0,
        letras.substring(fin >= 3 ? fin - 3 : 0, fin),
      );
    }

    return SizedBox(
      width: width,
      height: height,
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          '₡' + partes.join('.'),
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ),
    );
  }
}
