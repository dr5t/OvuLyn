class FeatureFlags {
  static final FeatureFlags _instance = FeatureFlags._internal();
  factory FeatureFlags() => _instance;
  FeatureFlags._internal();

  // In a real app, these would sync with a backend service (e.g. Supabase, Firebase Remote Config)
  final Map<String, bool> _flags = {
    'enable_partner_mode': true,
    'enable_ai_v2': false,
    'enable_invite_gate': false,
    'enable_annual_wrapped': false,
  };

  bool isEnabled(String featureName) {
    return _flags[featureName] ?? false;
  }

  void toggleFeature(String featureName, bool value) {
    // Only product_admin, engineering_admin, or super_admin should call this in a real scenario
    _flags[featureName] = value;
  }

  Map<String, bool> get allFlags => Map.unmodifiable(_flags);
}
