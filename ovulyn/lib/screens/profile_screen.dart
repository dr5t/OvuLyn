import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _nameController = TextEditingController(text: 'Sarah Jenkins');
  final _emailController = TextEditingController(text: 'sarah.j@ovulyn.com');
  int _age = 25;
  int _cycleLength = 28;
  bool _isEditing = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0C0A12) : const Color(0xFFFAFAFC),
      appBar: AppBar(
        title: const Text('My Profile', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(_isEditing ? Icons.save_rounded : Icons.edit_rounded, color: theme.colorScheme.primary),
            onPressed: () {
              setState(() {
                if (_isEditing) {
                  // Save changes logic
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Profile updated successfully!')),
                  );
                }
                _isEditing = !_isEditing;
              });
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Avatar and Sub Info
            Center(
              child: Stack(
                alignment: Alignment.bottomRight,
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2), width: 3),
                      image: const DecorationImage(
                        image: AssetImage('assets/images/ovulyn.png'),
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                  if (_isEditing)
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.camera_alt_rounded, size: 16, color: Colors.white),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Text(
                _nameController.text,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1D1A24)),
              ),
            ),
            const SizedBox(height: 4),
            Center(
              child: Text(
                _emailController.text,
                style: TextStyle(fontSize: 13, color: isDark ? Colors.white38 : Colors.grey.shade500),
              ),
            ),
            
            const SizedBox(height: 32),

            // Subscription Management card
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: themeProvider.isPro 
                    ? (isDark ? Colors.amber.shade900.withOpacity(0.15) : const Color(0xFFFFFBEB))
                    : (isDark ? Colors.white.withOpacity(0.04) : Colors.white),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: themeProvider.isPro ? Colors.amber.shade600.withOpacity(0.3) : (isDark ? Colors.white10 : Colors.grey.shade200),
                  width: 1.5,
                ),
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: themeProvider.isPro ? Colors.amber.withOpacity(0.1) : Colors.grey.withOpacity(0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      themeProvider.isPro ? Icons.stars_rounded : Icons.star_border_rounded,
                      color: themeProvider.isPro ? Colors.amber.shade700 : Colors.grey,
                      size: 24,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          themeProvider.isPro ? 'OvuPro+ Member' : 'OvuLyn Free Tier',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16,
                            color: themeProvider.isPro ? Colors.amber.shade700 : (isDark ? Colors.white : const Color(0xFF1D1A24)),
                          ),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          themeProvider.isPro ? 'All premium tools unlocked' : 'Upgrade to unlock AI twin & themes',
                          style: TextStyle(
                            fontSize: 12,
                            color: isDark ? Colors.white54 : Colors.grey.shade600,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Switch(
                    value: themeProvider.isPro,
                    activeColor: Colors.amber.shade700,
                    inactiveThumbColor: Colors.grey,
                    onChanged: (val) {
                      if (val) {
                        themeProvider.upgradeToPro();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Pro Tier unlocked (Dummy Payment Bypass)')),
                        );
                      } else {
                        themeProvider.downgradeToFree();
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Reverted to Free Tier')),
                        );
                      }
                    },
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Account details section
            Text('Account Information', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: isDark ? Colors.white70 : Colors.grey.shade700)),
            const SizedBox(height: 12),
            
            _buildProfileField('Full Name', _nameController, _isEditing, isDark),
            const SizedBox(height: 12),
            _buildProfileField('Email Address', _emailController, _isEditing, isDark),
            const SizedBox(height: 12),

            // Age & Cycle info edit tiles
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
              ),
              child: Column(
                children: [
                  ListTile(
                    title: const Text('Age', style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: _isEditing
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () => setState(() { if (_age > 10) _age--; }),
                              ),
                              Text('$_age', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => setState(() { _age++; }),
                              ),
                            ],
                          )
                        : Text('$_age Years', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    title: const Text('Cycle Length', style: TextStyle(fontWeight: FontWeight.bold)),
                    trailing: _isEditing
                        ? Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove_circle_outline),
                                onPressed: () => setState(() { if (_cycleLength > 15) _cycleLength--; }),
                              ),
                              Text('$_cycleLength', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                              IconButton(
                                icon: const Icon(Icons.add_circle_outline),
                                onPressed: () => setState(() { _cycleLength++; }),
                              ),
                            ],
                          )
                        : Text('$_cycleLength Days', style: const TextStyle(fontSize: 16, color: Colors.grey)),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, TextEditingController controller, bool enabled, bool isDark) {
    return TextField(
      controller: controller,
      enabled: enabled,
      style: const TextStyle(fontWeight: FontWeight.bold),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.grey),
        filled: true,
        fillColor: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white10 : Colors.grey.shade200),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: isDark ? Colors.white24 : Colors.grey.shade300),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide(color: Theme.of(context).colorScheme.primary),
        ),
      ),
    );
  }
}
