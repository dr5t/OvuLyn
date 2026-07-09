import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme_provider.dart';
import 'ovulyn_theme.dart';

class AppTheme {
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  
  static const Color borderLight = Color(0x14000000); // 8% black
  static const Color borderDark = Color(0x14FFFFFF); // 8% white

  static OvulynTheme _getAdaptiveTheme(CyclePhase phase, Brightness brightness) {
    final bool isDark = brightness == Brightness.dark;
    
    // Adaptive maps to a clean, Discord-like minimal interface
    final bg = isDark ? const Color(0xFF111827) : const Color(0xFFFAFAFC);
    final surface = isDark ? const Color(0xFF1F2937) : const Color(0xFFFFFFFF);
    final surfaceElevated = isDark ? const Color(0xFF374151) : const Color(0xFFF3F4F6);
    final textP = isDark ? const Color(0xFFF9FAFB) : const Color(0xFF111827);
    final textS = isDark ? const Color(0xFF9CA3AF) : const Color(0xFF6B7280);
    final border = isDark ? borderDark : borderLight;

    Color primary;
    Color secondary;
    
    switch (phase) {
      case CyclePhase.menstrual: 
        primary = const Color(0xFF673AB7);
        secondary = const Color(0xFFD1C4E9);
        break;
      case CyclePhase.follicular: 
        primary = const Color(0xFF8B5CF6);
        secondary = const Color(0xFFDDD6FE);
        break;
      case CyclePhase.ovulatory: 
        primary = const Color(0xFFF59E0B);
        secondary = const Color(0xFFFDE68A);
        break;
      case CyclePhase.luteal: 
        primary = const Color(0xFFEC4899);
        secondary = const Color(0xFFFBCFE8);
        break;
    }

    return OvulynTheme(
      background: bg,
      surface: surface,
      surfaceElevated: surfaceElevated,
      primary: primary,
      secondary: secondary,
      textPrimary: textP,
      textSecondary: textS,
      glow: primary.withValues(alpha: 0.5),
      border: border,
      userBubble: primary,
      aiBubble: surfaceElevated,
      typingIndicator: secondary,
    );
  }

