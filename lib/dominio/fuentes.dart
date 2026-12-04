// ═══════════════════════════════════════════════════════════════════
// RONDA 9 · Contratos de posición y brújula
// Tres implementaciones de cada uno: real (teléfono), simulada (demo)
// y falsa (pruebas).
// ═══════════════════════════════════════════════════════════════════
import 'geo.dart';

abstract class FuentePosicion {
  Stream<Coordenada> get posiciones;
}

abstract class FuenteBrujula {
  /// Rumbo en grados (0 = norte).
  Stream<double> get rumbos;
}
