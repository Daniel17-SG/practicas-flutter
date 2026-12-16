# Prácticas 8, 9 y 10 — Flutter

App móvil con login, menú hamburguesa (Drawer) y carrusel de fotos que integra:

| Práctica | Qué hace | Dónde está |
|---|---|---|
| 8. Conectar una API | Clima con Open-Meteo y noticias con Spaceflight News (sin API key) | `services/api_service.dart`, `screens/clima_screen.dart`, `screens/noticias_screen.dart` |
| 9. Navigator con parámetros | Login → Home (usuario), Home → Perfil (Map con 2 datos), Noticias → Detalle (objeto) y regreso con `Navigator.pop(context, valor)` | `main.dart` (`onGenerateRoute`), `screens/detalle_noticia_screen.dart`, `screens/perfil_screen.dart` |
| 10. Todo en una sola app | Rutas registradas en `main.dart`, menú lateral para navegar entre prácticas | `main.dart`, `widgets/menu_lateral.dart` |

## Cómo ejecutarla

1. Crea un proyecto: `flutter create practicas_flutter`
2. Reemplaza la carpeta `lib/` y el `pubspec.yaml` con los de este zip.
3. `flutter pub get`
4. `flutter run`

**Usuario de prueba:** `alumno` · **Contraseña:** `1234`

## Permiso de Internet (Android)

En `android/app/src/main/AndroidManifest.xml`, antes de `<application>`, agrega:

```xml
<uses-permission android:name="android.permission.INTERNET"/>
```

(En modo debug funciona sin esto, pero en el APK de release no carga la API ni las fotos.)

## Estructura

```
lib/
├── main.dart                     # Rutas (Práctica 10)
├── models/
│   ├── clima.dart
│   └── noticia.dart
├── services/
│   └── api_service.dart          # Llamadas HTTP (Práctica 8)
├── screens/
│   ├── login_screen.dart
│   ├── home_screen.dart          # Carrusel + accesos
│   ├── clima_screen.dart
│   ├── noticias_screen.dart
│   ├── detalle_noticia_screen.dart
│   └── perfil_screen.dart
└── widgets/
    ├── menu_lateral.dart         # Menú hamburguesa
    └── carrusel_fotos.dart       # PageView con auto-avance
```
