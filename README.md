# Rally de la Independencia AR

Juego de realidad aumentada por ubicación para Dolores Hidalgo, hecho con TDD.
Radar · Frío o caliente · Trivia histórica · Álbum coleccionable · Modo demo.

## Puesta en marcha

```bash
# 1. Genera las carpetas de plataforma SIN pisar lib/ ni test/
flutter create . --project-name dolores_rally --org mx.edu.utng

# 2. Permisos de Android, minSdk 24 y borrar widget_test.dart
python3 tools/configurar_android.py

# 3. Dependencias y pruebas (no necesitan GPS, cámara ni internet)
flutter pub get
flutter test

# 4. En un teléfono Android real
flutter devices
flutter run -d <id-del-telefono>
```

### iPhone (si usas Mac): `ios/Runner/Info.plist`
```xml
<key>NSCameraUsageDescription</key>
<string>Usamos la cámara para mostrarte a los personajes escondidos.</string>
<key>NSLocationWhenInUseUsageDescription</key>
<string>Usamos tu ubicación solo mientras juegas, para saber qué personajes tienes cerca.</string>
```

### APK
```bash
flutter build apk
# build/app/outputs/flutter-apk/app-release.apk
```

## Mapa por rondas
| Ronda | Tema | Archivos |
|-------|------|----------|
| 0 | Taller | pubspec.yaml, tools/configurar_android.py |
| 1 | Diseño del juego (en papel) | reglas: 15 m, 2 intentos, 100/50 puntos, 60–500 m |
| 2 | Geometría + `destino` | dominio/geo.dart, test/ayudas.dart, test/geo_test.dart |
| 3 | Personajes y preguntas | dominio/personaje.dart, catalogo.dart |
| 4 | Azar probable | dominio/aparicion.dart, test/aparicion_test.dart |
| 5 | Radar y frío/caliente | dominio/radar.dart, test/radar_test.dart |
| 6 | Motor de RA | dominio/motor_ar.dart, test/motor_ar_test.dart |
| 7 | Reglas (sealed class) | dominio/partida.dart, excepciones.dart, test/partida_test.dart |
| 8 | Álbum guardado | dominio/almacen.dart, datos/almacen_prefs.dart |
| 9 | Fuentes de sensores | dominio/fuentes.dart, datos/fuentes_reales.dart, fuentes_simuladas.dart |
| 10 | ViewModel | presentacion/rally_viewmodel.dart, test/rally_viewmodel_test.dart |
| 11 | Pantallas | fondo_camara, radar_widget, pantalla_rally, pantalla_coleccion, pantalla_inicio, main |
| 12 | Campo, balanceo, seguridad | constantes en partida.dart / radar.dart; aviso en pantalla_inicio.dart |

## Modo demo
"Modo demo (salón de clases)": gira con el deslizador y "camina" con los botones.
El demo usa un almacén en memoria, así que no ensucia tu álbum real.

## Datos históricos
Las preguntas y coordenadas son de práctica: verifícalas con fuentes locales
antes de usarlas con alumnos.
