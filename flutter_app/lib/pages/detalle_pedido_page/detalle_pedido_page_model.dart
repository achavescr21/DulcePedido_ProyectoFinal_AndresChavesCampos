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
import 'detalle_pedido_page_widget.dart' show DetallePedidoPageWidget;
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

class DetallePedidoPageModel extends FlutterFlowModel<DetallePedidoPageWidget> {
  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Custom Action - dulcePedido] action in Button widget.
  ResultadoDulceStruct? resultadoEstado;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
