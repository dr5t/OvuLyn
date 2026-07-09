import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_provider.dart';
import '../../theme/app_theme.dart';

class ThemePreviewScreen extends StatelessWidget {
  final String collectionName;
  final String themeName;
  final PremiumTheme premiumTheme;
  final bool isProUser; // Assuming true for now in prototype

  const ThemePreviewScreen({
    super.key,
    required this.collectionName,
    required this.themeName,
    required this.premiumTheme,
    this.isProUser = true,
  });

  @override
  Widget build(BuildContext context) {
    // Generate the specific theme for the preview
    final previewTheme = AppTheme.getTheme(
      phase: CyclePhase.follicular, // Phase doesn't matter for custom mode
      mode: AppThemeMode.custom,
      premiumTheme: premiumTheme,
      brightness: Theme.of(context).brightness,
    );

    return Theme(
      data: previewTheme,
      child: Scaffold(
        backgroundColor: previewTheme.scaffoldBackgroundColor,
        appBar: AppBar(
          title: Text('Preview: $themeName', style: const TextStyle(fontWeight: FontWeight.bold)),
          backgroundColor: Colors.transparent,
        ),
        body: Stack(
          children: [
            // Fake Dashboard Content for Preview
            SingleChildScrollView(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  _buildFakeCard(previewTheme, 'Today', 'Follicular Phase', Icons.water_drop, 120),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(child: _buildFakeCard(previewTheme, 'Mood', 'Calm', Icons.mood, 100)),
                      const SizedBox(width: 16),
                      Expanded(child: _buildFakeCard(previewTheme, 'Sleep', '7h 30m', Icons.bedtime, 100)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _buildFakeCard(previewTheme, 'AI Cycle Twin™', 'Predictions updated.', Icons.auto_awesome, 150),
                  const SizedBox(height: 120), // padding for bottom button
                ],
              ),
            ),
            
            // Apply Button Overlay
            Positioned(
              bottom: 0,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      previewTheme.scaffoldBackgroundColor.withOpacity(0.0),
                      previewTheme.scaffoldBackgroundColor,
                      previewTheme.scaffoldBackgroundColor,
                    ],
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                  ),
                ),
                child: SafeArea(
                  child: ElevatedButton(
                    onPressed: () {
                      if (isProUser) {
                        Provider.of<ThemeProvider>(context, listen: false).setPremiumTheme(premiumTheme);
                        Navigator.pop(context); // Close preview
                        Navigator.pop(context); // Close studio, return to settings
                        
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text('Applied $themeName theme!'),
                            backgroundColor: previewTheme.colorScheme.primary,
                          ),
                        );
                      } else {
                        // show premium upsell
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: previewTheme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                      elevation: 4,
                    ),
                    child: Text(
                      isProUser ? 'Apply Theme' : 'Unlock with OvuPro+', 
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFakeCard(ThemeData theme, String title, String subtitle, IconData icon, double height) {
    return Container(
      height: height,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.dividerColor),
        boxShadow: [
          BoxShadow(
            color: theme.colorScheme.primary.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            ],
          ),
          const Spacer(),
          Text(subtitle, style: TextStyle(color: theme.colorScheme.secondary, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
