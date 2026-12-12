import '/auth/firebase_auth/auth_util.dart';
import '/backend/backend.dart';
import '/backend/schema/structs/index.dart';
import '/components/foto_producto_widget.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/flutter_flow_widgets.dart';
import 'dart:ui';
import '/custom_code/actions/index.dart' as actions;
import '/custom_code/widgets/index.dart' as custom_widgets;
import '/flutter_flow/custom_functions.dart' as functions;
import '/index.dart';
import 'carrito_page_widget.dart' show CarritoPageWidget;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class CarritoPageModel extends FlutterFlowModel<CarritoPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - dulcePedido] action in Button widget.
  ResultadoDulceStruct? resultadoRestar;
  // Stores action output result for [Custom Action - dulcePedido] action in Button widget.
  ResultadoDulceStruct? resultadoSumar;
  // Stores action output result for [Custom Action - dulcePedido] action in Button widget.
  ResultadoDulceStruct? resultadoQuitar;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
