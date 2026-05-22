import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppTheme {
  // ================= CUSTOM COLORS =================
  static const Color cream = Color(0xFFF2EDC2);
  static const Color greenDark = Color(0xFF346739);
  static const Color greenLight = Color(0xFF9FCB98);
  static const Color greenMedium = Color(0xFF79AE6F);

  // ================= LIGHT THEME =================
  static ThemeData light = ThemeData(
    brightness: Brightness.light,

    // ================= COLOR SCHEME =================
    colorScheme: const ColorScheme.light(
      primary: greenDark,
      secondary: greenMedium,
      surface: cream,
    ),

    // ================= BACKGROUND =================
    scaffoldBackgroundColor: Colors.white,

    // ================= APPBAR =================
    appBarTheme: AppBarTheme(
      backgroundColor: greenDark,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,

      titleTextStyle: GoogleFonts.kavoon(
        fontSize: 20,
        color: Colors.white,
      ),
    ),

    // ================= CARD =================
    cardTheme: CardThemeData(
      color: greenLight,
      elevation: 3,
      shadowColor: Colors.black26,  
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    // ================= DIALOG =================
    dialogTheme: DialogThemeData(
      backgroundColor: cream,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      titleTextStyle: GoogleFonts.kavoon(
        fontSize: 20,
        color: greenDark,
      ),

      contentTextStyle: GoogleFonts.inriaSans(
        fontSize: 14,
        color: Colors.black87,
      ),
    ),

    // ================= TEXT THEME =================
    textTheme: TextTheme(
      // JUDUL BESAR
      titleLarge: GoogleFonts.kavoon(
        fontSize: 26,
        color: Colors.black,
      ),

      // SUBTITLE
      titleMedium: GoogleFonts.karma(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),

      // TEXT ISI
      bodyMedium: GoogleFonts.inriaSans(
        fontSize: 14,
        fontWeight: FontWeight.bold,
        color: Colors.black87,
      ),

      // TEXT KECIL
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        color: Colors.black54,
      ),
    ),

    // ================= BUTTON =================
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: greenDark,
        foregroundColor: Colors.white,
        elevation: 2,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),

        textStyle: GoogleFonts.karma(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    // ================= INPUT =================
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.7),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: greenDark,
          width: 2,
        ),
      ),

      hintStyle: GoogleFonts.inter(
        color: Colors.black45,
      ),
    ),

    // ================= ICON =================
    iconTheme: const IconThemeData(
      color: greenDark,
      size: 24,
    ),

    // ================= FAB =================
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: greenDark,
      foregroundColor: Colors.white,
    ),

    // ================= DIVIDER =================
    dividerTheme: const DividerThemeData(
      color: Colors.black12,
      thickness: 1,
    ),
  );

  // ================= DARK THEME =================
  static ThemeData dark = ThemeData(
    brightness: Brightness.dark,

    // ================= COLOR SCHEME =================
    colorScheme: const ColorScheme.dark(
      primary: greenMedium,
      secondary: greenLight,
      surface: Color(0xFF1E2A1F),
    ),

    // ================= BACKGROUND =================
    scaffoldBackgroundColor: Color(0xFF182218),

    // ================= APPBAR =================
    appBarTheme: AppBarTheme(
      backgroundColor: greenDark,
      foregroundColor: Colors.white,
      elevation: 0,
      centerTitle: true,

      titleTextStyle: GoogleFonts.kavoon(
        fontSize: 20,
        color: Colors.white,
      ),
    ),

    // ================= CARD =================
    cardTheme: CardThemeData(
      color: const Color(0xFF243624),
      elevation: 3,

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),
    ),

    // ================= DIALOG =================
    dialogTheme: DialogThemeData(
      backgroundColor: const Color(0xFF243624),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
      ),

      titleTextStyle: GoogleFonts.kavoon(
        fontSize: 20,
        color: cream,
      ),

      contentTextStyle: GoogleFonts.inriaSans(
        fontSize: 14,
        color: Colors.white70,
      ),
    ),

    // ================= TEXT =================
    textTheme: TextTheme(
      // JUDUL
      titleLarge: GoogleFonts.kavoon(
        fontSize: 24,
        color: cream,
      ),

      // SUBTITLE
      titleMedium: GoogleFonts.karma(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),

      // BODY
      bodyMedium: GoogleFonts.inriaSans(
        fontSize: 14,
        color: Colors.white70,
      ),

      // SMALL
      bodySmall: GoogleFonts.inter(
        fontSize: 12,
        color: Colors.white54,
      ),
    ),

    // ================= BUTTON =================
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor: greenMedium,
        foregroundColor: Colors.black,

        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),

        textStyle: GoogleFonts.karma(
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
    ),

    // ================= INPUT =================
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: Colors.white.withOpacity(0.08),

      contentPadding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),

      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),

      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: BorderSide.none,
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(
          color: greenLight,
          width: 2,
        ),
      ),

      hintStyle: GoogleFonts.inter(
        color: Colors.white38,
      ),
    ),

    // ================= ICON =================
    iconTheme: const IconThemeData(
      color: greenLight,
      size: 24,
    ),

    // ================= FAB =================
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: greenMedium,
      foregroundColor: Colors.black,
    ),

    // ================= DIVIDER =================
    dividerTheme: const DividerThemeData(
      color: Colors.white12,
      thickness: 1,
    ),
  );
}