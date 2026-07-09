import 'package:flutter/material.dart';
import 'main.dart' as app;
import 'core/config.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Prod Environment
  AppConfig.initialize(
    AppConfig(
      environment: Environment.prod,
      apiBaseUrl: 'https://api.ovulyn.com',
      supabaseUrl: 'https://prod.supabase.co',
      supabaseAnonKey: 'prod_key',
    ),
  );

  await app.main();
}
