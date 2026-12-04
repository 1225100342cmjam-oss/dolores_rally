// ═══════════════════════════════════════════════════════════════════
// RONDA 4 · Ciclo 4.2 · 🟢 VERDE: esconder personajes (azar probable)
// ═══════════════════════════════════════════════════════════════════
import 'dart:math' as math;

import 'geo.dart';
import 'personaje.dart';

/// Un personaje escondido en un punto del mapa.
class Aparicion {
  final Personaje personaje;
  final Coordenada coordenada;
  const Aparicion(this.personaje, this.coordenada);
}

/// Punto al azar entre [min] y [max] metros del [centro].
/// Se usa raíz cuadrada para repartir PAREJO por área:
///   d = √(rMin² + u·(rMax² − rMin²))
/// Sin ella los puntos se amontonarían cerca del centro (como dardos en una
/// diana). Se reutiliza para REUBICAR a un personaje que se escapa.
Coordenada puntoAleatorio(
    Coordenada centro, double min, double max, math.Random random) {
  final distancia =
      math.sqrt(min * min + random.nextDouble() * (max * max - min * min));
  return destino(centro, random.nextDouble() * 360, distancia);
}

/// El [random] se INYECTA: con semilla fija (Random(42)) el "azar" es
/// repetible y las pruebas son confiables; en el juego real se usa Random().
List<Aparicion> generarApariciones({
  required Coordenada centro,
  required List<Personaje> personajes,
  required math.Random random,
  double radioMin = 60,
  double radioMax = 500,
}) =>
    [
      for (final p in personajes)
        Aparicion(p, puntoAleatorio(centro, radioMin, radioMax, random))
    ];
