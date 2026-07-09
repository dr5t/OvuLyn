import 'package:flutter/material.dart';
import '../widgets/cycle_planet.dart';
import 'logging_screen.dart';
import 'story_viewer_screen.dart';
import 'ai_camera_analysis_screen.dart';
import 'ai_voice_logging_screen.dart';
import 'ai_journal_screen.dart';
import 'premium/premium_upsell_screen.dart';
import 'predictions_hub_screen.dart';
import 'safety_center_screen.dart';
import 'journey_timeline_screen.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final int currentCycleDay = 14;
  final int cycleLength = 28;

  @override
  void initState() {
    super.initState();
    if (!kIsWeb) _updateNativeWidgets();
  }

  Future<void> _updateNativeWidgets() async {
    try {
      // HomeWidget calls — only on native
      final homeWidget = await Future.value(null); // placeholder
    } catch (e) {
      debugPrint('HomeWidget: $e');
    }
  }

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good Morning';
    if (hour < 17) return 'Good Afternoon';
    return 'Good Evening';
  }

  String get _phaseName {
    if (currentCycleDay <= 5) return 'Menstrual';
    if (currentCycleDay <= 13) return 'Follicular';
    if (currentCycleDay <= 16) return 'Ovulation';
    return 'Luteal';
  }

  Color get _phaseAccent {
    if (currentCycleDay <= 5) return const Color(0xFF673AB7);
    if (currentCycleDay <= 13) return const Color(0xFF8B5CF6);
    if (currentCycleDay <= 16) return const Color(0xFFF59E0B);
    return const Color(0xFFEC4899);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;
    final screenWidth = MediaQuery.of(context).size.width;
    final isWide = screenWidth > 600;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFF8F7FC),
      body: CustomScrollView(
        slivers: [
          // Collapsing App Bar with gradient
          SliverAppBar(
            expandedHeight: 120,
            floating: false,
            pinned: true,
            backgroundColor: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFF8F7FC),
            elevation: 0,
            flexibleSpace: FlexibleSpaceBar(
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: isDark
                        ? [const Color(0xFF1A1030), const Color(0xFF0F0F1A)]
                        : [_phaseAccent.withOpacity(0.08), const Color(0xFFF8F7FC)],
                  ),
                ),
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                '$_greeting ✨',
                                style: TextStyle(
                                  fontSize: 15,
                                  color: isDark ? Colors.white60 : Colors.grey.shade600,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'Day $currentCycleDay · $_phaseName Phase',
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.w700,
                                  color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [_phaseAccent, _phaseAccent.withOpacity(0.6)],
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: _phaseAccent.withOpacity(0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: const Icon(Icons.person_rounded, color: Colors.white, size: 22),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),

          // Main Content
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                const SizedBox(height: 8),

                // Stories Row
                _buildStoriesRow(context, isDark),
                const SizedBox(height: 28),

                // Cycle Ring
                Center(
                  child: CyclePlanet(
                    radius: isWide ? 140 : 110,
                    currentDay: currentCycleDay,
                    cycleLength: cycleLength,
                  ),
                ),
                const SizedBox(height: 28),

                // Stats Row
                _buildStatsRow(context, isDark),
                const SizedBox(height: 28),

                // Quick Log Buttons
                _sectionTitle('Quick Log', isDark),
                const SizedBox(height: 12),
                _buildQuickLogRow(context, isDark),
                const SizedBox(height: 28),

                // AI Tools
                _sectionTitle('AI Tools', isDark),
                const SizedBox(height: 12),
                _buildAIToolsGrid(context, isDark),
                const SizedBox(height: 28),

                // Insight Card
                _buildInsightCard(context, isDark),
                const SizedBox(height: 28),

                // Empty State
                _buildEmptyState(context, isDark),
                const SizedBox(height: 28),

                // Safety
                _buildSafetyBanner(context, isDark),
                const SizedBox(height: 40),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w700,
        color: isDark ? Colors.white : const Color(0xFF1A1A2E),
        letterSpacing: -0.3,
      ),
    );
  }

  // ── Stories ──
  Widget _buildStoriesRow(BuildContext context, bool isDark) {
    final stories = [
      ('Nutrition', Icons.restaurant_rounded),
      ('Yoga', Icons.self_improvement_rounded),
      ('Science', Icons.biotech_rounded),
      ('Sleep', Icons.bedtime_rounded),
    ];

    return SizedBox(
      height: 84,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: stories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 16),
        itemBuilder: (context, i) {
          final (label, icon) = stories[i];
          return GestureDetector(
            onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => StoryViewerScreen(title: label))),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(colors: [_phaseAccent, const Color(0xFFEC4899)]),
                  ),
                  child: CircleAvatar(
                    radius: 26,
                    backgroundColor: isDark ? const Color(0xFF1A1030) : Colors.white,
                    child: Icon(icon, color: _phaseAccent, size: 22),
                  ),
                ),
                const SizedBox(height: 6),
                Text(label, style: TextStyle(fontSize: 11, color: isDark ? Colors.white70 : Colors.grey.shade700)),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Stats ──
  Widget _buildStatsRow(BuildContext context, bool isDark) {
    return Row(
      children: [
        _statChip('Fertility', '85%', Icons.favorite_rounded, const Color(0xFFEC4899), isDark),
        const SizedBox(width: 10),
        _statChip('Phase', _phaseName, Icons.water_drop_rounded, _phaseAccent, isDark),
        const SizedBox(width: 10),
        _statChip('Period in', '${cycleLength - currentCycleDay}d', Icons.calendar_today_rounded, const Color(0xFF6366F1), isDark),
      ],
    );
  }

  Widget _statChip(String label, String value, IconData icon, Color color, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.06) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withOpacity(isDark ? 0.15 : 0.12)),
          boxShadow: isDark
              ? []
              : [BoxShadow(color: color.withOpacity(0.06), blurRadius: 12, offset: const Offset(0, 4))],
        ),
        child: Column(
          children: [
            Icon(icon, color: color, size: 20),
            const SizedBox(height: 6),
            Text(value, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
            const SizedBox(height: 2),
            Text(label, style: TextStyle(fontSize: 11, color: isDark ? Colors.white54 : Colors.grey.shade500)),
          ],
        ),
      ),
    );
  }

  // ── Quick Log ──
  Widget _buildQuickLogRow(BuildContext context, bool isDark) {
    final actions = [
      ('Period', Icons.water_drop_rounded, const Color(0xFFEF4444), () {}),
      ('Symptoms', Icons.sick_rounded, const Color(0xFFF59E0B), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoggingScreen()))),
      ('Intimacy', Icons.favorite_rounded, const Color(0xFFEC4899), () {}),
      ('Meds', Icons.medication_rounded, const Color(0xFF6366F1), () {}),
    ];

    return Row(
      children: actions.map((a) {
        final (label, icon, color, onTap) = a;
        return Expanded(
          child: GestureDetector(
            onTap: onTap,
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  decoration: BoxDecoration(
                    color: color.withOpacity(isDark ? 0.15 : 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Icon(icon, color: color, size: 24),
                ),
                const SizedBox(height: 6),
                Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w500, color: isDark ? Colors.white70 : Colors.grey.shade700)),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  // ── AI Tools Grid ──
  Widget _buildAIToolsGrid(BuildContext context, bool isDark) {
    return Column(
      children: [
        Row(
          children: [
            _aiToolCard(context, 'Voice Log', 'Speak symptoms', Icons.mic_rounded, const Color(0xFFF97316), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIVoiceLoggingScreen()))),
            const SizedBox(width: 12),
            _aiToolCard(context, 'Skin Scan', 'Hormonal analysis', Icons.camera_alt_rounded, const Color(0xFF3B82F6), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AICameraAnalysisScreen()))),
          ],
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            _aiToolCard(context, 'Journal', 'Write & reflect', Icons.menu_book_rounded, const Color(0xFF10B981), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIJournalScreen()))),
            const SizedBox(width: 12),
            _aiToolCard(context, 'Predictions', 'Smart forecasts', Icons.auto_awesome_rounded, const Color(0xFF8B5CF6), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => PredictionsHubScreen()))),
          ],
        ),
      ],
    );
  }

  Widget _aiToolCard(BuildContext context, String title, String sub, IconData icon, Color color, bool isDark, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: color.withOpacity(isDark ? 0.12 : 0.1)),
            boxShadow: isDark
                ? []
                : [BoxShadow(color: color.withOpacity(0.06), blurRadius: 10, offset: const Offset(0, 3))],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 36,
                height: 36,
                decoration: BoxDecoration(
                  color: color.withOpacity(isDark ? 0.2 : 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: color, size: 20),
              ),
              const SizedBox(height: 12),
              Text(title, style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
              const SizedBox(height: 2),
              Text(sub, style: TextStyle(fontSize: 11, color: isDark ? Colors.white38 : Colors.grey.shade500)),
            ],
          ),
        ),
      ),
    );
  }

  // ── Insight Card ──
  Widget _buildInsightCard(BuildContext context, bool isDark) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: isDark
              ? [const Color(0xFF1E1B4B), const Color(0xFF312E81)]
              : [const Color(0xFFEEF2FF), const Color(0xFFF5F3FF)],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: const Color(0xFF6366F1).withOpacity(isDark ? 0.2 : 0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: const Color(0xFF6366F1).withOpacity(isDark ? 0.3 : 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: const Icon(Icons.insights_rounded, color: Color(0xFF6366F1), size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'AI Discovery',
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 12,
                    color: const Color(0xFF6366F1),
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'When you sleep less than 6 hours, your cramps are 37% more severe.',
                  style: TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                    height: 1.4,
                    color: isDark ? Colors.white : const Color(0xFF1A1A2E),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ── Empty State ──
  Widget _buildEmptyState(BuildContext context, bool isDark) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: Column(
        children: [
          Icon(Icons.nights_stay_rounded, size: 40, color: _phaseAccent.withOpacity(0.5)),
          const SizedBox(height: 14),
          Text(
            'Your story begins here 🌙',
            style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: isDark ? Colors.white : const Color(0xFF1A1A2E)),
          ),
          const SizedBox(height: 6),
          Text(
            'Track your first cycle to unlock insights.',
            style: TextStyle(fontSize: 13, color: isDark ? Colors.white38 : Colors.grey.shade500),
          ),
        ],
      ),
    );
  }

  // ── Safety Banner ──
  Widget _buildSafetyBanner(BuildContext context, bool isDark) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SafetyCenterScreen())),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF7F1D1D).withOpacity(0.2) : const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEF4444).withOpacity(isDark ? 0.2 : 0.15)),
        ),
        child: Row(
          children: [
            Icon(Icons.health_and_safety_rounded, color: const Color(0xFFEF4444), size: 24),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Safety Center', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 14, color: isDark ? Colors.white : const Color(0xFF1A1A2E))),
                  Text('Emergency info & resources', style: TextStyle(fontSize: 11, color: isDark ? Colors.white38 : Colors.grey.shade500)),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 20, color: isDark ? Colors.white24 : Colors.grey.shade400),
          ],
        ),
      ),
    );
  }
}
