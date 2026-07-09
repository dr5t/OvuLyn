import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme_provider.dart';

class AppTheme {
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  
  static const Color backgroundLight = Color(0xFFFAFAFC);
  static const Color backgroundDark = Color(0xFF111827);

  static Color _getPrimaryColor(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual: return const Color(0xFF673AB7); // Deep Purple
      case CyclePhase.follicular: return const Color(0xFFF48FB1); // Soft Pink
      case CyclePhase.ovulatory: return const Color(0xFFFFC107); // Gold
      case CyclePhase.luteal: return const Color(0xFFFF5722); // Sunset Orange
    }
  }

  static Color _getSecondaryColor(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual: return const Color(0xFF512DA8); // Darker Purple
      case CyclePhase.follicular: return const Color(0xFFF06292); // Darker Pink
      case CyclePhase.ovulatory: return const Color(0xFFFFA000); // Darker Gold
      case CyclePhase.luteal: return const Color(0xFFE64A19); // Darker Orange
    }
  }

  static ThemeData getThemeForPhase(CyclePhase phase, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    final primary = _getPrimaryColor(phase);
    final secondary = _getSecondaryColor(phase);
    final bg = isDark ? backgroundDark : backgroundLight;
    final textTheme = isDark ? ThemeData.dark().textTheme : ThemeData.light().textTheme;

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: primary,
        onPrimary: Colors.white,
        secondary: secondary,
        onSecondary: Colors.white,
        error: danger,
        onError: Colors.white,
        surface: bg,
        onSurface: isDark ? Colors.white : Colors.black87,
      ),
      scaffoldBackgroundColor: bg,
      textTheme: GoogleFonts.interTextTheme(textTheme),
      appBarTheme: AppBarTheme(
        backgroundColor: bg,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: isDark ? Colors.white : Colors.black87),
        titleTextStyle: GoogleFonts.inter(
          color: isDark ? Colors.white : Colors.black87,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: isDark ? const Color(0xFF1E293B) : Colors.white,
        selectedItemColor: primary,
        unselectedItemColor: isDark ? Colors.white38 : Colors.black38,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      cardColor: isDark ? const Color(0xFF1F2937) : Colors.white,
    );
  }

  // Fallbacks for main if context is missing
  static ThemeData get lightTheme => getThemeForPhase(CyclePhase.follicular, Brightness.light);
  static ThemeData get darkTheme => getThemeForPhase(CyclePhase.follicular, Brightness.dark);
}
