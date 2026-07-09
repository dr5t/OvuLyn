import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter/material.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:flutter_timezone/flutter_timezone.dart';
import 'dart:developer';

class NotificationEngine {
  static final NotificationEngine _instance = NotificationEngine._internal();
  factory NotificationEngine() => _instance;
  NotificationEngine._internal();

  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin = FlutterLocalNotificationsPlugin();

  Future<void> initialize() async {
    // Initialize Timezones for scheduling
    tz.initializeTimeZones();
    try {
      final String currentTimeZone = (await FlutterTimezone.getLocalTimezone()).identifier;
      tz.setLocalLocation(tz.getLocation(currentTimeZone));
    } catch (e) {
      log('Could not get local timezone: $e');
    }

    const AndroidInitializationSettings initializationSettingsAndroid = AndroidInitializationSettings('@mipmap/launcher_icon');
    
    final DarwinInitializationSettings initializationSettingsDarwin = DarwinInitializationSettings(
      requestSoundPermission: true,
      requestBadgePermission: true,
      requestAlertPermission: true,
    );
    
    final InitializationSettings initializationSettings = InitializationSettings(
      android: initializationSettingsAndroid,
      iOS: initializationSettingsDarwin,
      macOS: initializationSettingsDarwin,
    );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: _onDidReceiveNotificationResponse,
    );
    log('Notification Engine Initialized');
  }

  void _onDidReceiveNotificationResponse(NotificationResponse response) {
    log('Notification clicked with payload: ${response.payload}');
  }

  Future<void> requestPermissions() async {
    final AndroidFlutterLocalNotificationsPlugin? androidImplementation = 
        flutterLocalNotificationsPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>();
    await androidImplementation?.requestNotificationsPermission();
  }

  Future<void> sendZomatoStyleNotification({
    required String title,
    required String body,
    String? payload,
    int id = 0,
  }) async {
    const AndroidNotificationDetails androidPlatformChannelSpecifics = AndroidNotificationDetails(
      'ovulyn_zomato_channel',
      'Ovulyn Insights',
      channelDescription: 'Personalized AI notifications and cycle insights.',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/launcher_icon',
      color: Color(0xFFB084FF),
    );
    
    const DarwinNotificationDetails darwinPlatformChannelSpecifics = DarwinNotificationDetails();
    
    const NotificationDetails platformChannelSpecifics = NotificationDetails(
      android: androidPlatformChannelSpecifics,
      iOS: darwinPlatformChannelSpecifics,
    );
    
    await flutterLocalNotificationsPlugin.show(
      id: id,
      title: title,
      body: body,
      notificationDetails: platformChannelSpecifics,
      payload: payload,
    );
  }

  /// Schedules empathetic, predictive notifications based on the cycle
  Future<void> scheduleCycleAlerts(DateTime lastPeriodStart, int cycleLengthDays) async {
    // Clear previously scheduled notifications to avoid duplicates
    await flutterLocalNotificationsPlugin.cancelAll();

    final DateTime nextPeriod = lastPeriodStart.add(Duration(days: cycleLengthDays));
    final DateTime ovulation = lastPeriodStart.add(Duration(days: cycleLengthDays - 14));
    final DateTime lutealStart = ovulation.add(const Duration(days: 2));

    // Ovulation Alert (2 days before)
    _scheduleNotification(
      id: 1,
      scheduledDate: ovulation.subtract(const Duration(days: 2)),
      title: 'Fertile Window Approaching 🌸',
      body: 'Luna notes your ovulation is coming up. You might feel a burst of energy soon!',
    );

    // Luteal Phase "Fun" Alert (Craving Chocolate)
    _scheduleNotification(
      id: 2,
      scheduledDate: lutealStart.add(const Duration(days: 3)),
      title: 'Craving chocolate? 🍫',
      body: 'Your body is working overtime in the luteal phase. Treat yourself, Luna approves!',
    );

    // Next Period Warning (1 day before)
    _scheduleNotification(
      id: 3,
      scheduledDate: nextPeriod.subtract(const Duration(days: 1)),
      title: 'Rest Up 🌙',
      body: 'Your cycle is about to reset. A warm bath and some downtime might be exactly what you need tonight.',
    );
    
    log('Cycle Alerts Scheduled based on last period: $lastPeriodStart');
  }

  Future<void> _scheduleNotification({
    required int id,
    required DateTime scheduledDate,
    required String title,
    required String body,
  }) async {
    if (scheduledDate.isBefore(DateTime.now())) return; // Don't schedule in the past

    final tz.TZDateTime scheduledTZDate = tz.TZDateTime.from(scheduledDate, tz.local);
    
    const AndroidNotificationDetails androidDetails = AndroidNotificationDetails(
      'ovulyn_scheduled_channel',
      'Ovulyn Scheduled Insights',
      importance: Importance.max,
      priority: Priority.high,
      icon: '@mipmap/launcher_icon',
      color: Color(0xFFB084FF),
    );

    await flutterLocalNotificationsPlugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledTZDate,
      notificationDetails: const NotificationDetails(android: androidDetails, iOS: DarwinNotificationDetails()),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
    );
  }
}