  static OvulynTheme _getPremiumTheme(PremiumTheme theme) {
    switch (theme) {
      case PremiumTheme.lavenderDreams:
        return const OvulynTheme(
          background: Color(0xFF130B24),
          surface: Color(0xFF2D2157),
          surfaceElevated: Color(0xFF3A2C6D),
          primary: Color(0xFFB084FF),
          secondary: Color(0xFFD8B4FE),
          textPrimary: Color(0xFFFFFFFF),
          textSecondary: Color(0xFFC4B5FD),
          glow: Color(0xFFC084FC),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFFB084FF),
          aiBubble: Color(0xFF2D2157),
          typingIndicator: Color(0xFFC084FC),
        );
      case PremiumTheme.sakuraBloom:
        return const OvulynTheme(
          background: Color(0xFF1A1024),
          surface: Color(0xFF40204D),
          surfaceElevated: Color(0xFF4B1F50),
          primary: Color(0xFFFF9ECF),
          secondary: Color(0xFFFFD6E8),
          textPrimary: Color(0xFFFFF7FB),
          textSecondary: Color(0xFFFBCFE8),
          glow: Color(0xFFFF7AB8),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFFFF9ECF),
          aiBubble: Color(0xFF40204D),
          typingIndicator: Color(0xFFFF7AB8),
        );
      case PremiumTheme.roseGarden:
        return const OvulynTheme(
          background: Color(0xFF1B0812),
          surface: Color(0xFF592039),
          surfaceElevated: Color(0xFF4D1730),
          primary: Color(0xFFFF6B9A),
          secondary: Color(0xFFFFB6C9),
          textPrimary: Color(0xFFFFF5F7),
          textSecondary: Color(0xFFFECDD3),
          glow: Color(0xFFFF5C8A),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFFFF6B9A),
          aiBubble: Color(0xFF592039),
          typingIndicator: Color(0xFFFF5C8A),
        );
      case PremiumTheme.cosmicGalaxy:
        return const OvulynTheme(
          background: Color(0xFF050816),
          surface: Color(0xFF1B2248),
          surfaceElevated: Color(0xFF141B3A),
          primary: Color(0xFF7C5CFF),
          secondary: Color(0xFF4FD1FF),
          textPrimary: Color(0xFFF8FAFC),
          textSecondary: Color(0xFFCBD5E1),
          glow: Color(0xFF9F7AEA),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFF7C5CFF),
          aiBubble: Color(0xFF1B2248),
          typingIndicator: Color(0xFF00E5FF),
        );
      case PremiumTheme.midnightAurora:
        return const OvulynTheme(
          background: Color(0xFF030303),
          surface: Color(0xFF171A2B),
          surfaceElevated: Color(0xFF0E1021),
          primary: Color(0xFF9A6DFF),
          secondary: Color(0xFF36D7FF),
          textPrimary: Color(0xFFFFFFFF),
          textSecondary: Color(0xFF94A3B8),
          glow: Color(0xFFB56EFF),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFF9A6DFF),
          aiBubble: Color(0xFF171A2B),
          typingIndicator: Color(0xFF36D7FF),
        );
      case PremiumTheme.winterFrost:
        return const OvulynTheme(
          background: Color(0xFF0D1B2A),
          surface: Color(0xFF315A84),
          surfaceElevated: Color(0xFF24486A),
          primary: Color(0xFF9ED8FF),
          secondary: Color(0xFFD6F1FF),
          textPrimary: Color(0xFFF8FCFF),
          textSecondary: Color(0xFFBAE6FD),
          glow: Color(0xFF7ADFFF),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFF9ED8FF),
          aiBubble: Color(0xFF315A84),
          typingIndicator: Color(0xFF7ADFFF),
        );
      case PremiumTheme.sunflowerGlow:
        return const OvulynTheme(
          background: Color(0xFF2A1204),
          surface: Color(0xFF804512),
          surfaceElevated: Color(0xFF66300A),
          primary: Color(0xFFFFD54A),
          secondary: Color(0xFFFFF0A8),
          textPrimary: Color(0xFFFFFDF5),
          textSecondary: Color(0xFFFEF3C7),
          glow: Color(0xFFFFB800),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFFFFD54A),
          aiBubble: Color(0xFF804512),
          typingIndicator: Color(0xFFFFB800),
        );
      case PremiumTheme.oceanMist:
        return const OvulynTheme(
          background: Color(0xFF031B22),
          surface: Color(0xFF0D6780),
          surfaceElevated: Color(0xFF0A5166),
          primary: Color(0xFF4FDFFF),
          secondary: Color(0xFFB5F5FF),
          textPrimary: Color(0xFFF4FCFF),
          textSecondary: Color(0xFFCFFAFE),
          glow: Color(0xFF36C7F4),
          border: Color(0x14FFFFFF),
          userBubble: Color(0xFF4FDFFF),
          aiBubble: Color(0xFF0D6780),
          typingIndicator: Color(0xFF36C7F4),
        );
    }
  }

  static ThemeData getTheme({
    required CyclePhase phase, 
    required AppThemeMode mode, 
    PremiumTheme? premiumTheme,
    required Brightness brightness
  }) {
    final OvulynTheme ovulynTheme = (mode == AppThemeMode.custom && premiumTheme != null)
        ? _getPremiumTheme(premiumTheme)
        : _getAdaptiveTheme(phase, brightness);

    final textTheme = brightness == Brightness.dark ? ThemeData.dark().textTheme : ThemeData.light().textTheme;
    final interTheme = GoogleFonts.interTextTheme(textTheme);
    
    final customTextTheme = interTheme.copyWith(
      displayLarge: GoogleFonts.outfit(textStyle: interTheme.displayLarge),
      displayMedium: GoogleFonts.outfit(textStyle: interTheme.displayMedium),
      displaySmall: GoogleFonts.outfit(textStyle: interTheme.displaySmall),
      headlineLarge: GoogleFonts.outfit(textStyle: interTheme.headlineLarge),
      headlineMedium: GoogleFonts.outfit(textStyle: interTheme.headlineMedium),
      headlineSmall: GoogleFonts.outfit(textStyle: interTheme.headlineSmall),
      titleLarge: GoogleFonts.outfit(textStyle: interTheme.titleLarge),
      titleMedium: GoogleFonts.outfit(textStyle: interTheme.titleMedium),
      titleSmall: GoogleFonts.outfit(textStyle: interTheme.titleSmall),
    ).apply(
      bodyColor: ovulynTheme.textPrimary,
      displayColor: ovulynTheme.textPrimary,
    );

    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: ovulynTheme.background,
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: ovulynTheme.primary,
        onPrimary: Colors.white,
        secondary: ovulynTheme.secondary,
        onSecondary: Colors.white,
        error: danger,
        onError: Colors.white,
        surface: ovulynTheme.background,
        onSurface: ovulynTheme.textPrimary,
      ),
      extensions: <ThemeExtension<dynamic>>[
        ovulynTheme,
      ],
      textTheme: customTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: ovulynTheme.background,
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: ovulynTheme.textPrimary),
        titleTextStyle: GoogleFonts.outfit(
          color: ovulynTheme.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: ovulynTheme.surfaceElevated,
        selectedItemColor: ovulynTheme.primary,
        unselectedItemColor: ovulynTheme.textSecondary,
        showUnselectedLabels: true,
        type: BottomNavigationBarType.fixed,
      ),
      cardColor: ovulynTheme.surface,
      cardTheme: CardThemeData(
        color: ovulynTheme.surface,
        elevation: 0.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: ovulynTheme.border),
        ),
      ),
    );
  }

  // Fallbacks for main if context is missing
  static ThemeData get lightTheme => getTheme(phase: CyclePhase.follicular, mode: AppThemeMode.adaptive, brightness: Brightness.light);
  static ThemeData get darkTheme => getTheme(phase: CyclePhase.follicular, mode: AppThemeMode.adaptive, brightness: Brightness.dark);
}
