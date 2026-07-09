import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class ConsentHistoryScreen extends StatelessWidget {
  const ConsentHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: theme.textPrimary),
        title: Text('Consent History', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Your Data, Your Consent',
            style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'This is an immutable log of the legal and privacy policies you have explicitly agreed to.',
            style: TextStyle(color: theme.textSecondary, fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 32),
          _buildLog(theme, 'Terms & Conditions', 'v1.0', '09 Jul 2026, 14:02 UTC'),
          _buildLog(theme, 'Privacy Policy', 'v1.0', '09 Jul 2026, 14:02 UTC'),
          _buildLog(theme, 'Health Disclaimer', 'v1.0', '09 Jul 2026, 14:02 UTC'),
          _buildLog(theme, 'AI Disclaimer', 'v1.0', '09 Jul 2026, 14:02 UTC'),
        ],
      ),
    );
  }

  Widget _buildLog(OvulynTheme theme, String docName, String version, String date) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.check_circle, color: theme.primary, size: 24),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$docName $version',
                  style: TextStyle(color: theme.textPrimary, fontSize: 16, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'Accepted: $date',
                  style: TextStyle(color: theme.textSecondary, fontSize: 13),
                ),
                const SizedBox(height: 8),
                Text(
                  '192.168.1.1 (iOS 17.4)', // Mock device/IP footprint
                  style: TextStyle(color: theme.textSecondary.withOpacity(0.5), fontSize: 11, fontFamily: 'monospace'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
