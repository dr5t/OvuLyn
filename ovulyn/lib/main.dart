import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'core/supabase_client.dart';
import 'core/notification_engine.dart';
import 'core/background_task_manager.dart';
import 'core/ai_service.dart';

import 'core/error_boundary.dart';
import 'package:provider/provider.dart';
import 'core/theme_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ErrorBoundary.initialize(); // Initialize Global Error Boundary First
  
  await SupabaseManager.initialize();
  await NotificationEngine().initialize();
  await BackgroundTaskManager.initialize();
  AIService().initialize();
  
  runApp(
    ChangeNotifierProvider(
      create: (_) => ThemeProvider(),
      child: const OvuLynApp(),
    ),
  );
}

class OvuLynApp extends StatelessWidget {
  const OvuLynApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          title: 'OvuLyn',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.getTheme(
            phase: themeProvider.currentPhase, 
            mode: themeProvider.themeMode, 
            premiumTheme: themeProvider.activePremiumTheme, 
            brightness: Brightness.light
          ),
          darkTheme: AppTheme.getTheme(
            phase: themeProvider.currentPhase, 
            mode: themeProvider.themeMode, 
            premiumTheme: themeProvider.activePremiumTheme, 
            brightness: Brightness.dark
          ),
          themeMode: ThemeMode.system,
          home: const SplashScreen(),
        );
      },
    );
  }
}
