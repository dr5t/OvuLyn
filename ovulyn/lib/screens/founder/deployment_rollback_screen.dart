import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class DeploymentRollbackScreen extends StatefulWidget {
  const DeploymentRollbackScreen({super.key});

  @override
  State<DeploymentRollbackScreen> createState() => _DeploymentRollbackScreenState();
}

class _DeploymentRollbackScreenState extends State<DeploymentRollbackScreen> {
  final List<Map<String, dynamic>> _deployments = [
    {
      'version': 'v1.4.2 (Current)',
      'date': 'July 9, 2026 - 14:30',
      'author': 'arya_superadmin',
      'status': 'Active',
      'description': 'Enabled AI v2 and Partner Mode Feature Flags.',
      'isRollbackTarget': false,
    },
    {
      'version': 'v1.4.1',
      'date': 'July 8, 2026 - 09:15',
      'author': 'github_actions',
      'status': 'Stable',
      'description': 'Hotfix for payment processing crash on iOS.',
      'isRollbackTarget': true,
    },
    {
      'version': 'v1.4.0',
      'date': 'July 1, 2026 - 11:00',
      'author': 'arya_superadmin',
      'status': 'Stable',
      'description': 'Major release: Ovulyn Passport and New Empty States.',
      'isRollbackTarget': true,
    },
  ];

  void _triggerRollback(Map<String, dynamic> target) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: Theme.of(context).extension<OvulynTheme>()!.surfaceElevated,
        title: const Text('Confirm Rollback', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
        content: Text(
          'Are you sure you want to rollback the production configuration to ${target['version']}?\n\nThis will instantly revert feature flags and remote configs for all active users.',
          style: TextStyle(color: Theme.of(context).extension<OvulynTheme>()!.textPrimary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent, foregroundColor: Colors.white),
            onPressed: () {
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('✅ Successfully rolled back to ${target['version']}. Restarting config layer...'),
                  backgroundColor: Colors.green,
                ),
              );
              // Here we would call the backend to set the active config version to target ID.
            },
            child: const Text('Initiate Rollback'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: ListView.builder(
        padding: const EdgeInsets.all(24.0),
        itemCount: _deployments.length,
        itemBuilder: (context, index) {
          final deployment = _deployments[index];
          final isCurrent = index == 0;

          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: isCurrent ? theme.primary.withValues(alpha: 0.1) : theme.surfaceElevated,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: isCurrent ? theme.primary : theme.border.withValues(alpha: 0.3),
                width: isCurrent ? 2 : 1,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      deployment['version'],
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                        color: isCurrent ? theme.primary : theme.textPrimary,
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      decoration: BoxDecoration(
                        color: isCurrent ? Colors.green.withValues(alpha: 0.2) : Colors.grey.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        deployment['status'],
                        style: TextStyle(
                          color: isCurrent ? Colors.green : Colors.grey,
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 14, color: theme.textSecondary),
                    const SizedBox(width: 6),
                    Text(deployment['date'], style: TextStyle(color: theme.textSecondary, fontSize: 13)),
                    const SizedBox(width: 16),
                    Icon(Icons.person, size: 14, color: theme.textSecondary),
                    const SizedBox(width: 6),
                    Text(deployment['author'], style: TextStyle(color: theme.textSecondary, fontSize: 13)),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  deployment['description'],
                  style: TextStyle(color: theme.textPrimary, height: 1.4),
                ),
                if (deployment['isRollbackTarget']) ...[
                  const SizedBox(height: 16),
                  const Divider(),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      onPressed: () => _triggerRollback(deployment),
                      icon: const Icon(Icons.settings_backup_restore, color: Colors.redAccent, size: 18),
                      label: const Text('Rollback to this version', style: TextStyle(color: Colors.redAccent)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.redAccent),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
