import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Datos de ejemplo para la sección "¿Cuál es tu feeling hoy?".
/// Reemplaza libremente por tus propias categorías / colores.
class MoodItem {
  final String emoji;
  final String label;
  final Color background;

  const MoodItem({
    required this.emoji,
    required this.label,
    required this.background,
  });
}

const List<MoodItem> moodItems = [
  MoodItem(emoji: '☀️', label: 'Motivado', background: AppColors.moodYellow),
  MoodItem(emoji: '😌', label: 'Tranquilo', background: AppColors.moodPurple),
  MoodItem(emoji: '🤔', label: 'Creativo', background: AppColors.moodBlue),
  MoodItem(emoji: '⚡', label: 'Con toda', background: AppColors.moodGreen),
  MoodItem(emoji: '🔥', label: 'Intenso', background: AppColors.moodRed),
];

/// Datos de ejemplo para la sección "Descubre algo nuevo".
/// `placeholderColor` sustituye a la miniatura real hasta que agregues imágenes.
class DiscoverItem {
  final String title;
  final String subtitle;
  final Color placeholderColor;

  const DiscoverItem({
    required this.title,
    required this.subtitle,
    required this.placeholderColor,
  });
}

const List<DiscoverItem> discoverItems = [
  DiscoverItem(
    title: 'Arpegios que fluyen',
    subtitle: 'Piano • 8 min',
    placeholderColor: Color(0xFF2B2118),
  ),
  DiscoverItem(
    title: 'Ritmos que conectan',
    subtitle: 'Batería • 6 min',
    placeholderColor: Color(0xFF2B2118),
  ),
  DiscoverItem(
    title: 'Respira y canta mejor',
    subtitle: 'Voz • 7 min',
    placeholderColor: Color(0xFF2B2118),
  ),
];
