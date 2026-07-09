import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';

class UserGiftingPanel extends StatelessWidget {
  final Map<String, String> userData;

  const UserGiftingPanel({super.key, required this.userData});

  void _showSuccessDialog(BuildContext context, String giftName) {
    Navigator.pop(context); // close bottom sheet
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Successfully gifted $giftName to ${userData['username']}!'),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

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
          
          // User Header
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: theme.primary.withValues(alpha: 0.2),
                  child: Text(
                    userData['username']![0].toUpperCase(),
                    style: TextStyle(color: theme.primary, fontWeight: FontWeight.bold, fontSize: 24),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(userData['username']!, style: TextStyle(color: theme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold)),
                      Text('${userData['email']} • ${userData['phone']}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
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
          onTap: () => _showSuccessDialog(context, '${opt['title']} OvuPro+'),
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
          onTap: () => _showSuccessDialog(context, '${icon['name']} App Icon'),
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
            onTap: () => _showSuccessDialog(context, '${badge['title']} Badge'),
          ),
        );
      }).toList(),
    );
  }
}
