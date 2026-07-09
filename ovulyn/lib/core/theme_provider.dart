import 'package:flutter/material.dart';

enum CyclePhase {
  menstrual,
  follicular,
  ovulatory,
  luteal
}

enum AppThemeMode {
  adaptive,
  custom
}

enum PremiumTheme {
  // Flowers
  lavenderDreams,
  sakuraBloom,
  roseGarden,
  sunflowerGlow,
  lotusSerenity,
  
  // Seasons
  springBlossom,
  summerBreeze,
  autumnLeaves,
  winterFrost,
  
  // Gradients
  neonAurora,
  cosmicGalaxy,
  sunsetHorizon,
  oceanMist,
  midnightAurora,
  
  // Moods
  calm,
  happy,
  romantic,
  focus,
  relax
}

class ThemeProvider extends ChangeNotifier {
  CyclePhase _currentPhase = CyclePhase.follicular; // Default Phase
  AppThemeMode _themeMode = AppThemeMode.adaptive;
  PremiumTheme? _activePremiumTheme;

  CyclePhase get currentPhase => _currentPhase;
  AppThemeMode get themeMode => _themeMode;
  PremiumTheme? get activePremiumTheme => _activePremiumTheme;

  void updatePhase(CyclePhase phase) {
    if (_currentPhase != phase) {
      _currentPhase = phase;
      notifyListeners();
    }
  }

  void setThemeMode(AppThemeMode mode) {
    if (_themeMode != mode) {
      _themeMode = mode;
      notifyListeners();
    }
  }

  void setPremiumTheme(PremiumTheme theme) {
    if (_activePremiumTheme != theme) {
      _activePremiumTheme = theme;
      _themeMode = AppThemeMode.custom;
      notifyListeners();
    }
  }

  // Helper to cycle to the next phase for testing
  void cycleNextPhase() {
    final nextIndex = (_currentPhase.index + 1) % CyclePhase.values.length;
    updatePhase(CyclePhase.values[nextIndex]);
  }
}
