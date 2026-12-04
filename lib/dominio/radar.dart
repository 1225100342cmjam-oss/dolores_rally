// ═══════════════════════════════════════════════════════════════════
// RONDA 5 · Ciclo 5.2 · 🟢 VERDE: radar y "frío o caliente"
// ═══════════════════════════════════════════════════════════════════
import 'dart:math' as math;

import 'geo.dart';

/// Posición de [objetivo] en un radar circular centrado en el jugador.
/// Coordenadas polares (distancia, ángulo relativo) → cartesianas (x, y):
///   x = f·sen(a)      y = −f·cos(a)   (el "−" porque en pantalla arriba es y negativo)
/// Devuelve (x, y) entre -1 y 1; arriba = hacia donde miras.
/// Null si queda más lejos que [alcance] metros ("record nulo" de Dart 3).
(double, double)? puntoEnRadar({
  required Coordenada usuario,
  required double rumbo,
  required Coordenada objetivo,
  double alcance = 500,
}) {
  final d = distanciaMetros(usuario, objetivo);
  if (d > alcance) return null;
  final dif =
      diferenciaAngular(rumboGrados(usuario, objetivo), rumbo) * math.pi / 180;
  final f = d / alcance; // fracción del radio del radar
  return (f * math.sin(dif), -f * math.cos(dif));
}

enum Temperatura { helado, frio, tibio, caliente, ardiente }

/// El juego de "frío o caliente": qué tan cerca estás de tu objetivo.
/// Umbrales: ardiente ≤15 m · caliente ≤50 · tibio ≤150 · frío ≤400 · helado.
Temperatura temperaturaPorDistancia(double metros) {
  if (metros <= 15) return Temperatura.ardiente;
  if (metros <= 50) return Temperatura.caliente;
  if (metros <= 150) return Temperatura.tibio;
  if (metros <= 400) return Temperatura.frio;
  return Temperatura.helado;
}

extension TextoTemperatura on Temperatura {
  String get texto => switch (this) {
        Temperatura.helado => '❄️ Helado',
        Temperatura.frio => '🥶 Frío',
        Temperatura.tibio => '🙂 Tibio',
        Temperatura.caliente => '🔥 Caliente',
        Temperatura.ardiente => '🌋 ¡Ardiendo! Atrápalo',
      };
}
