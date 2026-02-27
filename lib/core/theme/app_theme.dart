import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  AppTheme._();

  // ================= LIGHT COLOR SCHEME =================

  static final ColorScheme _lightColorScheme = ColorScheme(
    brightness: Brightness.light,
    primary: const Color(0xFF4F46E5),
    onPrimary: Colors.white,
    secondary: const Color(0xFF06B6D4),
    onSecondary: Colors.white,
    error: const Color(0xFFEF4444),
    onError: Colors.white,
    background: const Color(0xFFF8FAFC),
    onBackground: const Color(0xFF0F172A),
    surface: Colors.white,
    onSurface: const Color(0xFF0F172A),
  );

  // ================= DARK COLOR SCHEME =================

  static final ColorScheme _darkColorScheme = ColorScheme(
    brightness: Brightness.dark,
    primary: const Color(0xFF6366F1),
    onPrimary: Colors.white,
    secondary: const Color(0xFF22D3EE),
    onSecondary: Colors.black,
    error: const Color(0xFFF87171),
    onError: Colors.black,
    background: const Color(0xFF0F172A),
    onBackground: Colors.white,
    surface: const Color(0xFF1E293B),
    onSurface: Colors.white,
  );

  // ================= LIGHT THEME =================

  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _lightColorScheme,
    scaffoldBackgroundColor: _lightColorScheme.background,
    textTheme: GoogleFonts.interTextTheme(),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );

  // ================= DARK THEME =================

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    colorScheme: _darkColorScheme,
    scaffoldBackgroundColor: _darkColorScheme.background,
    textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme),
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: false,
    ),
    cardTheme: CardThemeData(
      elevation: 0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
      ),
    ),
  );
}