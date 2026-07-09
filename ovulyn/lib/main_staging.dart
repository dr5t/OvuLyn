import 'package:flutter/material.dart';
import 'main.dart' as app;
import 'core/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Staging Environment
  AppConfig.initialize(
    AppConfig(
      environment: Environment.staging,
      apiBaseUrl: 'https://staging-api.ovulyn.com',
      supabaseUrl: 'https://mock-staging.supabase.co',
      supabaseAnonKey: 'mock_staging_key',
    ),
  );

  await app.main();
}
