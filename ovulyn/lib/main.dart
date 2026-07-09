import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'core/supabase_client.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await SupabaseManager.initialize();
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
      home: const WelcomeScreen(),
    );
  }
}
