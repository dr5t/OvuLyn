import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'core/supabase_client.dart';
import 'core/notification_service.dart';
import 'core/ai_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseManager.initialize();
  await NotificationService().initialize();
  AIService().initialize();
  runApp(const OvuLynApp());
}

class OvuLynApp extends StatelessWidget {
  const OvuLynApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'OvuLyn',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      darkTheme: AppTheme.darkTheme,
      themeMode: ThemeMode.system,
      home: const SplashScreen(),
    );
  }
}
