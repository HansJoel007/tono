import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Paleta de colores de TONO.
/// Cambia estos valores para personalizar toda la identidad visual de la app.
class AppColors {
  AppColors._();

  // Fondo
  static const Color background = Color(0xFFFBF3E7);
  static const Color surface = Color(0xFFFFFFFF);

  // Texto
  static const Color brandDark = Color(0xFF3A2A1E);
  static const Color textPrimary = Color(0xFF3A2A1E);
  static const Color textSecondary = Color(0xFF8A7A6D);
  static const Color textMuted = Color(0xFFB0A392);

  // Acentos
  static const Color accentAmber = Color(0xFFF5C242);
  static const Color accentOrange = Color(0xFFE8A33D);
  static const Color accentDeepOrange = Color(0xFFE07B3E);

  // Hero banner (gradiente)
  static const Color heroGradientStart = Color(0xFFF6B26B);
  static const Color heroGradientEnd = Color(0xFFEE8C55);

  // Tarjetas de "¿Cuál es tu feeling hoy?"
  static const Color moodYellow = Color(0xFFFCE8B0);
  static const Color moodPurple = Color(0xFFDCD5F5);
  static const Color moodBlue = Color(0xFFCFEAF5);
  static const Color moodGreen = Color(0xFFD6F0D6);
  static const Color moodRed = Color(0xFFF6BDB6);

  // Otros
  static const Color progressTrack = Color(0xFFEFE6D8);
  static const Color divider = Color(0xFFEFE6D8);
}

/// Tipografías y helpers de estilo.
/// Se usa Baloo 2 (redondeada) para el logo/títulos y Nunito para el cuerpo,
/// para imitar el look manuscrito/redondeado del diseño original.
class AppTheme {
  AppTheme._();

  static ThemeData get lightTheme {
    final base = ThemeData.light();
    return base.copyWith(
      scaffoldBackgroundColor: AppColors.background,
      colorScheme: base.colorScheme.copyWith(
        primary: AppColors.accentAmber,
        secondary: AppColors.accentOrange,
        surface: AppColors.surface,
      ),
      textTheme: GoogleFonts.nunitoTextTheme(base.textTheme),
      splashFactory: InkRipple.splashFactory,
    );
  }

  static TextStyle get logoStyle => GoogleFonts.baloo2(
        fontSize: 30,
        fontWeight: FontWeight.w800,
        color: AppColors.brandDark,
        height: 1,
      );

  static TextStyle heading({double size = 18, Color? color, FontWeight? weight}) =>
      GoogleFonts.baloo2(
        fontSize: size,
        fontWeight: weight ?? FontWeight.w700,
        color: color ?? AppColors.textPrimary,
      );
}
