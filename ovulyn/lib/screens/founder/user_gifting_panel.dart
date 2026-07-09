import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import '../../core/role_manager.dart';
import '../../core/permissions.dart';
import '../../core/approval_service.dart';

class UserGiftingPanel extends StatelessWidget {
  final Map<String, String>? userData;

  const UserGiftingPanel({super.key, this.userData});

  void _handleGiftSelection(BuildContext context, String giftName) {
    final roleManager = RoleManager();
    final roleName = roleManager.currentUserRole.toString().split('.').last;
    final isBulkMode = userData == null;
    final targetUser = isBulkMode ? 'All Users' : userData!['username'];

    // Define sensitive actions that require Two-Person Approval
    final bool isSensitive = giftName.contains('Lifetime') || isBulkMode || giftName.contains('Legendary');

    if (isSensitive && roleManager.currentUserRole != AdminRole.superAdmin) {
      // Trigger Two-Person Approval
      ApprovalService().submitRequest(
        actionName: 'Grant $giftName',
        requestedByRole: roleName,
        target: targetUser!,
      );
      
      Navigator.pop(context); // close bottom sheet
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Action requires Super Admin approval. Request submitted!'),
          backgroundColor: Colors.amber.shade800,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    if (isBulkMode) {
      showDialog(
        context: context,
        builder: (ctx) => AlertDialog(
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          title: const Text('WARNING', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 22)),
          content: Text(
            'You are about to gift:\n\n$giftName\n\nTo: All Users\n\nThis action creates a global reward and cannot be undone.',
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
                Navigator.pop(ctx); // close dialog
                Navigator.pop(context); // close bottom sheet
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text('Globally distributed $giftName to All Users!'),
                    backgroundColor: Colors.amber.shade800,
                    behavior: SnackBarBehavior.floating,
                  ),
                );
              },
              child: const Text('CONFIRM', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
            ),
          ],
        ),
      );
    } else {
      Navigator.pop(context); // close bottom sheet
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Successfully gifted $giftName to ${userData!['username']}!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    final isBulkMode = userData == null;
    final roleManager = RoleManager();

    return Container(
      height: MediaQuery.of(context).size.height * 0.85,
      decoration: BoxDecoration(
        color: theme.background,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        border: Border.all(color: theme.border),
      ),
      child: Column(
        children: [
          // Drag Handle
          Center(
            child: Container(
              margin: const EdgeInsets.only(top: 12, bottom: 24),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: theme.border,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          
          // Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: isBulkMode
                ? Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.amber.withValues(alpha: 0.2),
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.public, color: Colors.amber, size: 32),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Gift To: All Users', style: TextStyle(color: theme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
                            Text('Global Distribution Mode', style: TextStyle(color: Colors.amber, fontSize: 12, fontWeight: FontWeight.bold)),
                          ],
                        ),
                      ),
                    ],
                  )
                : Row(
                    children: [
                      CircleAvatar(
                        radius: 28,
                        backgroundColor: theme.primary.withValues(alpha: 0.2),
                        child: Text(
                          userData!['username']![0].toUpperCase(),
                          style: TextStyle(color: theme.primary, fontWeight: FontWeight.bold, fontSize: 24),
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(userData!['username']!, style: TextStyle(color: theme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
                            Text('${userData!['email']} • ${userData!['phone']}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                          ],
                        ),
                      ),
                    ],
                  ),
          ),
          const SizedBox(height: 24),
          Divider(color: theme.border),
          
          // Gifting Sections
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(24.0),
              children: [
                if (!isBulkMode) ...[
                  _buildSectionHeader('Account Management', Icons.admin_panel_settings, Colors.redAccent, theme),
                  const SizedBox(height: 16),
                  _buildAccountManagement(context, theme),
                  const SizedBox(height: 32),
                ],

                _buildSectionHeader('Gift Premium Status', Icons.diamond, Colors.amber, theme),
                const SizedBox(height: 16),
                _buildPremiumOptions(context, theme),
                
                const SizedBox(height: 32),
                
                _buildSectionHeader('Gift Founder App Icons', Icons.app_shortcut, Colors.purpleAccent, theme),
                const SizedBox(height: 16),
                _buildFounderIconsGrid(context, theme),

                const SizedBox(height: 32),

                _buildSectionHeader('Gift Achievements', Icons.military_tech, Colors.orangeAccent, theme),
                const SizedBox(height: 16),
                _buildAchievementList(context, theme),
                
                const SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, IconData icon, Color iconColor, OvulynTheme theme) {
    return Row(
      children: [
        Icon(icon, color: iconColor, size: 20),
        const SizedBox(width: 8),
        Text(title, style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
      ],
    );
  }

  Widget _buildAccountManagement(BuildContext context, OvulynTheme theme) {
    final roleManager = RoleManager();
    final roleName = roleManager.currentUserRole.toString().split('.').last;

    return Column(
      children: [
        if (roleManager.hasPermission(Permissions.banUser))
          Container(
            margin: const EdgeInsets.only(bottom: 12),
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
            ),
            child: ListTile(
              leading: const Icon(Icons.block, color: Colors.redAccent),
              title: const Text('Ban User', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              subtitle: Text('Instantly revokes access to the app.', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
              trailing: const Icon(Icons.chevron_right, color: Colors.redAccent),
              onTap: () {
                if (roleManager.currentUserRole != AdminRole.superAdmin) {
                  ApprovalService().submitRequest(
                    actionName: 'Ban User',
                    requestedByRole: roleName,
                    target: userData!['username']!,
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Action requires Super Admin approval. Request submitted!'), backgroundColor: Colors.amber));
                } else {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('User banned successfully.', style: TextStyle(color: Colors.white)), backgroundColor: Colors.red));
                }
              },
            ),
          ),
        if (roleManager.hasPermission(Permissions.deleteUser))
          Container(
            decoration: BoxDecoration(
              color: Colors.redAccent.withOpacity(0.1),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.redAccent.withOpacity(0.3)),
            ),
            child: ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.redAccent),
              title: const Text('Process Deletion Request', style: TextStyle(color: Colors.redAccent, fontWeight: FontWeight.bold)),
              subtitle: Text('Complies with DPDP Act data deletion.', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
              trailing: const Icon(Icons.chevron_right, color: Colors.redAccent),
              onTap: () {
                if (roleManager.currentUserRole != AdminRole.superAdmin) {
                  ApprovalService().submitRequest(
                    actionName: 'Delete User',
                    requestedByRole: roleName,
                    target: userData!['username']!,
                  );
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Action requires Super Admin approval. Request submitted!'), backgroundColor: Colors.amber));
                } else {
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Account queued for hard deletion.', style: TextStyle(color: Colors.white)), backgroundColor: Colors.red));
                }
              },
            ),
          ),
      ],
    );
  }

  Widget _buildPremiumOptions(BuildContext context, OvulynTheme theme) {
    final options = [
      {'title': '1 Month', 'color': Colors.blue},
      {'title': '3 Months', 'color': Colors.indigo},
      {'title': '1 Year', 'color': Colors.purple},
      {'title': 'Lifetime', 'color': Colors.amber},
    ];

    return Wrap(
      spacing: 12,
      runSpacing: 12,
      children: options.map((opt) {
        return InkWell(
          onTap: () => _handleGiftSelection(context, '${opt['title']} OvuPro+'),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: (opt['color'] as Color).withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: (opt['color'] as Color).withValues(alpha: 0.3)),
            ),
            child: Text(
              opt['title'] as String,
              style: TextStyle(color: opt['color'] as Color, fontWeight: FontWeight.bold),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildFounderIconsGrid(BuildContext context, OvulynTheme theme) {
    final icons = [
      {'name': 'Black Founder', 'path': 'assets/images/Black-founder.png'},
      {'name': 'Golden Founder', 'path': 'assets/images/golden-founder.png'},
      {'name': 'Platinum Founder', 'path': 'assets/images/Platinum-founder.png'},
      {'name': '1 Year MVP', 'path': 'assets/images/1_year.png'},
      {'name': '2 Years MVP', 'path': 'assets/images/2_years.png'},
      {'name': 'Beta Tester', 'path': 'assets/images/beta_tester.png'},
      {'name': 'First 1000', 'path': 'assets/images/1000_users.png'},
      {'name': 'Launch Week', 'path': 'assets/images/week1.png'},
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.8,
      ),
      itemCount: icons.length,
      itemBuilder: (context, index) {
        final icon = icons[index];
        return InkWell(
          onTap: () => _handleGiftSelection(context, '${icon['name']} App Icon'),
          child: Column(
            children: [
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    image: DecorationImage(
                      image: AssetImage(icon['path']!),
                      fit: BoxFit.cover,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.2),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      )
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                icon['name']!,
                textAlign: TextAlign.center,
                style: TextStyle(color: theme.textSecondary, fontSize: 12, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildAchievementList(BuildContext context, OvulynTheme theme) {
    final badges = [
      {'title': 'Early Adopter', 'desc': 'Joined during the beta phase.', 'icon': Icons.rocket_launch},
      {'title': 'Pioneer', 'desc': 'First 100 users of OvuLyn.', 'icon': Icons.flag},
      {'title': 'Community Guide', 'desc': 'Helped shape the notification AI.', 'icon': Icons.forum},
    ];

    return Column(
      children: badges.map((badge) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.border),
          ),
          child: ListTile(
            leading: Icon(badge['icon'] as IconData, color: Colors.orangeAccent),
            title: Text(badge['title'] as String, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold)),
            subtitle: Text(badge['desc'] as String, style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            trailing: const Icon(Icons.add_circle_outline, color: Colors.green),
            onTap: () => _handleGiftSelection(context, '${badge['title']} Badge'),
          ),
        );
      }).toList(),
    );
  }
}
