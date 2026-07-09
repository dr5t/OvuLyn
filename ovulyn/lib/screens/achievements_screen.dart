import 'package:flutter/material.dart';
import '../core/models/achievement_models.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Achievements'),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Hero Streak Section
            Container(
              padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xFFFEF08A), Color(0xFFF59E0B)], // Warm gold to orange
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(32),
                boxShadow: [
                  BoxShadow(color: const Color(0xFFF59E0B).withOpacity(0.3), blurRadius: 20, offset: const Offset(0, 10)),
                ],
              ),
              child: Column(
                children: [
                  const Text('🔥', style: TextStyle(fontSize: 64)),
                  const SizedBox(height: 16),
                  Text(
                    '${dummyStreakData.currentStreak} Day Streak!',
                    style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Personal Best: ${dummyStreakData.longestStreak} Days',
                    style: TextStyle(fontSize: 14, color: Colors.white.withOpacity(0.9), fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 40),
            
            Text('Badges', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 20),
            
            // Grid of Achievements
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                childAspectRatio: 0.85,
              ),
              itemCount: dummyAchievements.length,
              itemBuilder: (context, index) {
                return _buildAchievementCard(context, dummyAchievements[index]);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAchievementCard(BuildContext context, Achievement achievement) {
    final isUnlocked = achievement.isUnlocked;
    final progressRatio = achievement.progress / achievement.target;
    
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isUnlocked ? Theme.of(context).cardColor : Theme.of(context).cardColor.withOpacity(0.6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(
          color: isUnlocked ? const Color(0xFF7C3AED).withOpacity(0.3) : Colors.transparent,
          width: 2,
        ),
        boxShadow: isUnlocked ? [
          BoxShadow(color: const Color(0xFF7C3AED).withOpacity(0.1), blurRadius: 10, offset: const Offset(0, 4)),
        ] : [],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          // Icon with optional grayscale
          ColorFiltered(
            colorFilter: isUnlocked 
                ? const ColorFilter.mode(Colors.transparent, BlendMode.multiply) 
                : const ColorFilter.matrix(<double>[
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0.2126, 0.7152, 0.0722, 0, 0,
                    0,      0,      0,      1, 0,
                  ]), // Grayscale matrix
            child: Text(achievement.iconEmoji, style: const TextStyle(fontSize: 40)),
          ),
          const SizedBox(height: 12),
          Text(
            achievement.title, 
            style: TextStyle(
              fontWeight: FontWeight.bold, 
              color: isUnlocked ? Colors.black87 : Colors.grey,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 4),
          Text(
            achievement.description,
            style: TextStyle(fontSize: 10, color: Colors.grey.shade600),
            textAlign: TextAlign.center,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 12),
          // Progress bar
          if (!isUnlocked) ...[
            ClipRRect(
              borderRadius: BorderRadius.circular(4),
              child: LinearProgressIndicator(
                value: progressRatio,
                backgroundColor: Colors.grey.shade200,
                color: const Color(0xFF7C3AED).withOpacity(0.5),
                minHeight: 6,
              ),
            ),
            const SizedBox(height: 4),
            Text('${achievement.progress} / ${achievement.target}', style: const TextStyle(fontSize: 10, color: Colors.grey)),
          ] else ...[
             const Text('Unlocked!', style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF10B981))),
          ]
        ],
      ),
    );
  }
}
