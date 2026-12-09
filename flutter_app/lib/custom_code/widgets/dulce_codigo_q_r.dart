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

import 'package:qr_flutter/qr_flutter.dart';

class DulceCodigoQR extends StatelessWidget {
  const DulceCodigoQR({
    super.key,
    this.width,
    this.height,
    required this.codigo,
  });

  final double? width;
  final double? height;
  final String codigo;

  @override
  Widget build(BuildContext context) {
    if (codigo.isEmpty) {
      return const SizedBox.shrink();
    }

    return SizedBox(
      width: width,
      height: height,
      child: Center(
        child: QrImageView(
          data: codigo,
          size: 104,
          backgroundColor: Colors.white,
          semanticsLabel: 'Código de retiro $codigo',
        ),
      ),
    );
  }
}
