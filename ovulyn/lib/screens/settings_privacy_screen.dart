import 'package:flutter/material.dart';
import 'partner_connect_screen.dart';
import 'premium/theme_studio_screen.dart';

class SettingsPrivacyScreen extends StatelessWidget {
  const SettingsPrivacyScreen({super.key});

  void _showDeleteAccountDialog(BuildContext context, ThemeData theme) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
              SizedBox(width: 8),
              Text('Delete Account', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            ],
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'This action is permanent and cannot be undone. It will result in:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _buildDeleteBullet('Deletion of all local health data'),
              _buildDeleteBullet('Deletion of all cloud data backups'),
              _buildDeleteBullet('Disconnecting all partner access'),
              _buildDeleteBullet('Removal of all AI journal entries'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: Colors.grey.shade700, fontWeight: FontWeight.bold)),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Account deletion requested.')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
              child: const Text('Confirm Deletion'),
            ),
          ],
        );
      },
    );
  }

  void _showPolicyDialog(BuildContext context, String title) {
    String content = '';
    if (title == 'Privacy Policy') {
      content = 'Your privacy is paramount. OvuLyn encrypts all cycles data end-to-end.\n\n'
          '1. Data Collection: We collect only cycle dates, symptoms, and optional mood logs to power AI twin forecasts.\n\n'
          '2. Security: We do not sell your personal health information to third-party advertisers. All database connections are protected by strict Row-Level Security (RLS) rules.\n\n'
          '3. Third-party integrations: Razorpay and Supabase handle payments and authentication securely.';
    } else if (title == 'Terms & Conditions') {
      content = 'By using OvuLyn, you agree to these terms:\n\n'
          '1. Subscription: OvuPro+ is billed on a recurring basis. Cancel anytime via settings.\n\n'
          '2. Data Usage: You grant OvuLyn permission to process your logs to calculate ovulation predictions.\n\n'
          '3. Device Access: We use local notifications to send daily cycle updates and tips.';
    } else {
      content = 'Medical Disclaimer:\n\n'
          'OvuLyn is an tracking and cycle prediction tool, NOT a diagnostic medical application.\n\n'
          'Predictions are based on mathematical model averages and do not guarantee pregnancy prevention or guarantee fertility results. Always consult a licensed health coach or doctor for medical advice.';
    }

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        content: SingleChildScrollView(
          child: Text(content, style: const TextStyle(height: 1.4)),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Dismiss'),
          ),
        ],
      ),
    );
  }

  Widget _buildDeleteBullet(String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('• ', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 16)),
          Expanded(child: Text(text, style: const TextStyle(fontSize: 14))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0C0A12) : const Color(0xFFFAFAFC),
      appBar: AppBar(
        title: const Text('Settings & Privacy', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24.0),
        children: [
          const Text('OvuPro+ Settings', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey, letterSpacing: 0.8)),
          const SizedBox(height: 16),
          ListTile(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const ThemeStudioScreen()));
            },
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.amber.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.palette_rounded, color: Colors.amber),
            ),
            title: const Text('Theme Studio', style: TextStyle(fontWeight: FontWeight.bold)),
            subtitle: const Text('15+ Custom aesthetics', style: TextStyle(fontSize: 12, color: Colors.grey)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade100),
            ),
            tileColor: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
          ),
          
          const SizedBox(height: 32),
          const Text('Legal Documents', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey, letterSpacing: 0.8)),
          const SizedBox(height: 16),
          _buildSettingsTile(theme, 'Privacy Policy', Icons.policy_rounded, () => _showPolicyDialog(context, 'Privacy Policy')),
          _buildSettingsTile(theme, 'Terms & Conditions', Icons.description_rounded, () => _showPolicyDialog(context, 'Terms & Conditions')),
          _buildSettingsTile(theme, 'Health Disclaimer', Icons.medical_services_rounded, () => _showPolicyDialog(context, 'Health Disclaimer')),
          
          const SizedBox(height: 32),
          const Text('Data Sharing', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.grey, letterSpacing: 0.8)),
          const SizedBox(height: 16),
          _buildSettingsTile(theme, 'Partner Permissions', Icons.supervisor_account_rounded, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const PartnerConnectScreen()));
          }),
          _buildSettingsTile(theme, 'Data Processing Consent', Icons.data_usage_rounded, () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text('Your cycle data processing consent is active.')),
            );
          }),
          
          const SizedBox(height: 32),
          const Text('Danger Zone', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Colors.redAccent, letterSpacing: 0.8)),
          const SizedBox(height: 16),
          ListTile(
            onTap: () => _showDeleteAccountDialog(context, theme),
            leading: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.delete_forever_rounded, color: Colors.red),
            ),
            title: const Text('Delete Account', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
            subtitle: const Text('Permanently erase all your data', style: TextStyle(fontSize: 12, color: Colors.grey)),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
              side: const BorderSide(color: Colors.redAccent, width: 1.0),
            ),
            tileColor: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
          ),
        ],
      ),
    );
  }
  
  Widget _buildSettingsTile(ThemeData theme, String title, IconData icon, VoidCallback onTap) {
    final isDark = theme.brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: theme.colorScheme.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: theme.colorScheme.primary),
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade100),
        ),
        tileColor: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
      ),
    );
  }
}
