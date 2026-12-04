// ═══════════════════════════════════════════════════════════════════
// RONDA 7 · Ciclo 7.2 · 🟢 VERDE: las reglas del juego (clase Partida)
// Resultados modelados con una sealed class: el switch de la pantalla
// está obligado a cubrir TODOS los casos (como el semáforo).
// ═══════════════════════════════════════════════════════════════════
import 'aparicion.dart';
import 'excepciones.dart';
import 'geo.dart';

sealed class ResultadoCaptura {
  const ResultadoCaptura();
}

class Capturado extends ResultadoCaptura {
  final int puntos;
  const Capturado(this.puntos);
}

class Fallo extends ResultadoCaptura {
  final int intentosRestantes;
  const Fallo(this.intentosRestantes);
}

/// Fallaste demasiado: el personaje huye y reaparece en otro lugar.
class SeEscapo extends ResultadoCaptura {
  final Coordenada nuevaPosicion;
  const SeEscapo(this.nuevaPosicion);
}

/// Reglas del juego. Dart puro: no sabe nada de GPS, cámara ni pantallas.
/// Recibe la distancia YA calculada; por eso se prueba sin dispositivo.
class Partida {
  static const double radioCaptura = 15; // ¿por qué 15 y no 3? error del GPS: 5-20 m
  static const int maxFallos = 2;
  static const int puntosPrimerIntento = 100;
  static const int puntosSegundoIntento = 50;

  final Map<String, Aparicion> _apariciones;

  /// Inyección de dependencias: la Partida no sabe cómo se elige el lugar
  /// nuevo. En pruebas devuelve un punto fijo; en el juego, uno al azar.
  final Coordenada Function() _reubicar;
  final Set<String> _capturados = {};
  final Map<String, int> _fallos = {};
  int puntos = 0;

    Partida(List<Aparicion> apariciones, {required Coordenada Function() reubicar})
      : _apariciones = {for (final a in apariciones) a.personaje.id: a},
        _reubicar = reubicar;
  List<Aparicion> get todas => _apariciones.values.toList();
  List<Aparicion> get pendientes => _apariciones.values
      .where((a) => !_capturados.contains(a.personaje.id))
      .toList();
  Set<String> get capturados => Set.unmodifiable(_capturados);
  bool get terminada => _capturados.length == _apariciones.length;
  bool estaCapturado(String id) => _capturados.contains(id);

  /// Marca como capturados a los que el jugador ya tenía de partidas
  /// anteriores (ignora ids desconocidos).
  void restaurar(Iterable<String> ids) {
    _capturados.addAll(ids.where(_apariciones.containsKey));
  }

  ResultadoCaptura capturar(String id, int opcion, double distanciaMetros) {
    // 1) Validaciones que lanzan excepción. Orden importante: si estás
    //    lejos, ni siquiera se evalúa la respuesta.
    final a = _apariciones[id];
    if (a == null) throw const PersonajeDesconocidoException();
    if (_capturados.contains(id)) throw const YaCapturadoException();
    if (distanciaMetros > radioCaptura) throw LejosException(distanciaMetros);

    // 2) Respuesta correcta: 100 puntos a la primera, 50 a la segunda.
    final fallosPrevios = _fallos[id] ?? 0;
    if (a.personaje.pregunta.esCorrecta(opcion)) {
      final ganados =
          fallosPrevios == 0 ? puntosPrimerIntento : puntosSegundoIntento;
      puntos += ganados;
      _capturados.add(id);
      return Capturado(ganados);
    }

    // 3) Incorrecta: suma un fallo. Con 2 fallos el personaje huye, se
    //    reubica y el contador se reinicia.
    final fallos = fallosPrevios + 1;
    if (fallos >= maxFallos) {
      _fallos[id] = 0;
      final nueva = _reubicar();
      _apariciones[id] = Aparicion(a.personaje, nueva);
      return SeEscapo(nueva);
    }
    _fallos[id] = fallos;
    return Fallo(maxFallos - fallos);
  }
}
