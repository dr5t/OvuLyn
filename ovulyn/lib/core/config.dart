enum Environment {
  dev,
  staging,
  prod,
}

class AppConfig {
  final Environment environment;
  final String apiBaseUrl;
  final String supabaseUrl;
  final String supabaseAnonKey;

  AppConfig({
    required this.environment,
    required this.apiBaseUrl,
    required this.supabaseUrl,
    required this.supabaseAnonKey,
  });

  static late AppConfig _instance;

  static void initialize(AppConfig config) {
    _instance = config;
  }

  static AppConfig get instance => _instance;
}
