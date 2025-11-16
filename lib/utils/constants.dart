import 'package:flutter/material.dart';

// App Constants
class AppConstants {
  static const String appName = 'Islamic Tarbiyah';
  static const String appVersion = '1.0.0';

  // Material Levels
  static const String levelPemula = 'Pemula';
  static const String levelMenengah = 'Menengah';
  static const String levelLanjut = 'Lanjut';

  static const List<String> levels = [
    levelPemula,
    levelMenengah,
    levelLanjut,
  ];

  // Category Icons Mapping
  static const Map<String, IconData> categoryIcons = {
    'book': Icons.menu_book,
    'prayer': Icons.mosque,
    'heart': Icons.favorite,
    'history': Icons.history_edu,
  };

  // Shared Preferences Keys
  static const String keyThemeMode = 'theme_mode';
  static const String keyLastReadMaterial = 'last_read_material';
  static const String keyRecentSearches = 'recent_searches';
}

// App Theme
class AppTheme {
  // Light Theme Colors
  static const Color primaryLight = Color(0xFF00796B); // Teal 700
  static const Color primaryLightVariant = Color(0xFF004D40); // Teal 900
  static const Color secondaryLight = Color(0xFFFFB300); // Amber 600
  static const Color backgroundLight = Color(0xFFF5F5F5);
  static const Color surfaceLight = Colors.white;

  // Dark Theme Colors
  static const Color primaryDark = Color(0xFF26A69A); // Teal 400
  static const Color primaryDarkVariant = Color(0xFF00796B); // Teal 700
  static const Color secondaryDark = Color(0xFFFFCA28); // Amber 400
  static const Color backgroundDark = Color(0xFF121212);
  static const Color surfaceDark = Color(0xFF1E1E1E);

  // Light Theme
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    colorScheme: ColorScheme.light(
      primary: primaryLight,
      primaryContainer: primaryLightVariant,
      secondary: secondaryLight,
      surface: surfaceLight,
      background: backgroundLight,
    ),
    scaffoldBackgroundColor: backgroundLight,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: primaryLight,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardTheme(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: secondaryLight,
      foregroundColor: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryLight,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[100],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryLight, width: 2),
      ),
    ),
  );

  // Dark Theme
  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    colorScheme: ColorScheme.dark(
      primary: primaryDark,
      primaryContainer: primaryDarkVariant,
      secondary: secondaryDark,
      surface: surfaceDark,
      background: backgroundDark,
    ),
    scaffoldBackgroundColor: backgroundDark,
    appBarTheme: const AppBarTheme(
      elevation: 0,
      centerTitle: true,
      backgroundColor: surfaceDark,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardTheme(
      elevation: 2,
      color: surfaceDark,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: secondaryDark,
      foregroundColor: Colors.black,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: primaryDark,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.grey[850],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(8),
        borderSide: const BorderSide(color: primaryDark, width: 2),
      ),
    ),
  );
}

// Level Colors
class LevelColors {
  static const Color pemula = Color(0xFF4CAF50); // Green
  static const Color menengah = Color(0xFFFF9800); // Orange
  static const Color lanjut = Color(0xFFF44336); // Red

  static Color getColor(String level) {
    switch (level) {
      case AppConstants.levelPemula:
        return pemula;
      case AppConstants.levelMenengah:
        return menengah;
      case AppConstants.levelLanjut:
        return lanjut;
      default:
        return pemula;
    }
  }
}
