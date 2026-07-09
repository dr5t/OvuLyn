import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import 'legal_document_screen.dart';
import 'consent_history_screen.dart';
import 'transparency_report_screen.dart';

class TrustCenterScreen extends StatelessWidget {
  const TrustCenterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: theme.textPrimary),
        title: Text('Trust & Legal', style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _buildSectionHeader(theme, 'Transparency & Logs'),
          _buildMenuTile(context, theme, 'Consent History', Icons.history_edu, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const ConsentHistoryScreen()));
          }),
          _buildMenuTile(context, theme, 'Transparency Report', Icons.bar_chart, () {
            Navigator.push(context, MaterialPageRoute(builder: (_) => const TransparencyReportScreen()));
          }),
          _buildMenuTile(context, theme, 'Security & Privacy Center', Icons.shield_outlined, () {
            _openDoc(context, 'Security & Privacy Center', '1.0', '10 Jul 2026', 'Data Encryption...\nBackup Policy...\nAccount Security...');
          }),
          const SizedBox(height: 24),
          _buildSectionHeader(theme, 'Policies & Disclaimers'),
          _buildMenuTile(context, theme, 'Terms & Conditions', Icons.description_outlined, () {
            _openDoc(context, 'Terms & Conditions', '1.0', '10 Jul 2026', '1. Acceptance of Terms\n2. Eligibility\n3. Account Registration...');
          }),
          _buildMenuTile(context, theme, 'Privacy Policy', Icons.privacy_tip_outlined, () {
            _openDoc(context, 'Privacy Policy', '1.0', '10 Jul 2026', '1. Information We Collect\n2. Health Data We Collect...');
          }),
          _buildMenuTile(context, theme, 'Health Disclaimer', Icons.health_and_safety_outlined, () {
            _openDoc(context, 'Health Disclaimer', '1.0', '10 Jul 2026', 'Ovulyn is not a medical device.\nOvulyn does not provide medical advice, diagnosis, or treatment...');
          }),
          _buildMenuTile(context, theme, 'AI Disclaimer', Icons.smart_toy_outlined, () {
            _openDoc(context, 'AI Disclaimer', '1.0', '10 Jul 2026', 'AI responses may be inaccurate, incomplete, or outdated...');
          }),
          _buildMenuTile(context, theme, 'Data Deletion Policy', Icons.delete_outline, () {
            _openDoc(context, 'Data Deletion Policy', '1.0', '10 Jul 2026', 'Accounts remain recoverable for 30 days after deletion request...');
          }),
          _buildMenuTile(context, theme, 'Refund Policy', Icons.receipt_long_outlined, () {
            _openDoc(context, 'Refund Policy', '1.0', '10 Jul 2026', 'Subscription Refunds...\nGoogle Play Refunds...');
          }),
          _buildMenuTile(context, theme, 'Community Guidelines', Icons.people_outline, () {
            _openDoc(context, 'Community Guidelines', '1.0', '10 Jul 2026', 'Respectful Behavior...\nSpam...\nHarassment...');
          }),
          _buildMenuTile(context, theme, 'Partner Sharing Policy', Icons.handshake_outlined, () {
            _openDoc(context, 'Partner Sharing Policy', '1.0', '10 Jul 2026', 'Users control what data partners can access...');
          }),
          _buildMenuTile(context, theme, 'Cookie Policy (Web)', Icons.cookie_outlined, () {
            _openDoc(context, 'Cookie Policy', '1.0', '10 Jul 2026', 'Essential Cookies...\nAnalytics Cookies...');
          }),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(OvulynTheme theme, String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 8, bottom: 8, top: 8),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: theme.textSecondary,
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
        ),
      ),
    );
  }

  Widget _buildMenuTile(BuildContext context, OvulynTheme theme, String title, IconData icon, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.border.withOpacity(0.5)),
      ),
      child: ListTile(
        leading: Icon(icon, color: theme.primary),
        title: Text(title, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.w500)),
        trailing: Icon(Icons.chevron_right, color: theme.textSecondary, size: 20),
        onTap: onTap,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  void _openDoc(BuildContext context, String title, String version, String date, String content) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => LegalDocumentScreen(
      title: title,
      version: version,
      lastUpdated: date,
      content: content,
    )));
  }
}
