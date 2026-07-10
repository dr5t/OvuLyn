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
  lavenderDreams,
  sakuraBloom,
  roseGarden,
  cosmicGalaxy,
  winterFrost,
  sunflowerGlow,
  oceanMist,
  midnightAurora
}

class ThemeProvider extends ChangeNotifier {
  CyclePhase _currentPhase = CyclePhase.follicular; // Default Phase
  AppThemeMode _themeMode = AppThemeMode.adaptive;
  PremiumTheme? _activePremiumTheme;
  ThemeMode _brightnessMode = ThemeMode.system;
  bool _isPro = false; // Local state for OvuPro+ subscription status

  CyclePhase get currentPhase => _currentPhase;
  AppThemeMode get themeMode => _themeMode;
  PremiumTheme? get activePremiumTheme => _activePremiumTheme;
  ThemeMode get brightnessMode => _brightnessMode;
  bool get isPro => _isPro;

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

  void setBrightnessMode(ThemeMode mode) {
    if (_brightnessMode != mode) {
      _brightnessMode = mode;
      notifyListeners();
    }
  }

  void upgradeToPro() {
    _isPro = true;
    notifyListeners();
  }

  void downgradeToFree() {
    _isPro = false;
    _activePremiumTheme = null;
    _themeMode = AppThemeMode.adaptive;
    notifyListeners();
  }

  // Helper to cycle to the next phase for testing
  void cycleNextPhase() {
    final nextIndex = (_currentPhase.index + 1) % CyclePhase.values.length;
    updatePhase(CyclePhase.values[nextIndex]);
  }
}
