import 'package:flutter/material.dart';

ThemeData getApplicationTheme() {
  return ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    fontFamily: 'OpenSans',
    primaryColor: const Color(0xFF171717),
    scaffoldBackgroundColor: const Color(0xFF171717),
    textTheme: const TextTheme(
      headlineLarge: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w800,
      ),
      headlineMedium: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w800,
      ),
      headlineSmall: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w800,
      ),
      titleLarge: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w700,
      ),
      bodyLarge: TextStyle(fontFamily: 'OpenSans'),
      bodyMedium: TextStyle(fontFamily: 'OpenSans'),
      labelLarge: TextStyle(
        fontFamily: 'OpenSans',
        fontWeight: FontWeight.w700,
      ),
    ),
    colorScheme: const ColorScheme.dark(
      primary: Color(0xFF171717),
      onPrimary: Colors.white,
      surface: Color(0xFF262626),
      onSurface: Colors.white,
      secondary: Color(0xFF4A4A4A),
      onSecondary: Colors.white,
    ),
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        textStyle: const TextStyle(
          fontFamily: 'OpenSans',
          fontSize: 18,
          fontWeight: FontWeight.w700,
        ),
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        minimumSize: const Size.fromHeight(52),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        textStyle: const TextStyle(
          fontFamily: 'OpenSans',
          fontWeight: FontWeight.w700,
        ),
      ),
    ),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: const Color(0xFF262626),
      labelStyle: const TextStyle(color: Color(0xFFB0B0B0)),
      hintStyle: const TextStyle(color: Color(0xFF909090)),
      prefixIconColor: const Color(0xFFB0B0B0),
      floatingLabelBehavior: FloatingLabelBehavior.never,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFF4A4A4A)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE0E0E0), width: 1.5),
      ),
      contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
    ),
    appBarTheme: const AppBarTheme(
      centerTitle: true,
      backgroundColor: Color(0xFF171717),
      foregroundColor: Colors.white,
      elevation: 4,
      shadowColor: Colors.black,
      titleTextStyle: TextStyle(
        fontFamily: 'OpenSans',
        fontSize: 16,
        color: Colors.white,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}
