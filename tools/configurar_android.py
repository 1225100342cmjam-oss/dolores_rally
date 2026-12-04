#!/usr/bin/env python3
"""RONDA 0 · Paso 0.2 · Prepara Android después de `flutter create .`
  1) Agrega los permisos (cámara y ubicación) al AndroidManifest.xml
  2) Sube minSdk a 24 en build.gradle(.kts)
  3) Borra test/widget_test.dart (el de ejemplo, que ya no aplica)
Uso:  python3 tools/configurar_android.py      (seguro de repetir)"""
import pathlib, re, sys

MANIFEST = pathlib.Path("android/app/src/main/AndroidManifest.xml")
LINEAS = [
    '<uses-permission android:name="android.permission.CAMERA"/>',
    '<uses-permission android:name="android.permission.ACCESS_FINE_LOCATION"/>',
    '<uses-permission android:name="android.permission.ACCESS_COARSE_LOCATION"/>',
    '<uses-feature android:name="android.hardware.camera" android:required="false"/>',
]

if not MANIFEST.exists():
    sys.exit("No encuentro %s. Ejecuta primero: flutter create ." % MANIFEST)

t = MANIFEST.read_text(encoding="utf-8")
nuevas = [l for l in LINEAS if l not in t]
if nuevas:
    t = t.replace("<application", "\n    ".join(nuevas) + "\n    <application", 1)
    MANIFEST.write_text(t, encoding="utf-8")
print("Permisos agregados:" if nuevas else "Permisos: ya estaban.")
for l in nuevas:
    print("  ", l)

for nombre in ("build.gradle.kts", "build.gradle"):
    g = pathlib.Path("android/app") / nombre
    if g.exists():
        s = g.read_text(encoding="utf-8")
        s2 = re.sub(r"minSdk(Version)?(\s*=\s*|\s+)flutter\.minSdkVersion",
                    lambda m: "minSdk%s%s24" % (m.group(1) or "", m.group(2)), s)
        if s2 != s:
            g.write_text(s2, encoding="utf-8")
            print("minSdk puesto en 24 en", g)
        else:
            print("Revisa a mano minSdk en", g, "(debe ser 24 o más)")
        break

w = pathlib.Path("test/widget_test.dart")
if w.exists():
    w.unlink()
    print("Borrado test/widget_test.dart")
