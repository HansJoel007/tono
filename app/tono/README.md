# TONO – Maqueta de interfaz (Flutter)

Maqueta funcional de la pantalla de inicio de la app **TONO**, hecha en Flutter,
lista para que la personalices (colores, textos, imágenes) sin tener que tocar
la estructura general.

## Cómo correrla

```bash
flutter pub get
flutter run
```

Requiere Flutter 3.x (Dart >= 3.0). Usa el paquete `google_fonts` para las
tipografías redondeadas (Baloo 2 para títulos, Nunito para el cuerpo) — la
primera vez que corras la app necesita internet para descargarlas.

## Estructura

```
lib/
  main.dart                       -> punto de entrada, tema global
  theme/
    app_theme.dart                -> TODOS los colores y estilos de texto
  data/
    mock_data.dart                -> datos de ejemplo (moods, "descubre algo nuevo")
  widgets/
    tono_header.dart              -> logo + campana + avatar
    hero_banner_card.dart         -> tarjeta "Hero del día"
    section_header.dart           -> título de sección + "Ver todos"
    mood_card.dart                -> tarjetas de "¿Cuál es tu feeling hoy?"
    course_progress_card.dart     -> tarjeta "Continúa tu práctica"
    discover_card.dart            -> tarjetas de "Descubre algo nuevo"
    friends_activity_card.dart    -> tarjeta "¿Qué hacen tus amigos?"
    weekly_challenge_card.dart    -> tarjeta "Reto semanal"
    bottom_nav_bar.dart           -> barra inferior (Inicio/Explorar/Comunidad/Clases)
  screens/
    home_screen.dart              -> arma todas las secciones en un ListView
```

## Dónde personalizar

- **Colores / tipografías**: todo vive en `lib/theme/app_theme.dart` (clase
  `AppColors`). Cambia esos valores y se propaga a toda la app.
- **Imágenes**: los bloques de color que reemplazan portadas e ilustraciones
  están marcados con `// TODO:` en cada widget. Cámbialos por
  `Image.asset(...)` o `Image.network(...)` cuando tengas los assets reales.
- **Textos y contenido**: los datos de "feelings" y "descubre algo nuevo"
  están en `lib/data/mock_data.dart`; el resto de textos están directamente
  en `lib/screens/home_screen.dart` como parámetros de cada widget.
- **Navegación**: la barra inferior ya cambia de pestaña activa
  (`_navIndex`), pero no navega a otras pantallas todavía — es el punto de
  partida para conectar tus propias rutas/pantallas.

No incluí imágenes reales (fotos, ilustraciones, avatares): todos esos
espacios están representados con contenedores de color sólido para que
armes el layout primero y sustituyas los assets después.
