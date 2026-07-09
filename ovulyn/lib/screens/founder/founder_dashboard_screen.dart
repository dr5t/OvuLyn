import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import 'user_gifting_panel.dart';

class FounderDashboardScreen extends StatefulWidget {
  const FounderDashboardScreen({super.key});

  @override
  State<FounderDashboardScreen> createState() => _FounderDashboardScreenState();
}

class _FounderDashboardScreenState extends State<FounderDashboardScreen> {
  final TextEditingController _searchController = TextEditingController();
  List<Map<String, String>> _searchResults = [];
  bool _isSearching = false;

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

  void _openGiftingPanel(Map<String, String> user) {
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

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        title: const Text('Founder Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: theme.textPrimary,
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: Colors.amber.withValues(alpha: 0.2),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Row(
              children: [
                Icon(Icons.admin_panel_settings, color: Colors.amber, size: 16),
                SizedBox(width: 6),
                Text('ADMIN', style: TextStyle(color: Colors.amber, fontWeight: FontWeight.bold, fontSize: 12)),
              ],
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'User Management',
              style: TextStyle(color: theme.primary, fontSize: 14, fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 8),
            Text(
              'Search by username, email, or phone to gift Premium, Custom Icons, or Achievements.',
              style: TextStyle(color: theme.textSecondary, fontSize: 14, height: 1.4),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _searchController,
              onChanged: _performSearch,
              style: TextStyle(color: theme.textPrimary),
              decoration: InputDecoration(
                hintText: 'Search user...',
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
          ],
        ),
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
