import 'package:flutter/material.dart';
import 'pregnancy_dashboard_screen.dart';
import 'achievements_screen.dart';
import 'ai_cycle_replay_screen.dart';
import 'couple_mode_dashboard_screen.dart';
import 'widget_preview_screen.dart';
import 'package:live_activities/live_activities.dart';
import 'settings/notification_settings_screen.dart';
import 'settings/redeem_code_screen.dart';
import 'profile/passport_screen.dart';
import '../core/notification_engine.dart';
import 'founder/founder_dashboard_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _liveActivitiesPlugin = LiveActivities();
  bool _isPregnancyModeEnabled = false;
  bool _notificationsEnabled = true;

  Future<void> _startLiveActivity() async {
    try {
      await _liveActivitiesPlugin.init(appGroupId: 'group.com.example.ovulyn');
      await _liveActivitiesPlugin.createActivity(
        {'eventName': 'Medication Reminder', 'status': 'Take your prenatal vitamins', 'emoji': '💊'},
      );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Live Activity Started! Check Dynamic Island.')),
        );
      }
    } catch (e) {
      debugPrint('Error starting live activity: $e');
    }
  }

  void _togglePregnancyMode(bool value) {
    setState(() {
      _isPregnancyModeEnabled = value;
    });

    if (value) {
      // In a real app, you'd save this state and update the main navigation
      // For now, we'll just push the screen to demonstrate
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const PregnancyDashboardScreen()),
      ).then((_) {
        // Un-toggle when returning if they didn't permanently save it
        setState(() {
          _isPregnancyModeEnabled = false;
        });
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          // App Modes Section
          Text('App Modes', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
          const SizedBox(height: 16),
          SwitchListTile(
            title: const Text('Pregnancy Mode', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Track baby size, due date, and pregnancy symptoms.'),
            secondary: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: theme.colorScheme.secondary.withOpacity(0.2), shape: BoxShape.circle),
              child: Icon(Icons.child_care, color: theme.colorScheme.secondary),
            ),
            value: _isPregnancyModeEnabled,
            activeColor: theme.colorScheme.secondary,
            onChanged: _togglePregnancyMode,
          ),
          
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),
          
          // Notifications Section
          Text('Notifications', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
          const SizedBox(height: 16),
          ListTile(
            title: const Text('Notification Center', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Customize your notification personality & types.'),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: theme.colorScheme.primary.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: Icon(Icons.notifications_active, color: theme.colorScheme.primary),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const NotificationSettingsScreen()),
              );
            },
          ),
          ListTile(
            title: const Text('Test Zomato Notification', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('Simulate a personalized AI push notification in 5 seconds.'),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(color: Colors.deepPurpleAccent.withValues(alpha: 0.2), shape: BoxShape.circle),
              child: const Icon(Icons.send_to_mobile, color: Colors.deepPurpleAccent),
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () async {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Notification scheduled in 5 seconds. Background the app!')),
              );
              Future.delayed(const Duration(seconds: 5), () {
                NotificationEngine().sendZomatoStyleNotification(
                  title: 'Daily Insight 🌸',
                  body: 'Your uterus just sent a calendar invite 📅. Period arrives tomorrow.',
                );
              });
            },
          ),
          
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 32),
          
          // Account Section
          Text('Account', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)),
          const SizedBox(height: 16),
          ListTile(
            leading: const Icon(Icons.stars, color: Colors.amber),
            title: const Text('OvuLyn Passport', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const PassportScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.redeem, color: Colors.green),
            title: const Text('Redeem Gift Code', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const RedeemCodeScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.widgets, color: Colors.blueAccent),
            title: const Text('Widget Gallery', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const WidgetPreviewScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite, color: Colors.pinkAccent),
            title: const Text('Couple Mode (TTC)', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const CoupleModeDashboardScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.notification_important, color: Colors.orangeAccent),
            title: const Text('Test Live Activity (Dynamic Island)', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              _startLiveActivity();
            },
          ),
          ListTile(
            leading: const Icon(Icons.auto_awesome, color: Colors.purpleAccent),
            title: const Text('Preview AI Cycle Replay', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AiCycleReplayScreen(month: 'OCTOBER')),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.emoji_events, color: Colors.orange),
            title: const Text('Achievements & Streaks', style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AchievementsScreen()),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile Details'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Log Out', style: TextStyle(color: Colors.red)),
            onTap: () {
              // Sign out logic
            },
          ),
          const SizedBox(height: 32),
          const Divider(),
          const SizedBox(height: 16),
          
          // Founder Admin Area
          Container(
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.amber.withValues(alpha: 0.3)),
            ),
            child: ListTile(
              leading: const Icon(Icons.admin_panel_settings, color: Colors.amber),
              title: const Text('Founder Admin Panel', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.amber)),
              subtitle: const Text('Manage users and distribute gifts.', style: TextStyle(color: Colors.amber, fontSize: 12)),
              trailing: const Icon(Icons.chevron_right, color: Colors.amber),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const FounderDashboardScreen()),
                );
              },
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}
