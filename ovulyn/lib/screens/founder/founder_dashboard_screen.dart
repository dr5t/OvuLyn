import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import 'user_gifting_panel.dart';
import 'gift_history_screen.dart';
import 'gift_code_generator_screen.dart';
import 'deployment_rollback_screen.dart';
import 'ceo_metrics_screen.dart';
import 'kill_switches_screen.dart';
import 'approvals_screen.dart';
import '../../core/role_manager.dart';
import '../../core/permissions.dart';

class FounderDashboardScreen extends StatefulWidget {
  const FounderDashboardScreen({super.key});

  @override
  State<FounderDashboardScreen> createState() => _FounderDashboardScreenState();
}

class _FounderDashboardScreenState extends State<FounderDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _searchResults = [];
  bool _isSearching = false;
  bool _isBulkMode = false;

  // Mock Database
  final List<Map<String, String>> _mockUsers = [
    {'id': 'user_1', 'username': 'Sarah_Jane', 'email': 'sarah@example.com', 'phone': '+1234567890'},
    {'id': 'user_2', 'username': 'LunaLove', 'email': 'luna@test.com', 'phone': '+1987654321'},
    {'id': 'user_3', 'username': 'Dr5t_Fan', 'email': 'dr5t@startup.com', 'phone': '+1122334455'},
  ];

  void _performSearch(String query) {
    if (query.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
      _searchResults = _mockUsers.where((user) {
        final q = query.toLowerCase();
        return user['username']!.toLowerCase().contains(q) ||
               user['email']!.toLowerCase().contains(q) ||
               user['phone']!.contains(q);
      }).toList();
    });
  }

  void _openGiftingPanel(Map<String, String>? user) {
    // RBAC Check
    if (!RoleManager().hasPermission(Permissions.grantPremium) && !RoleManager().hasPermission(Permissions.grantBadge)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Permission Denied: You do not have access to manage user gifts.')),
      );
      return;
    }

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => UserGiftingPanel(userData: user),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    final roleManager = RoleManager();
    final String roleDisplay = roleManager.currentUserRole.toString().split('.').last.toUpperCase();

    // Determine available tabs based on role
    final List<Widget> tabs = [];
    final List<Widget> tabViews = [];

    if (roleManager.currentUserRole == AdminRole.superAdmin) {
      tabs.add(const Tab(icon: Icon(Icons.show_chart), text: 'CEO Metrics'));
      tabViews.add(const CeoMetricsScreen());
      
      tabs.add(const Tab(icon: Icon(Icons.verified_user), text: 'Approvals'));
      tabViews.add(const ApprovalsScreen());

      tabs.add(const Tab(icon: Icon(Icons.warning_amber), text: 'Emergency'));
      tabViews.add(const KillSwitchesScreen());
    }

    if (roleManager.hasPermission(Permissions.searchUsers)) {
      tabs.add(const Tab(icon: Icon(Icons.people), text: 'Users'));
      tabViews.add(_buildGiftsAndRewardsTab(theme));
    }

    if (roleManager.hasPermission(Permissions.viewAuditLogs)) {
      tabs.add(const Tab(icon: Icon(Icons.history), text: 'Audit Log'));
      tabViews.add(const GiftHistoryScreen());
    }

    if (roleManager.hasPermission(Permissions.manageFeatureFlags) || roleManager.hasPermission(Permissions.releaseThemes)) {
      tabs.add(const Tab(icon: Icon(Icons.qr_code), text: 'Codes / Config'));
      tabViews.add(const GiftCodeGeneratorScreen());
    }

    if (roleManager.hasPermission(Permissions.deployCode)) {
      tabs.add(const Tab(icon: Icon(Icons.cloud_upload), text: 'Deployments'));
      tabViews.add(const DeploymentRollbackScreen());
    }

    if (tabs.isEmpty) {
      return Scaffold(
        appBar: AppBar(title: const Text('Access Denied')),
        body: const Center(child: Text('You do not have any admin permissions.')),
      );
    }

    return DefaultTabController(
      length: tabs.length,
      child: Scaffold(
        backgroundColor: theme.background,
        appBar: AppBar(
          title: const Text('Staff Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
          elevation: 0,
          foregroundColor: theme.textPrimary,
          bottom: TabBar(
            indicatorColor: theme.primary,
            labelColor: theme.primary,
            unselectedLabelColor: theme.textSecondary,
            isScrollable: tabs.length > 3,
            tabs: tabs,
          ),
          actions: [
            Container(
              margin: const EdgeInsets.only(right: 16, top: 8, bottom: 8),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.amber.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(Icons.admin_panel_settings, color: Colors.amber, size: 16),
                  const SizedBox(width: 6),
                  Text(roleDisplay, style: const TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 10)),
                ],
              ),
            )
          ],
        ),
        body: TabBarView(
          children: tabViews,
        ),
      ),
    );
  }

  Widget _buildGiftsAndRewardsTab(OvulynTheme theme) {
    return Padding(
      padding: const EdgeInsets.all(20.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Gifts & Rewards',
            style: TextStyle(color: theme.primary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2),
          ),
          const SizedBox(height: 8),
          Text(
            'Select whether to gift items to a specific user or distribute them globally to all users.',
            style: TextStyle(color: theme.textSecondary, fontSize: 14, height: 1.4),
          ),
          const SizedBox(height: 24),
          
          // Mode Toggle
          Container(
            decoration: BoxDecoration(
              color: theme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: theme.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isBulkMode = false),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: !_isBulkMode ? theme.primary : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'Specific User',
                        style: TextStyle(
                          color: !_isBulkMode ? Colors.white : theme.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => setState(() => _isBulkMode = true),
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      decoration: BoxDecoration(
                        color: _isBulkMode ? Colors.amber : Colors.transparent,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        'All Users',
                        style: TextStyle(
                          color: _isBulkMode ? Colors.black : theme.textSecondary,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          if (!_isBulkMode) ...[
            TextField(
              controller: _searchController,
              onChanged: _performSearch,
              style: TextStyle(color: theme.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search by name, username, email...',
                hintStyle: TextStyle(color: theme.textSecondary),
                prefixIcon: Icon(Icons.search, color: theme.textSecondary),
                filled: true,
                fillColor: theme.surface,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: theme.border),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: theme.border),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(16),
                  borderSide: BorderSide(color: theme.primary),
                ),
              ),
            ),
            const SizedBox(height: 24),
            Expanded(
              child: _isSearching
                  ? _buildSearchResults(theme)
                  : Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.people_outline, size: 64, color: theme.border),
                          const SizedBox(height: 16),
                          Text('Search for a user to begin.', style: TextStyle(color: theme.textSecondary)),
                        ],
                      ),
                    ),
            ),
          ] else ...[
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.amber.withValues(alpha: 0.1),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.public, size: 64, color: Colors.amber),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      'Global Distribution Mode',
                      style: TextStyle(color: theme.textPrimary, fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Gift items to all users simultaneously.\nThis action is permanent and creates global rewards.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: theme.textSecondary, height: 1.5),
                    ),
                    const SizedBox(height: 32),
                    ElevatedButton.icon(
                      onPressed: () => _openGiftingPanel(null),
                      icon: const Icon(Icons.card_giftcard, color: Colors.black),
                      label: const Text('Configure Global Gift', style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.amber,
                        padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                        elevation: 0,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildSearchResults(OvulynTheme theme) {
    if (_searchResults.isEmpty) {
      return Center(
        child: Text('No users found matching your query.', style: TextStyle(color: theme.textSecondary)),
      );
    }

    return ListView.builder(
      itemCount: _searchResults.length,
      itemBuilder: (context, index) {
        final user = _searchResults[index];
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: theme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: theme.border),
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            leading: CircleAvatar(
              backgroundColor: theme.primary.withValues(alpha: 0.2),
              child: Text(
                user['username']![0].toUpperCase(),
                style: TextStyle(color: theme.primary, fontWeight: FontWeight.bold),
              ),
            ),
            title: Text(user['username']!, style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold)),
            subtitle: Text('${user['email']}\n${user['phone']}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              decoration: BoxDecoration(
                color: theme.primary,
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Text('Gift', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 12)),
            ),
            onTap: () => _openGiftingPanel(user),
          ),
        );
      },
    );
  }
}
