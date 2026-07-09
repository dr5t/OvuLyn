import 'package:flutter/material.dart';
import '../widgets/cycle_planet.dart';
import 'logging_screen.dart';
import 'story_viewer_screen.dart';
import '../widgets/virtual_companion.dart';
import '../core/models/companion_models.dart';
import '../widgets/mood_atmosphere.dart';
import '../core/models/mood_type.dart';
import 'package:home_widget/home_widget.dart';
import 'ai_camera_analysis_screen.dart';
import 'ai_voice_logging_screen.dart';
import 'ai_journal_screen.dart';
import 'premium/premium_upsell_screen.dart';
import 'predictions_hub_screen.dart';
import 'safety_center_screen.dart';
import 'journey_timeline_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  // Mock cycle data
  final int currentCycleDay = 14;
  final int cycleLength = 28;

  @override
  void initState() {
    super.initState();
    _updateNativeWidgets();
  }

  Future<void> _updateNativeWidgets() async {
    try {
      await HomeWidget.saveWidgetData<String>('cycle_day', currentCycleDay.toString());
      await HomeWidget.saveWidgetData<String>('widget_message', 'Period in ${cycleLength - currentCycleDay} Days');
      await HomeWidget.updateWidget(
        androidName: 'OvulynWidgetProvider',
        iOSName: 'OvulynWidget',
      );
    } catch (e) {
      debugPrint('Error updating home widget: $e');
    }
  }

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
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.primary.withOpacity(0.05),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.psychology, color: theme.colorScheme.primary, size: 16),
                                const SizedBox(width: 8),
                                Text(
                                  'AI Cycle Twin™',
                                  style: TextStyle(
                                    color: theme.colorScheme.primary,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 12,
                                  ),
                                ),
                                const Spacer(),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: Colors.green.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Text('89% Confidence', style: TextStyle(color: Colors.green, fontSize: 10, fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Based on your last 11 cycles, sleep pattern, symptoms, and stress levels, your next cycle is likely to start between July 14–16.',
                              style: TextStyle(fontSize: 13, height: 1.4),
                            ),
                            const SizedBox(height: 16),
                            Semantics(
                              label: 'View your personalized cycle journey timeline',
                              button: true,
                              child: GestureDetector(
                                onTap: () {
                                  Navigator.push(context, MaterialPageRoute(builder: (_) => const JourneyTimelineScreen()));
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [theme.colorScheme.secondary.withOpacity(0.1), theme.colorScheme.primary.withOpacity(0.1)],
                                    ),
                                    borderRadius: BorderRadius.circular(16),
                                    border: Border.all(color: theme.colorScheme.secondary.withOpacity(0.3)),
                                  ),
                                  child: Row(
                                    children: [
                                      const Icon(Icons.auto_awesome, color: Colors.purpleAccent),
                                      const SizedBox(width: 12),
                                      const Expanded(
                                        child: Text('View My Journey', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                                      ),
                                      Icon(Icons.arrow_forward_ios, size: 16, color: theme.colorScheme.secondary),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      const VirtualCompanion(
                        type: CompanionType.flicker, // Example: energetic firefly
                        state: CompanionState.happy,
                        size: 40.0,
                      ),
                      const SizedBox(width: 12),
                      const CircleAvatar(
                        backgroundColor: Color(0xFF7C3AED),
                        child: Icon(Icons.person, color: Colors.white),
                      ),
                    ],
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
              
              // 3D Cycle Planet
              const Center(
                child: CyclePlanet(
                  radius: 120.0,
                  currentDay: 14,
                  cycleLength: 28,
                ),
              ),
              const SizedBox(height: 56),
              
              // Status Cards
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _buildStatusCard(context, 'Fertility', '85%', Icons.favorite, theme.colorScheme.primary),
                  _buildStatusCard(context, 'Phase', 'Luteal', Icons.water_drop, theme.colorScheme.secondary),
                  _buildAtmosphereCard(context, 'Mood', MoodType.energetic),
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
              const SizedBox(height: 32),
              
              // Advanced AI Logging
              Text('Advanced AI Logging', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildAILoggingCard(
                      context,
                      'Voice Log',
                      'Speak symptoms',
                      Icons.mic,
                      Colors.orangeAccent,
                      () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const AIVoiceLoggingScreen()));
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildAILoggingCard(
                      context,
                      'Skin Camera',
                      'Track acne changes',
                      Icons.camera_alt,
                      Colors.blueAccent,
                      () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const AICameraAnalysisScreen()));
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: _buildAILoggingCard(
                      context,
                      'AI Journal',
                      'Write & auto-categorize',
                      Icons.menu_book,
                      Colors.green,
                      () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => const AIJournalScreen()));
                      },
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildAILoggingCard(
                      context,
                      'Predictions Hub',
                      'Smart symptom forecasts',
                      Icons.online_prediction,
                      Colors.purple,
                      () {
                        Navigator.push(context, MaterialPageRoute(builder: (_) => PredictionsHubScreen()));
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 32),
              const SizedBox(height: 32),
              
              // Health Correlation Engine
              Text('Health Correlations', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [Colors.indigo.shade50, Colors.purple.shade50],
                  ),
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: Colors.indigo.withOpacity(0.2)),
                ),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: const BoxDecoration(
                        color: Colors.indigo,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.insights, color: Colors.white, size: 28),
                    ),
                    const SizedBox(width: 16),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('AI Discovery', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.indigo, fontSize: 12)),
                          SizedBox(height: 4),
                          Text(
                            'When you sleep less than 6 hours, your cramps are 37% more severe.',
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, height: 1.3),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Insights History Empty State
              Text('Recent Insights', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 24),
                decoration: BoxDecoration(
                  color: theme.colorScheme.surfaceContainerHighest,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: theme.colorScheme.outline.withValues(alpha: 0.5)),
                ),
                child: Column(
                  children: [
                    Icon(
                      Icons.nights_stay,
                      size: 48,
                      color: theme.colorScheme.primary.withValues(alpha: 0.6),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Your story begins here 🌙',
                      style: theme.textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.bold,
                        color: theme.colorScheme.onSurface,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Track your first cycle to unlock insights.',
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontSize: 14,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Safety Center Button
              Semantics(
                label: 'Open Safety Center for emergency information and educational resources',
                button: true,
                child: GestureDetector(
                  onTap: () {
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const SafetyCenterScreen()));
                  },
                  child: Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: theme.colorScheme.error.withOpacity(0.05),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: theme.colorScheme.error.withOpacity(0.3)),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.health_and_safety, color: theme.colorScheme.error, size: 32),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text('Safety Center', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                              const SizedBox(height: 4),
                              Text('Emergency info & educational resources.', style: TextStyle(color: Colors.grey.shade700, fontSize: 13)),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios, size: 16, color: theme.colorScheme.error),
                      ],
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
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

  Widget _buildAtmosphereCard(BuildContext context, String title, MoodType mood) {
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
            MoodAtmosphere(
              mood: mood,
              width: 32,
              height: 32,
            ),
            const SizedBox(height: 4),
            Text(title, style: const TextStyle(fontSize: 12, color: Colors.grey)),
            Text(mood.name, style: const TextStyle(fontWeight: FontWeight.bold)),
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

  Widget _buildAILoggingCard(BuildContext context, String title, String subtitle, IconData icon, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: color, size: 28),
            const SizedBox(height: 12),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text(subtitle, style: TextStyle(color: Colors.grey.shade600, fontSize: 12)),
          ],
        ),
      ),
    );
  }
}
