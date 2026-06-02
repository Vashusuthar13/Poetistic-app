import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color black = Color(0xFF0A0A0A);
  static const Color white = Color(0xFFF5F3EF);
  static const Color cream = Color(0xFFF0EDE6);
  static const Color cardBg = Color(0xFF1A1A1A);
  static const Color accent = Color(0xFFE8C547);
  static const Color grey100 = Color(0xFFE8E5DF);
  static const Color grey400 = Color(0xFF9E9B95);
  static const Color grey600 = Color(0xFF6B6862);
  static const Color grey800 = Color(0xFF2E2C29);

  static ThemeData get lightTheme {
    return ThemeData(
      brightness: Brightness.light,
      scaffoldBackgroundColor: cream,
      colorScheme: const ColorScheme.light(
        primary: black,
        secondary: accent,
        surface: white,
        background: cream,
      ),
      textTheme: GoogleFonts.playfairDisplayTextTheme().copyWith(
        bodyLarge: GoogleFonts.lato(color: black, fontSize: 16),
        bodyMedium: GoogleFonts.lato(color: grey600, fontSize: 14),
        bodySmall: GoogleFonts.lato(color: grey400, fontSize: 12),
        titleLarge: GoogleFonts.playfairDisplay(
            color: black, fontSize: 22, fontWeight: FontWeight.w700),
        titleMedium: GoogleFonts.playfairDisplay(
            color: black, fontSize: 18, fontWeight: FontWeight.w600),
        labelLarge: GoogleFonts.lato(
            color: black, fontSize: 14, fontWeight: FontWeight.w600),
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: cream,
        elevation: 0,
        iconTheme: const IconThemeData(color: black),
        titleTextStyle: GoogleFonts.playfairDisplay(
            color: black, fontSize: 20, fontWeight: FontWeight.w700),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: white,
        selectedItemColor: black,
        unselectedItemColor: grey400,
        elevation: 10,
      ),
    );
  }
}