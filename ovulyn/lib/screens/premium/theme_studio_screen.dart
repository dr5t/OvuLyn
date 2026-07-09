import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_provider.dart';
import '../../theme/app_theme.dart';
import 'theme_preview_screen.dart';

class ThemeStudioScreen extends StatelessWidget {
  const ThemeStudioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('OvuPro+ Theme Studio', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Standard Adaptive Theme Option
            _buildAdaptiveOption(context, themeProvider),
            const SizedBox(height: 32),
            
            // Premium Header
            Row(
              children: [
                const Icon(Icons.workspace_premium, color: Colors.amber),
                const SizedBox(width: 8),
                Text('Premium Collections', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              ],
            ),
            const SizedBox(height: 24),
            
            _buildCollectionSection(context, '🌸 Flower Collection', [
              _ThemeOption('Lavender Dreams', PremiumTheme.lavenderDreams),
              _ThemeOption('Sakura Bloom', PremiumTheme.sakuraBloom),
              _ThemeOption('Rose Garden', PremiumTheme.roseGarden),
              _ThemeOption('Sunflower Glow', PremiumTheme.sunflowerGlow),
              _ThemeOption('Lotus Serenity', PremiumTheme.lotusSerenity),
            ]),
            
            _buildCollectionSection(context, '🌦️ Seasons Collection', [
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
              _ThemeOption('Midnight Aurora', PremiumTheme.midnightAurora),
            ]),
            
            _buildCollectionSection(context, '🧠 Mood Collection', [
              _ThemeOption('Calm', PremiumTheme.calm),
              _ThemeOption('Happy', PremiumTheme.happy),
              _ThemeOption('Romantic', PremiumTheme.romantic),
              _ThemeOption('Focus', PremiumTheme.focus),
              _ThemeOption('Relax', PremiumTheme.relax),
            ]),
          ],
        ),
      ),
    );
  }

  Widget _buildAdaptiveOption(BuildContext context, ThemeProvider provider) {
    final theme = Theme.of(context);
    final isActive = provider.themeMode == AppThemeMode.adaptive;
    
    return GestureDetector(
      onTap: () {
        provider.setThemeMode(AppThemeMode.adaptive);
      },
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: isActive ? theme.colorScheme.primary.withOpacity(0.1) : theme.cardColor,
          borderRadius: BorderRadius.circular(24),
          border: Border.all(color: isActive ? theme.colorScheme.primary : theme.dividerColor, width: isActive ? 2 : 1),
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: isActive ? theme.colorScheme.primary : Colors.grey.shade200,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.sync, color: isActive ? Colors.white : Colors.grey.shade600),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Adaptive Cycle Theme', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text('Changes automatically based on your cycle phase.', style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
                ],
              ),
            ),
            if (isActive)
              Icon(Icons.check_circle, color: theme.colorScheme.primary),
          ],
        ),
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
            crossAxisCount: 3,
            childAspectRatio: 0.75,
            crossAxisSpacing: 16,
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
                    width: 64,
                    height: 64,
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
                      fontSize: 12,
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
}

class _ThemeOption {
  final String name;
  final PremiumTheme theme;
  _ThemeOption(this.name, this.theme);
}
