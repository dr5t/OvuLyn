import 'package:workmanager/workmanager.dart';
import 'dart:developer';
import 'notification_engine.dart';

@pragma('vm:entry-point') // Mandatory if the App is obfuscated or using Flutter 3.1+
void callbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    log('Native called background task: $task');
    try {
      if (task == 'dailyZomatoInsight') {
        // In the future, this will ping Supabase to get the User's Notification Personality
        // and fetch an AI-generated personalized push notification.
        // For now, we mock it.
        final engine = NotificationEngine();
        await engine.initialize();
        
        await engine.sendZomatoStyleNotification(
          id: DateTime.now().millisecond,
          title: 'Daily Insight 🌸',
          body: 'Your uterus just sent a calendar invite 📅. Period arrives tomorrow.',
        );
      }
      return Future.value(true);
    } catch (e) {
      log('Background task failed: $e');
      return Future.value(false);
    }
  });
}

class BackgroundTaskManager {
  static Future<void> initialize() async {
    await Workmanager().initialize(
      callbackDispatcher, // The top level function, aka callbackDispatcher
      isInDebugMode: true, // If enabled it will post a notification whenever the task is running.
    );
  }

  static void scheduleDailyInsight() {
    Workmanager().registerPeriodicTask(
      'daily-insight-task',
      'dailyZomatoInsight',
      frequency: const Duration(hours: 24),
      initialDelay: const Duration(seconds: 10), // Short delay for testing
      constraints: Constraints(
        networkType: NetworkType.connected, // Need internet to fetch AI/Supabase
      ),
    );
    log('Daily Zomato Insight Task Scheduled.');
  }
}
