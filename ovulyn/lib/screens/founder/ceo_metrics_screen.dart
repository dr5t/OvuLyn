import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class CeoMetricsScreen extends StatelessWidget {
  const CeoMetricsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Core Business Metrics', style: TextStyle(color: theme.primary, fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Text('The only numbers that matter for V1.', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
              const SizedBox(height: 24),
              
              _buildMetricCard('New Users Today', '142', '+12%', Icons.person_add, Colors.green, theme),
              const SizedBox(height: 16),
              _buildMetricCard('Active Users (WAU)', '4,592', '+5%', Icons.people, Colors.blue, theme),
              const SizedBox(height: 16),
              _buildMetricCard('Retention (D7)', '48%', '-2%', Icons.sync, Colors.orange, theme),
              const SizedBox(height: 16),
              _buildMetricCard('Retention (D30)', '22%', '+1%', Icons.event_available, Colors.deepPurple, theme),
              const SizedBox(height: 16),
              _buildMetricCard('Premium Conversion', '3.4%', '+0.2%', Icons.diamond, Colors.amber, theme),
              const SizedBox(height: 16),
              _buildMetricCard('Avg AI Cost / User', '\$0.14', '-0.02', Icons.memory, Colors.redAccent, theme),
              
              const SizedBox(height: 32),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMetricCard(String title, String value, String trend, IconData icon, Color color, OvulynTheme theme) {
    final isPositive = trend.startsWith('+');
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.1),
            blurRadius: 10,
            spreadRadius: 1,
          )
        ],
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: theme.textSecondary, fontSize: 14, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(value, style: TextStyle(color: theme.textPrimary, fontSize: 24, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            decoration: BoxDecoration(
              color: isPositive ? Colors.green.withOpacity(0.1) : Colors.red.withOpacity(0.1),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              trend,
              style: TextStyle(
                color: isPositive ? Colors.green : Colors.red,
                fontWeight: FontWeight.bold,
                fontSize: 12,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
