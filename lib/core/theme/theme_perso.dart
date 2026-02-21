import 'package:flutter/material.dart';

class ThemePerso {
  static const Color _bleuPrimaire = Color(0xFF1565C0);      // Bleu foncé
  static const Color _bleuSecondaire = Color(0xFF1E88E5);    // Bleu moyen
  static const Color _bleuAccent = Color(0xFF42A5F5);        // Bleu clair
  static const Color _bleuTres_fonce = Color(0xFF0D47A1);    // Bleu très foncé

  // Mode Clair
  static final ThemeData modeClair = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _bleuPrimaire,
      brightness: Brightness.light,
      primary: _bleuPrimaire,
      secondary: _bleuSecondaire,
      tertiary: _bleuAccent,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: _bleuPrimaire,
      foregroundColor: Colors.white,
      elevation: 2,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Colors.white,
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: _bleuPrimaire,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: _bleuPrimaire,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
    scaffoldBackgroundColor: const Color(0xFFF0F4FF),
  );

  // Mode Sombre
  static final ThemeData modeSombre = ThemeData(
    colorScheme: ColorScheme.fromSeed(
      seedColor: _bleuPrimaire,
      brightness: Brightness.dark,
      primary: _bleuAccent,
      secondary: _bleuSecondaire,
      tertiary: _bleuTres_fonce,
    ),
    useMaterial3: true,
    appBarTheme: const AppBarTheme(
      backgroundColor: Color(0xFF0D1B2A),
      foregroundColor: Colors.white,
      elevation: 2,
      centerTitle: true,
    ),
    cardTheme: CardThemeData(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      color: Color(0xFF1A2A3A),
    ),
    scaffoldBackgroundColor: const Color(0xFF0A1520),
  );
}
