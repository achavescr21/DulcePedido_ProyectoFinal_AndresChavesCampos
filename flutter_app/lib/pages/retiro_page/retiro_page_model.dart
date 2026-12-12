import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'retiro_page_widget.dart' show RetiroPageWidget;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class RetiroPageModel extends FlutterFlowModel<RetiroPageWidget> {
  ///  Local state fields for this page.

  DateTime? fechaElegida;

  String? claveSolicitud;

  ///  State fields for stateful widgets in this page.

  DateTime? datePicked;
  // State field(s) for txtTelefonoRetiro widget.
  FocusNode? txtTelefonoRetiroFocusNode;
  TextEditingController? txtTelefonoRetiroTextController;
  String? Function(BuildContext, String?)?
      txtTelefonoRetiroTextControllerValidator;
  // State field(s) for txtObservacion widget.
  FocusNode? txtObservacionFocusNode;
  TextEditingController? txtObservacionTextController;
  String? Function(BuildContext, String?)?
      txtObservacionTextControllerValidator;
  // Stores action output result for [Custom Action - dulcePedido] action in Button widget.
  ResultadoDulceStruct? resultadoPedido;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    txtTelefonoRetiroFocusNode?.dispose();
    txtTelefonoRetiroTextController?.dispose();

    txtObservacionFocusNode?.dispose();
    txtObservacionTextController?.dispose();
  }
}
