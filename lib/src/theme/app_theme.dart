import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  static const Color background = Color(0xFF121212);
  static const Color cardColor = Color(0xFF1E1E1E);
  static const Color primaryAccent = Color(0xFF39FF14); // Neon Green
  static const Color secondaryText = Colors.white;
  static const Color greyText = Colors.grey;

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      scaffoldBackgroundColor: background,
      primaryColor: primaryAccent,
      colorScheme: const ColorScheme.dark(
        primary: primaryAccent,
        surface: cardColor,
        background: background,
        onPrimary: Colors.black,
        onSurface: Colors.white,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.oswald(
            fontSize: 32, fontWeight: FontWeight.bold, color: secondaryText),
        displayMedium: GoogleFonts.oswald(
            fontSize: 24, fontWeight: FontWeight.bold, color: secondaryText),
        titleLarge: GoogleFonts.oswald(
            fontSize: 20, fontWeight: FontWeight.w600, color: secondaryText),
        bodyLarge: GoogleFonts.lato(fontSize: 16, color: secondaryText),
        bodyMedium: GoogleFonts.lato(fontSize: 14, color: Colors.grey),
      ),
      /* cardTheme: CardTheme(
        color: cardColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        elevation: 0,
      ), */
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: primaryAccent,
          foregroundColor: Colors.black,
          textStyle: GoogleFonts.oswald(fontWeight: FontWeight.bold),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
      ),
      snackBarTheme: const SnackBarThemeData(
        backgroundColor: cardColor,
        contentTextStyle: TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}
