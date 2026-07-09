import 'package:flutter/material.dart';

enum CyclePhase {
  menstrual,
  follicular,
  ovulatory,
  luteal
}

class ThemeProvider extends ChangeNotifier {
  CyclePhase _currentPhase = CyclePhase.follicular; // Default

  CyclePhase get currentPhase => _currentPhase;

  void updatePhase(CyclePhase phase) {
    if (_currentPhase != phase) {
      _currentPhase = phase;
      notifyListeners();
    }
  }

  // Helper to cycle to the next phase for testing
  void cycleNextPhase() {
    final nextIndex = (_currentPhase.index + 1) % CyclePhase.values.length;
    updatePhase(CyclePhase.values[nextIndex]);
  }
}
