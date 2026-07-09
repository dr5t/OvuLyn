import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class TransparencyReportScreen extends StatelessWidget {
  const TransparencyReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: theme.textPrimary),
        title: Text('Transparency Report', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'Q3 2026 Report',
            style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            'We believe in absolute transparency regarding user data, government requests, and moderation actions.',
            style: TextStyle(color: theme.textSecondary, fontSize: 14, height: 1.5),
          ),
          const SizedBox(height: 32),
          _buildStatCard(theme, 'Government Data Requests', '0', 'We have never received a request for user health data from any government entity.'),
          _buildStatCard(theme, 'Content Removals', '12', 'Community posts removed for violating community guidelines (Spam).'),
          _buildStatCard(theme, 'Security Incidents', '0', 'No data breaches or security incidents occurred this quarter.'),
          _buildStatCard(theme, 'Policy Updates', '1', 'Updated Privacy Policy v1.1 to clarify AI data retention.'),
        ],
      ),
    );
  }

  Widget _buildStatCard(OvulynTheme theme, String title, String stat, String description) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(color: theme.textSecondary, fontSize: 14, fontWeight: FontWeight.bold),
                ),
              ),
              Text(
                stat,
                style: TextStyle(color: theme.primary, fontSize: 28, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            description,
            style: TextStyle(color: theme.textPrimary, fontSize: 14, height: 1.4),
          ),
        ],
      ),
    );
  }
}
