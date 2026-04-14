import 'package:flutter/material.dart';

class GymBotColors {
  static const Color primary = Color(0xFFB1EAE8);
  static const Color secondary = Color(0xFFC1EEED);
  static const Color tertiary = Color(0xFFD0F2F1);
  static const Color lightAccent = Color(0xFFE0F7F6);
  static const Color background = Color(0xFFEFFBFA);

  // Text colors for contrast
  static const Color textPrimary = Color(0xFF2D3E3D);
  static const Color textSecondary = Color(0xFF5A7A78);
}

ThemeData gymBotTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: GymBotColors.background,
  colorScheme: ColorScheme.fromSeed(
    seedColor: GymBotColors.primary,
    primary: GymBotColors.primary,
    secondary: GymBotColors.secondary,
    surface: GymBotColors.background,
  ),
  appBarTheme: const AppBarTheme(
    backgroundColor: GymBotColors.primary,
    foregroundColor: GymBotColors.textPrimary,
    elevation: 0,
    centerTitle: true,
  ),
  cardTheme: CardThemeData(
    color: Colors.white,
    elevation: 2,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
  ),
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: GymBotColors.primary,
      foregroundColor: GymBotColors.textPrimary,
      textStyle: const TextStyle(fontWeight: FontWeight.bold),
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
    ),
  ),
);