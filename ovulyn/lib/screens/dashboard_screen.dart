import 'package:flutter/material.dart';
import '../widgets/animated_cycle_ring.dart';
import 'logging_screen.dart';
import 'story_viewer_screen.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: Colors.transparent, // Let dynamic background show through
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Good Morning, Sarah', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey)),
                      Text('Thursday, Oct 24', style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold)),
                    ],
                  ),
                  const CircleAvatar(
                    backgroundColor: Color(0xFF7C3AED),
                    child: Icon(Icons.person, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              
              // Stories Carousel
              SizedBox(
                height: 80,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildStoryItem(context, 'Nutrition', Icons.restaurant_menu),
                    _buildStoryItem(context, 'Yoga', Icons.self_improvement),
                    _buildStoryItem(context, 'Science', Icons.science),
                    _buildStoryItem(context, 'Sleep', Icons.bedtime),
                  ],
                ),
              ),
              const SizedBox(height: 48),
              
              // Animated Cycle Ring
              const Center(
                child: AnimatedCycleRing(
                  currentDay: 14,
                  statusText: 'Ovulation in 2 Days',
                  progress: 0.5,
                ),
              ),
              const SizedBox(height: 56),
              
              // Status Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusCard(context, 'Fertility', '85%', Icons.favorite, theme.colorScheme.primary),
                  _buildStatusCard(context, 'Phase', 'Luteal', Icons.water_drop, theme.colorScheme.secondary),
                  _buildStatusCard(context, 'Mood', 'Energetic', Icons.mood, theme.colorScheme.tertiary),
                ],
              ),
              const SizedBox(height: 32),
              
              // Quick Actions
              Text('Quick Logs', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildQuickAction(context, 'Period', Icons.water_drop, () {}),
                  _buildQuickAction(context, 'Symptoms', Icons.sick, () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const LoggingScreen()));
                  }),
                  _buildQuickAction(context, 'Sex', Icons.favorite, () {}),
                  _buildQuickAction(context, 'Meds', Icons.medication, () {}),
                ],
              ),
              
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStoryItem(BuildContext context, String title, IconData icon) {
    return GestureDetector(
      onTap: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => StoryViewerScreen(title: title)));
      },
      child: Padding(
        padding: const EdgeInsets.only(right: 16.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Color(0xFF7C3AED), Color(0xFFEC4899)]),
              ),
              child: CircleAvatar(
                radius: 28,
                backgroundColor: Colors.white,
                child: Icon(icon, color: const Color(0xFF7C3AED)),
              ),
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 12)),
          ],
        ),
      ),
    );
  }

  Widget _buildStatusCard(BuildContext context, String title, String value, IconData icon, Color color) {
    return Expanded(
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4.0),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: Theme.of(context).cardColor,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 24),
            const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickAction(BuildContext context, String title, IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: Theme.of(context).colorScheme.primary),
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    );
  }
}
