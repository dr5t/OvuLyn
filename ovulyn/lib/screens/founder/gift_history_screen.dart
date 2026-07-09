import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class GiftHistoryScreen extends StatefulWidget {
  const GiftHistoryScreen({super.key});

  @override
  State<GiftHistoryScreen> createState() => _GiftHistoryScreenState();
}

class _GiftHistoryScreenState extends State<GiftHistoryScreen> {
  // Mock Database for Gifts
  final List<Map<String, dynamic>> _mockHistory = [
    {
      'id': 'reward_1',
      'reward': 'Black Diamond Icon',
      'recipient': 'Arya Tiwari',
      'date': '15 Jul 2026',
      'is_permanent': false,
      'is_revoked': false,
    },
    {
      'id': 'reward_2',
      'reward': 'Day One Badge',
      'recipient': 'Sarah_Jane',
      'date': '12 Jul 2026',
      'is_permanent': true, // Cannot be revoked
      'is_revoked': false,
    },
    {
      'id': 'reward_3',
      'reward': '1 Year OvuPro+',
      'recipient': 'LunaLove',
      'date': '10 Jul 2026',
      'is_permanent': false,
      'is_revoked': true,
      'revoke_reason': 'Granted By Mistake'
    },
    {
      'id': 'reward_4',
      'reward': 'Anniversary Theme (Global)',
      'recipient': 'All Users',
      'date': '01 Jul 2026',
      'is_permanent': false,
      'is_revoked': false,
    },
  ];

  void _showRevokeDialog(Map<String, dynamic> reward) {
    String selectedReason = 'Granted By Mistake';
    String confirmationText = '';
    
    final isGlobal = reward['recipient'] == 'All Users';

    showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              backgroundColor: Theme.of(context).scaffoldBackgroundColor,
              title: const Text('REVOKE REWARD', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)),
              content: SingleChildScrollView(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('You are about to revoke:', style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)),
                    const SizedBox(height: 8),
                    Text(
                      '${reward['reward']} from ${reward['recipient']}',
                      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 16),
                    if (isGlobal)
                      Container(
                        padding: const EdgeInsets.all(12),
                        color: Colors.red.withValues(alpha: 0.1),
                        child: const Text(
                          'WARNING: This is a global reward. Revoking it will remove it from ALL users.',
                          style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 12),
                        ),
                      ),
                    const SizedBox(height: 16),
                    Text('Reason for Revocation:', style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color)),
                    const SizedBox(height: 8),
                    DropdownButtonFormField<String>(
                      value: selectedReason,
                      dropdownColor: Theme.of(context).scaffoldBackgroundColor,
                      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                      items: const [
                        DropdownMenuItem(value: 'Granted By Mistake', child: Text('Granted By Mistake')),
                        DropdownMenuItem(value: 'Duplicate Reward', child: Text('Duplicate Reward')),
                        DropdownMenuItem(value: 'Testing Reward', child: Text('Testing Reward')),
                        DropdownMenuItem(value: 'Fraud Prevention', child: Text('Fraud Prevention')),
                        DropdownMenuItem(value: 'Security Issue', child: Text('Security Issue')),
                        DropdownMenuItem(value: 'Policy Violation', child: Text('Policy Violation')),
                        DropdownMenuItem(value: 'Feature Discontinued', child: Text('Feature Discontinued')),
                        DropdownMenuItem(value: 'Other', child: Text('Other')),
                      ],
                      onChanged: (val) {
                        setState(() {
                          selectedReason = val!;
                        });
                      },
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Type REVOKE to confirm:',
                      style: TextStyle(color: Theme.of(context).textTheme.bodyMedium?.color, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      onChanged: (val) {
                        setState(() {
                          confirmationText = val;
                        });
                      },
                      style: TextStyle(color: Theme.of(context).textTheme.bodyLarge?.color),
                      decoration: const InputDecoration(
                        border: OutlineInputBorder(),
                        hintText: 'REVOKE',
                      ),
                    ),
                  ],
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('CANCEL', style: TextStyle(color: Colors.grey)),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
                  onPressed: confirmationText == 'REVOKE'
                      ? () {
                          // Simulate backend revocation
                          this.setState(() {
                            reward['is_revoked'] = true;
                            reward['revoke_reason'] = selectedReason;
                          });
                          Navigator.pop(ctx);
                          ScaffoldMessenger.of(this.context).showSnackBar(
                            const SnackBar(
                              content: Text('Reward successfully revoked.'),
                              backgroundColor: Colors.redAccent,
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        }
                      : null, // Disabled if they haven't typed REVOKE
                  child: const Text('CONFIRM REVOKE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return ListView.builder(
      padding: const EdgeInsets.all(20),
      itemCount: _mockHistory.length,
      itemBuilder: (context, index) {
        final item = _mockHistory[index];
        final isRevoked = item['is_revoked'];
        final isPermanent = item['is_permanent'];

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isRevoked ? Colors.red.withValues(alpha: 0.3) : theme.border),
          ),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Text(
                        item['reward'],
                        style: TextStyle(
                          color: isRevoked ? theme.textSecondary : theme.textPrimary,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          decoration: isRevoked ? TextDecoration.lineThrough : null,
                        ),
                      ),
                    ),
                    if (isRevoked)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.red.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('REVOKED', style: TextStyle(color: Colors.red, fontSize: 10, fontWeight: FontWeight.bold)),
                      )
                    else if (isPermanent)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(color: Colors.green.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(8)),
                        child: const Text('PERMANENT', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                      ),
                  ],
                ),
                const SizedBox(height: 8),
                Text('Recipient: ${item['recipient']}', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
                Text('Granted: ${item['date']}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                if (isRevoked) ...[
                  const SizedBox(height: 4),
                  Text('Reason: ${item['revoke_reason']}', style: TextStyle(color: Colors.redAccent, fontSize: 12, fontStyle: FontStyle.italic)),
                ],
                if (!isRevoked && !isPermanent) ...[
                  const SizedBox(height: 16),
                  Align(
                    alignment: Alignment.centerRight,
                    child: OutlinedButton.icon(
                      icon: const Icon(Icons.remove_circle_outline, size: 16, color: Colors.red),
                      label: const Text('Revoke Gift', style: TextStyle(color: Colors.red)),
                      style: OutlinedButton.styleFrom(
                        side: const BorderSide(color: Colors.red),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () => _showRevokeDialog(item),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}
