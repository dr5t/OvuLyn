import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';
import 'screens/onboarding/welcome_screen.dart';
import 'core/supabase_client.dart';
import 'core/notification_engine.dart';
import 'core/background_task_manager.dart';
import 'core/ai_service.dart';

import 'core/error_boundary.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import 'core/theme_provider.dart';

import 'package:flutter_dotenv/flutter_dotenv.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  ErrorBoundary.initialize(); // Initialize Global Error Boundary First
  
  try { await dotenv.load(fileName: ".env"); } catch (e) { debugPrint('dotenv: $e'); }
  try { await SupabaseManager.initialize(); } catch (e) { debugPrint('Supabase: $e'); }
  try { await NotificationEngine().initialize(); } catch (e) { debugPrint('Notifications: $e'); }
  try { await BackgroundTaskManager.initialize(); } catch (e) { debugPrint('BackgroundTasks: $e'); }
  try { AIService().initialize(); } catch (e) { debugPrint('AI: $e'); }
  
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
          
          // Localization setup
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [
            Locale('en', ''), // English
          ],

          // Accessibility (a11y) Text Scaler Guard
          // Prevents the UI from breaking if a user has 300% font size set, capping it to a safe 1.5x max.
          builder: (context, widget) {
            final mediaQueryData = MediaQuery.of(context);
            // Cap text scale factor to 1.5 to preserve layout while supporting a11y
            final constrainedTextScale = mediaQueryData.textScaler.clamp(minScaleFactor: 1.0, maxScaleFactor: 1.5);
            return MediaQuery(
              data: mediaQueryData.copyWith(textScaler: constrainedTextScale),
              child: widget!,
            );
          },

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
          themeMode: themeProvider.brightnessMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
