import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import '../../core/feature_flags.dart';

class KillSwitchesScreen extends StatefulWidget {
  const KillSwitchesScreen({super.key});

  @override
  State<KillSwitchesScreen> createState() => _KillSwitchesScreenState();
}

class _KillSwitchesScreenState extends State<KillSwitchesScreen> {
  // Mock state for switches. In reality, this would hit the API/Supabase.
  bool _aiChatEnabled = FeatureFlags.aiChatEnabled;
  bool _communityEnabled = true;
  bool _premiumPurchasesEnabled = true;

  void _toggleSwitch(String feature, bool value) {
    // Show a confirmation dialog because these are destructive actions
    if (value == false) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: const Text('EMERGENCY KILL SWITCH', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
          content: Text(
            'You are about to globally disable:\n\n$feature\n\nThis will instantly affect all active users and should only be used in an emergency (e.g. Legal issues, API outages).',
            style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(ctx),
              child: const Text('CANCEL', style: TextStyle(color: Colors.grey)),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              onPressed: () {
                Navigator.pop(ctx);
                _applyToggle(feature, value);
              },
              child: const Text('DISABLE GLOBALLY', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    } else {
      _applyToggle(feature, value);
    }
  }

  void _applyToggle(String feature, bool value) {
    setState(() {
      if (feature == 'AI Chat') _aiChatEnabled = value;
      if (feature == 'Community Spaces') _communityEnabled = value;
      if (feature == 'Premium Purchases') _premiumPurchasesEnabled = value;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature is now ${value ? 'ONLINE' : 'OFFLINE'}.'),
        backgroundColor: value ? Colors.green : Colors.red,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.redAccent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.redAccent.withOpacity(0.5)),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning, color: Colors.redAccent, size: 28),
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      'WARNING: Toggling these switches will instantly enable or disable core functionality across all live devices globally.',
                      style: TextStyle(color: Colors.redAccent, fontSize: 12, fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            
            _buildKillSwitch(
              'AI Chat',
              'Instantly disables all generative AI capabilities (Cosmic Guide) to prevent API abuse or during OpenAI outages.',
              _aiChatEnabled,
              (v) => _toggleSwitch('AI Chat', v),
              theme,
            ),
            const SizedBox(height: 16),
            _buildKillSwitch(
              'Community Spaces',
              'Locks down all public journals and forums. Use during a spam attack or legal moderation crisis.',
              _communityEnabled,
              (v) => _toggleSwitch('Community Spaces', v),
              theme,
            ),
            const SizedBox(height: 16),
            _buildKillSwitch(
              'Premium Purchases',
              'Disables checkout flows. Use if Stripe/Apple Pay webhooks fail to prevent unfulfilled charges.',
              _premiumPurchasesEnabled,
              (v) => _toggleSwitch('Premium Purchases', v),
              theme,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildKillSwitch(String title, String desc, bool value, ValueChanged<bool> onChanged, OvulynTheme theme) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: value ? theme.border : Colors.redAccent.withOpacity(0.5)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: value ? theme.textPrimary : Colors.redAccent,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  desc,
                  style: TextStyle(color: theme.textSecondary, fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 16),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: Colors.green,
            inactiveThumbColor: Colors.redAccent,
            inactiveTrackColor: Colors.redAccent.withOpacity(0.2),
          ),
        ],
      ),
    );
  }
}
