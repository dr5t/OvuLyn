import 'package:flutter/material.dart';
import '../widgets/cycle_planet.dart';

class PartnerDashboardScreen extends StatelessWidget {
  const PartnerDashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.supervisor_account, color: Colors.pinkAccent),
            SizedBox(width: 8),
            Text('Couple Mode+', style: TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () {},
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Top Status Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFF43F5E), Color(0xFFE11D48)], // Warm pink/red gradient
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(color: const Color(0xFFF43F5E).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: const Column(
                children: [
                  Icon(Icons.water_drop, color: Colors.white, size: 48),
                  SizedBox(height: 16),
                  Text(
                    "Sarah's period is expected tomorrow.",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Colors.white, height: 1.2),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "She might be feeling fatigued or crampy. It's a great time to show some extra support!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Shared Fertility Goals
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.05),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.track_changes, color: theme.colorScheme.primary),
                      const SizedBox(width: 8),
                      Text('Shared Goal', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                      const Spacer(),
                      const Chip(
                        label: Text('Trying to Conceive', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold)),
                        backgroundColor: Colors.white,
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  const Text('Fertility Window opens in 12 days.', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: 0.3,
                    backgroundColor: Colors.grey.shade300,
                    valueColor: AlwaysStoppedAnimation<Color>(theme.colorScheme.primary),
                    borderRadius: BorderRadius.circular(8),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 48),
            
            Text('Support Nudges', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Send a quick push notification to show you care.', style: TextStyle(color: Colors.grey.shade600)),
            const SizedBox(height: 24),
            
            // Nudges Grid
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 16,
              mainAxisSpacing: 16,
              childAspectRatio: 1.1,
              children: [
                _buildNudgeButton(context, 'Send\nEncouragement', '❤️', const Color(0xFFFCE7F3), const Color(0xFFDB2777)),
                _buildNudgeButton(context, 'Virtual\nFlower', '🌹', const Color(0xFFFEF2F2), const Color(0xFFDC2626)),
                _buildNudgeButton(context, 'Offer\nMassage', '💆‍♀️', const Color(0xFFFEF3C7), const Color(0xFFD97706)),
                _buildNudgeButton(context, 'Check\nIn', '🤗', const Color(0xFFE0E7FF), const Color(0xFF4F46E5)),
              ],
            ),
            
            const SizedBox(height: 48),
            
            // Partner AI Insights
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.psychology, color: Colors.purpleAccent),
                      const SizedBox(width: 8),
                      Text('AI Partner Insights', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Based on Sarah\'s history, her energy levels usually drop on Day 1 of her cycle. A gentle reminder to drink water and a warm heating pad often help her cramps.',
                    style: TextStyle(color: Colors.grey.shade700, height: 1.4),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 32),
            
            // Mini planet overview
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.cardColor,
                borderRadius: BorderRadius.circular(32),
                border: Border.all(color: theme.dividerColor),
              ),
              child: Column(
                children: [
                  Text('Cycle Overview', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 24),
                  const SizedBox(
                    height: 150,
                    child: CyclePlanet(
                      radius: 60,
                      currentDay: 27,
                      cycleLength: 28,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildNudgeButton(BuildContext context, String title, String emoji, Color bgColor, Color textColor) {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).clearSnackBars();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Row(
              children: [
                Text(emoji, style: const TextStyle(fontSize: 24)),
                const SizedBox(width: 12),
                const Text('Nudge sent successfully!'),
              ],
            ),
            backgroundColor: Colors.green.shade700,
            behavior: SnackBarBehavior.floating,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(color: bgColor.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(height: 12),
            Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.bold, color: textColor, height: 1.1),
            ),
          ],
        ),
      ),
    );
  }
}
