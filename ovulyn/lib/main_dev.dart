import 'package:flutter/material.dart';
import 'main.dart' as app;
import 'core/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Dev Environment
  AppConfig.initialize(
    AppConfig(
      environment: Environment.dev,
      apiBaseUrl: 'https://dev-api.ovulyn.com',
      supabaseUrl: 'https://mock-dev.supabase.co',
      supabaseAnonKey: 'mock_dev_key',
    ),
  );

  await app.main();
}
