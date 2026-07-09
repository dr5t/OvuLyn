import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_provider.dart';
import '../../theme/app_theme.dart';
import 'theme_preview_screen.dart';
import 'premium_upsell_screen.dart';

class ThemeStudioScreen extends StatelessWidget {
  const ThemeStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Appearance', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Theme Mode
            Text('Theme Mode', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Column(
                children: [
                  _buildThemeModeRadio(context, 'System', ThemeMode.system, Icons.brightness_auto),
                  const Divider(height: 1),
                  _buildThemeModeRadio(context, 'Light', ThemeMode.light, Icons.light_mode),
                  const Divider(height: 1),
                  _buildThemeModeRadio(context, 'Dark', ThemeMode.dark, Icons.dark_mode),
                  const Divider(height: 1),
                  _buildThemeModeRadio(context, 'Midnight (AMOLED)', ThemeMode.dark, Icons.nightlight_round, isMidnight: true),
                ],
              ),
            ),
            
            const SizedBox(height: 48),
            
            // Premium Header
            Row(
              children: [
                const Icon(Icons.workspace_premium, color: Colors.amber),
                const SizedBox(width: 8),
                Text('Premium Theme Studio 🔒', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold, color: Colors.amber.shade700)),
              ],
            ),
            const SizedBox(height: 8),
            Text('Exclusive to OvuPro+ members.', style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 24),
            
            // Dynamic Premium Themes (Mood, Season, Cycle+)
            Text('Dynamic Sync', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            _buildSyncOption(context, 'Cycle Sync+', 'Advanced phase themes (Gradients & Sparkles)', Icons.all_inclusive, Colors.purple),
            const SizedBox(height: 12),
            _buildSyncOption(context, 'Mood Sync', 'Changes based on daily mood logs', Icons.mood, Colors.pink),
            const SizedBox(height: 12),
            _buildSyncOption(context, 'Season Sync', 'Changes automatically every season', Icons.cloud, Colors.blue),
            const SizedBox(height: 12),
            _buildSyncOption(context, 'Time Sync', 'Changes throughout the day (Morning, Night, Midnight)', Icons.access_time_filled, Colors.indigo),
            
            const SizedBox(height: 32),
            
            _buildCollectionSection(context, '🌸 Flower Collection', [
              _ThemeOption('Sakura Bloom', PremiumTheme.sakuraBloom),
              _ThemeOption('Lavender Dreams', PremiumTheme.lavenderDreams),
              _ThemeOption('Rose Garden', PremiumTheme.roseGarden),
              _ThemeOption('Sunflower Glow', PremiumTheme.sunflowerGlow),
            ]),
            
            _buildCollectionSection(context, '🌦️ Season Collection', [
              _ThemeOption('Spring Blossom', PremiumTheme.springBlossom),
              _ThemeOption('Summer Breeze', PremiumTheme.summerBreeze),
              _ThemeOption('Autumn Leaves', PremiumTheme.autumnLeaves),
              _ThemeOption('Winter Frost', PremiumTheme.winterFrost),
            ]),
            
            _buildCollectionSection(context, '🌈 Gradient Collection', [
              _ThemeOption('Neon Aurora', PremiumTheme.neonAurora),
              _ThemeOption('Cosmic Galaxy', PremiumTheme.cosmicGalaxy),
              _ThemeOption('Sunset Horizon', PremiumTheme.sunsetHorizon),
              _ThemeOption('Ocean Mist', PremiumTheme.oceanMist),
            ]),
            
            _buildCollectionSection(context, '🧠 Mood Collection', [
              _ThemeOption('Happy', PremiumTheme.happy),
              _ThemeOption('Calm', PremiumTheme.calm),
              _ThemeOption('Romantic', PremiumTheme.romantic),
              _ThemeOption('Focus', PremiumTheme.focus),
            ]),
            
            const SizedBox(height: 16),
            
            // App Icons Section
            Text('App Icons', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SizedBox(
              height: 100,
              child: ListView(
                scrollDirection: Axis.horizontal,
                children: [
                  _buildImageAppIconPreview(context, 'Classic', 'assets/images/ovulyn.png', true),
                  _buildImageAppIconPreview(context, 'Sakura', 'assets/images/blossom-logo.png', false),
                  _buildImageAppIconPreview(context, 'Lavender', 'assets/images/ovulyn-lavender.png', false),
                  _buildImageAppIconPreview(context, 'Galaxy', 'assets/images/galaxy.png', false),
                  _buildImageAppIconPreview(context, 'Frost', 'assets/images/winter-frost.png', false),
                  _buildImageAppIconPreview(context, 'Aurora', 'assets/images/midnight-aurora.png', false),
                  _buildImageAppIconPreview(context, 'Rose', 'assets/images/rose-garden.png', false),
                  _buildImageAppIconPreview(context, 'Sun', 'assets/images/sun.png', false),
                ],
              ),
            ),
            
            const SizedBox(height: 48),
            
            // Upgrade CTA
            ElevatedButton(
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumUpsellScreen()));
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.amber.shade700,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                elevation: 4,
              ),
              child: const Text('Upgrade to OvuPro+', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            ),
            
            const SizedBox(height: 32),
          ],
        ),
      ),
    );
  }
  
  Widget _buildThemeModeRadio(BuildContext context, String title, ThemeMode mode, IconData icon, {bool isMidnight = false}) {
    final theme = Theme.of(context);
    // Simple mock logic for Theme Mode selection visually
    final bool isSelected = title == 'System'; // Stubbing to system for now
    
    return ListTile(
      leading: Icon(icon, color: isSelected ? theme.colorScheme.primary : Colors.grey),
      title: Text(title, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal)),
      trailing: isSelected 
          ? Icon(Icons.check_circle, color: theme.colorScheme.primary) 
          : const Icon(Icons.circle_outlined, color: Colors.grey),
      onTap: () {
        // Mock state change
      },
    );
  }
  
  Widget _buildSyncOption(BuildContext context, String title, String subtitle, IconData icon, Color color) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 4),
                Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600)),
              ],
            ),
          ),
          Switch(
            value: false,
            onChanged: (val) {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumUpsellScreen()));
            },
            activeColor: theme.colorScheme.primary,
          ),
        ],
      ),
    );
  }

  Widget _buildCollectionSection(BuildContext context, String title, List<_ThemeOption> options) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        const SizedBox(height: 16),
        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 4,
            childAspectRatio: 0.65,
            crossAxisSpacing: 12,
            mainAxisSpacing: 16,
          ),
          itemCount: options.length,
          itemBuilder: (context, index) {
            final option = options[index];
            final isActive = themeProvider.themeMode == AppThemeMode.custom && themeProvider.activePremiumTheme == option.theme;
            
            // Get colors to render the preview dot
            final previewThemeData = AppTheme.getTheme(
              phase: CyclePhase.follicular, 
              mode: AppThemeMode.custom, 
              premiumTheme: option.theme, 
              brightness: Theme.of(context).brightness
            );

            return GestureDetector(
              onTap: () {
                // Open Live Preview
                Navigator.push(
                  context,
                  PageRouteBuilder(
                    pageBuilder: (context, animation, secondaryAnimation) => ThemePreviewScreen(
                      collectionName: title,
                      themeName: option.name,
                      premiumTheme: option.theme,
                    ),
                    transitionsBuilder: (context, animation, secondaryAnimation, child) {
                      return FadeTransition(opacity: animation, child: child);
                    },
                    transitionDuration: const Duration(milliseconds: 300),
                  ),
                );
              },
              child: Column(
                children: [
                  Container(
                    width: 56,
                    height: 56,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(
                        colors: [previewThemeData.colorScheme.primary, previewThemeData.colorScheme.secondary],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      border: Border.all(
                        color: isActive ? previewThemeData.colorScheme.primary : Colors.transparent,
                        width: 3,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: previewThemeData.colorScheme.primary.withOpacity(0.3),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        )
                      ]
                    ),
                    child: isActive ? const Icon(Icons.check, color: Colors.white) : null,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    option.name, 
                    style: TextStyle(
                      fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                      fontSize: 11,
                    ),
                    textAlign: TextAlign.center,
                    maxLines: 2,
                  ),
                ],
              ),
            );
          },
        ),
        const SizedBox(height: 32),
      ],
    );
  }
  
  Widget _buildAppIconPreview(BuildContext context, String name, Color color, IconData icon, bool isSelected) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumUpsellScreen()));
      },
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(16),
                border: isSelected ? Border.all(color: theme.colorScheme.primary, width: 3) : null,
                boxShadow: [
                  BoxShadow(color: color.withOpacity(0.3), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 32),
            ),
            const SizedBox(height: 8),
            Text(name, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildImageAppIconPreview(BuildContext context, String name, String imagePath, bool isSelected) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {
        // Here we would use a dynamic icon plugin (like flutter_dynamic_icon) to apply the icon at OS level.
        Navigator.push(context, MaterialPageRoute(builder: (_) => const PremiumUpsellScreen()));
      },
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        child: Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                border: isSelected ? Border.all(color: theme.colorScheme.primary, width: 3) : Border.all(color: Colors.transparent, width: 3),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.1), blurRadius: 8, offset: const Offset(0, 4)),
                ],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(13), // slightly smaller than 16 to fit inside border
                child: Image.asset(imagePath, fit: BoxFit.cover),
              ),
            ),
            const SizedBox(height: 8),
            Text(name, style: TextStyle(fontWeight: isSelected ? FontWeight.bold : FontWeight.normal, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}

class _ThemeOption {
  final String name;
  final PremiumTheme theme;
  _ThemeOption(this.name, this.theme);
}
