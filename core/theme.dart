import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Akul4Theme {
  static const Color primary = Color(0xFF00E5FF);
  static const Color secondary = Color(0xFF7C4DFF);
  static const Color darkBg = Color(0xFF0B0E14);
  static const Color darkSurface = Color(0xFF151A23);
  static const Color lightBg = Color(0xFFF5F7FA);
  static const Color lightSurface = Colors.white;

  static ThemeData getTheme({required bool isLight, required bool isAmoled}) {
    final textTheme = GoogleFonts.interTextTheme();
    final base = isLight ? ThemeData.light() : ThemeData.dark();

    return base.copyWith(
      scaffoldBackgroundColor: isLight ? lightBg : (isAmoled ? Colors.black : darkBg),
      colorScheme: base.colorScheme.copyWith(
        primary: primary,
        secondary: secondary,
        surface: isLight ? lightSurface : (isAmoled ? const Color(0xFF111111) : darkSurface),
        error: const Color(0xFFFF5252),
      ),
      textTheme: textTheme.apply(
        bodyColor: isLight ? Colors.black87 : Colors.white,
        displayColor: isLight ? Colors.black : Colors.white,
      ),
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: isLight ? Colors.black : Colors.white),
        titleTextStyle: GoogleFonts.inter(
          fontSize: 20, fontWeight: FontWeight.w600,
          color: isLight ? Colors.black : Colors.white,
        ),
      ),
      cardTheme: CardTheme(
        color: isLight ? lightSurface : (isAmoled ? const Color(0xFF111111) : darkSurface),
        elevation: 0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: isLight ? Colors.black12 : Colors.white12, width: 1),
        ),
      ),
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: isLight ? lightSurface : (isAmoled ? Colors.black : darkSurface),
        indicatorColor: primary.withOpacity(0.2),
        labelTextStyle: MaterialStateProperty.all(
          GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500),
        ),
      ),
    );
  }
}