// ═══════════════════════════════════════════════════════════════════
// RONDA 11 · Paso 11.4 · main.dart
// ═══════════════════════════════════════════════════════════════════
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'presentacion/pantalla_inicio.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // La brújula y la cámara se comportan mejor con el teléfono en vertical.
  SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
  runApp(MaterialApp(
    title: 'Rally de la Independencia AR',
    theme: ThemeData(colorSchemeSeed: Colors.green, useMaterial3: true),
    home: const PantallaInicio(),
  ));
}
