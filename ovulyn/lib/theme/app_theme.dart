import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../core/theme_provider.dart';

class AppTheme {
  static const Color success = Color(0xFF10B981);
  static const Color warning = Color(0xFFF59E0B);
  static const Color danger = Color(0xFFEF4444);
  
  static const Color backgroundLight = Color(0xFFFAFAFC);
  static const Color backgroundDark = Color(0xFF111827);

  // 1. Adaptive Cycle Theme Colors
  static Color _getAdaptivePrimary(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual: return const Color(0xFF673AB7); // Deep Plum
      case CyclePhase.follicular: return const Color(0xFFD1C4E9); // Lavender Glow
      case CyclePhase.ovulatory: return const Color(0xFFFFC107); // Golden Bloom
      case CyclePhase.luteal: return const Color(0xFFFF5722); // Sunset Rose
    }
  }

  static Color _getAdaptiveSecondary(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual: return const Color(0xFF512DA8);
      case CyclePhase.follicular: return const Color(0xFFB39DDB);
      case CyclePhase.ovulatory: return const Color(0xFFFFA000);
      case CyclePhase.luteal: return const Color(0xFFE64A19);
    }
  }

  // 2. Custom Premium Theme Colors
  static Color _getPremiumPrimary(PremiumTheme theme) {
    switch (theme) {
      case PremiumTheme.lavenderDreams: return const Color(0xFFE1BEE7); // Soft Purple
      case PremiumTheme.sakuraBloom: return const Color(0xFFF8BBD0); // Pink
      case PremiumTheme.roseGarden: return const Color(0xFFEC407A); // Rose Pink
      case PremiumTheme.sunflowerGlow: return const Color(0xFFFFE082); // Yellow
      case PremiumTheme.lotusSerenity: return const Color(0xFFF5F5F5); // White/Offwhite
      
      case PremiumTheme.springBlossom: return const Color(0xFFA5D6A7); // Green
      case PremiumTheme.summerBreeze: return const Color(0xFF81D4FA); // Sky Blue
      case PremiumTheme.autumnLeaves: return const Color(0xFFFFB74D); // Orange
      case PremiumTheme.winterFrost: return const Color(0xFFB2EBF2); // Ice Blue

      case PremiumTheme.neonAurora: return const Color(0xFFD500F9); // Neon Purple
      case PremiumTheme.cosmicGalaxy: return const Color(0xFF3F51B5); // Indigo
      case PremiumTheme.sunsetHorizon: return const Color(0xFFFF5722); // Orange
      case PremiumTheme.oceanMist: return const Color(0xFF00BCD4); // Aqua
      case PremiumTheme.midnightAurora: return const Color(0xFF311B92); // Deep Purple

      case PremiumTheme.calm: return const Color(0xFFC5CAE9); // Blue Lavender
      case PremiumTheme.happy: return const Color(0xFFFFF59D); // Yellow Pink
      case PremiumTheme.romantic: return const Color(0xFFF48FB1); // Rose Gold
      case PremiumTheme.focus: return const Color(0xFF1A237E); // Deep Indigo
      case PremiumTheme.relax: return const Color(0xFFAED581); // Mint Green
    }
  }

  static Color _getPremiumSecondary(PremiumTheme theme) {
    switch (theme) {
      case PremiumTheme.lavenderDreams: return const Color(0xFFCE93D8); 
      case PremiumTheme.sakuraBloom: return const Color(0xFFF48FB1); 
      case PremiumTheme.roseGarden: return const Color(0xFF880E4F); // Burgundy
      case PremiumTheme.sunflowerGlow: return const Color(0xFFFFF59D); // Cream
      case PremiumTheme.lotusSerenity: return const Color(0xFFE1BEE7); // Purple tint
      
      case PremiumTheme.springBlossom: return const Color(0xFFF8BBD0); // Pink
      case PremiumTheme.summerBreeze: return const Color(0xFF4FC3F7); 
      case PremiumTheme.autumnLeaves: return const Color(0xFF795548); // Brown
      case PremiumTheme.winterFrost: return const Color(0xFF80DEEA); 

      case PremiumTheme.neonAurora: return const Color(0xFF00E5FF); // Cyan
      case PremiumTheme.cosmicGalaxy: return const Color(0xFFE91E63); // Pink
      case PremiumTheme.sunsetHorizon: return const Color(0xFF9C27B0); // Purple
      case PremiumTheme.oceanMist: return const Color(0xFF2196F3); // Blue
      case PremiumTheme.midnightAurora: return const Color(0xFF000000); // Black

      case PremiumTheme.calm: return const Color(0xFF9FA8DA);
      case PremiumTheme.happy: return const Color(0xFFFFAB40);
      case PremiumTheme.romantic: return const Color(0xFFF06292); 
      case PremiumTheme.focus: return const Color(0xFF303F9F); 
      case PremiumTheme.relax: return const Color(0xFF81C784); 
    }
  }

  static ThemeData getTheme({
    required CyclePhase phase, 
    required AppThemeMode mode, 
    PremiumTheme? premiumTheme,
    required Brightness brightness
  }) {
    final bool isDark = brightness == Brightness.dark;
    
    final Color primary = (mode == AppThemeMode.custom && premiumTheme != null)
        ? _getPremiumPrimary(premiumTheme)
        : _getAdaptivePrimary(phase);
        
    final Color secondary = (mode == AppThemeMode.custom && premiumTheme != null)
        ? _getPremiumSecondary(premiumTheme)
        : _getAdaptiveSecondary(phase);
        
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
  static ThemeData get lightTheme => getTheme(phase: CyclePhase.follicular, mode: AppThemeMode.adaptive, brightness: Brightness.light);
  static ThemeData get darkTheme => getTheme(phase: CyclePhase.follicular, mode: AppThemeMode.adaptive, brightness: Brightness.dark);
}
