import 'package:flutter/material.dart';
import '../widgets/cycle_ring.dart';
import 'logging_screen.dart';
import 'story_viewer_screen.dart';
import 'ai_camera_analysis_screen.dart';
import 'ai_voice_logging_screen.dart';
import 'ai_journal_screen.dart';
import 'predictions_hub_screen.dart';
import 'safety_center_screen.dart';
import 'profile_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final int currentCycleDay = 12;
  final int cycleLength = 28;

  String get _greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  String get _phaseName {
    if (currentCycleDay <= 5) return 'Menstrual';
    if (currentCycleDay <= 13) return 'Follicular';
    if (currentCycleDay <= 16) return 'Ovulation';
    return 'Luteal';
  }

  Color get _phaseAccent {
    if (currentCycleDay <= 5) return const Color(0xFF673AB7); // Menstrual
    if (currentCycleDay <= 13) return const Color(0xFF8B5CF6); // Follicular
    if (currentCycleDay <= 16) return const Color(0xFFF59E0B); // Ovulation
    return const Color(0xFFEC4899); // Luteal
  }

  Color get _accentGradientEnd {
    if (currentCycleDay <= 5) return const Color(0xFF512DA8);
    if (currentCycleDay <= 13) return const Color(0xFF7C3AED);
    if (currentCycleDay <= 16) return const Color(0xFFD97706);
    return const Color(0xFFD81B60);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0C0A12) : const Color(0xFFFAFAFC),
      body: SafeArea(
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(isDark),
              const SizedBox(height: 32),
              
              // ── Circular Cycle Ring ──
              Center(
                child: CycleRing(
                  radius: 120,
                  currentDay: currentCycleDay,
                  cycleLength: cycleLength,
                  phaseName: _phaseName,
                  phaseColor: _phaseAccent,
                  statusText: 'Period in ${cycleLength - currentCycleDay} days',
                ),
              ),
              const SizedBox(height: 32),

              // ── Metrics Grid (Bento Style) ──
              _buildBentoGrid(isDark),
              const SizedBox(height: 24),

              // ── Daily Insights (Non-AI, Editorial Style) ──
              _buildEditorialInsightCard(isDark),
              const SizedBox(height: 24),

              // ── Today's Logging ──
              _sectionTitle('Today\'s Tracking', isDark),
              const SizedBox(height: 12),
              _buildTrackingCard(isDark),
              const SizedBox(height: 24),

              // ── Symptom Trends Chart ──
              _buildSymptomTrendsCard(isDark),
              const SizedBox(height: 24),

              // ── Features & Tools Grid ──
              _sectionTitle('Advanced Tools', isDark),
              const SizedBox(height: 12),
              _buildToolsSection(isDark),
              const SizedBox(height: 24),

              // ── Safety Center Banner ──
              _buildSafetyBanner(isDark),
            ],
          ),
        ),
      ),

      // ── Contextual floating button ──
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoggingScreen())),
        backgroundColor: _phaseAccent,
        foregroundColor: Colors.white,
        elevation: 2,
        icon: const Icon(Icons.add_rounded, size: 20),
        label: const Text('Log Symptoms', style: TextStyle(fontWeight: FontWeight.w700, letterSpacing: 0.2)),
      ),
    );
  }

  Widget _sectionTitle(String title, bool isDark) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.w800,
        color: isDark ? Colors.white : const Color(0xFF1D1A24),
        letterSpacing: -0.3,
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  HEADER
  // ═══════════════════════════════════════════
  Widget _buildHeader(bool isDark) {
    return Row(
      children: [
        GestureDetector(
          onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfileScreen())),
          child: Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _phaseAccent.withOpacity(0.15), width: 1.5),
              image: const DecorationImage(
                image: AssetImage('assets/images/ovulyn.png'),
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$_greeting, Sarah',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                  color: isDark ? Colors.white : const Color(0xFF1D1A24),
                  letterSpacing: -0.4,
                ),
              ),
              Text(
                'OvuLyn Cycle Companion',
                style: TextStyle(
                  fontSize: 12,
                  color: isDark ? Colors.white38 : Colors.grey.shade500,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
        _headerButton(Icons.notifications_none_rounded, isDark),
      ],
    );
  }

  Widget _headerButton(IconData icon, bool isDark) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        border: Border.all(color: isDark ? Colors.white10 : Colors.grey.shade200),
      ),
      child: IconButton(
        icon: Icon(icon, color: isDark ? Colors.white70 : Colors.grey.shade700, size: 20),
        onPressed: () {},
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  BENTO METRICS GRID (Clean & Solid)
  // ═══════════════════════════════════════════
  Widget _buildBentoGrid(bool isDark) {
    return Column(
      children: [
        Row(
          children: [
            _bentoCard(
              'NEXT PERIOD',
              '${cycleLength - currentCycleDay} Days',
              'Oct 27',
              Icons.calendar_today_rounded,
              const Color(0xFF8B5CF6),
              isDark,
            ),
            const SizedBox(width: 12),
            _bentoCard(
              'FERTILITY STATUS',
              'Low Chance',
              'Follicular phase',
              Icons.water_drop_rounded,
              const Color(0xFFEC4899),
              isDark,
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Daily Tip (clean slate design)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: const Color(0xFFF59E0B).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(Icons.tips_and_updates_rounded, color: Color(0xFFF59E0B), size: 20),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'DAILY HEALTH TIP',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white38 : Colors.grey.shade500,
                        letterSpacing: 1.0,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      'Increase magnesium intake for cramps relief.',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: isDark ? Colors.white.withOpacity(0.87) : const Color(0xFF1D1A24),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bentoCard(String title, String value, String subtitle, IconData icon, Color color, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white38 : Colors.grey.shade500,
                    letterSpacing: 0.8,
                  ),
                ),
                Icon(icon, color: color, size: 16),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w800,
                color: isDark ? Colors.white : const Color(0xFF1D1A24),
              ),
            ),
            const SizedBox(height: 2),
            Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.white30 : Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  EDITORIAL INSIGHT CARD (Premium, Clean)
  // ═══════════════════════════════════════════
  Widget _buildEditorialInsightCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xFF161422) : const Color(0xFFF9F6FF),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: _phaseAccent.withOpacity(isDark ? 0.15 : 0.1)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.analytics_outlined, color: _phaseAccent, size: 16),
              const SizedBox(width: 8),
              Text(
                'CYCLE INSIGHT',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  color: _phaseAccent,
                  letterSpacing: 1.0,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            'Notice higher fatigue levels today?',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF1D1A24),
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Your progesterone levels are starting to peak as you transition phases. Consider scheduling light stretching or a brief walk to aid blood flow.',
            style: TextStyle(
              fontSize: 13,
              height: 1.4,
              color: isDark ? Colors.white60 : const Color(0xFF4A4455),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  TODAY'S TRACKING (Flo-style Cards)
  // ═══════════════════════════════════════════
  Widget _buildTrackingCard(bool isDark) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      child: Row(
        children: [
          _trackingTile('Symptoms', 'Cramps, Bloating', '😖', isDark),
          const SizedBox(width: 12),
          _trackingTile('Mood', 'Calm & Happy', '😌', isDark),
          const SizedBox(width: 12),
          _trackingTile('Energy', 'Moderate', '📈', isDark),
        ],
      ),
    );
  }

  Widget _trackingTile(String label, String value, String emoji, bool isDark) {
    return Container(
      width: 160,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label.toUpperCase(),
            style: TextStyle(
              fontSize: 9,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white38 : Colors.grey.shade500,
              letterSpacing: 0.5,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  value,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: isDark ? Colors.white : const Color(0xFF1D1A24),
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  SYMPTOM TRENDS CHART (Clean & Minimal)
  // ═══════════════════════════════════════════
  Widget _buildSymptomTrendsCard(bool isDark) {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    final heights = [0.25, 0.45, 0.35, 0.6, 0.8, 0.4, 0.2];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Symptom Severity Trends',
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w700,
              color: isDark ? Colors.white : const Color(0xFF1D1A24),
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 100,
            child: Row(
              children: List.generate(7, (i) {
                final isPeak = i == 4; // Friday peak
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Flexible(
                          child: FractionallySizedBox(
                            heightFactor: heights[i],
                            child: Container(
                              decoration: BoxDecoration(
                                color: isPeak ? _phaseAccent : _phaseAccent.withOpacity(0.2),
                                borderRadius: BorderRadius.circular(4),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            children: days
                .map((d) => Expanded(
                      child: Center(
                        child: Text(
                          d,
                          style: TextStyle(
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                            color: isDark ? Colors.white30 : Colors.grey.shade400,
                          ),
                        ),
                      ),
                    ))
                .toList(),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  ADVANCED TOOLS SECTION (Clean List)
  // ═══════════════════════════════════════════
  Widget _buildToolsSection(bool isDark) {
    final tools = [
      ('Voice Logging', 'Log symptoms naturally', Icons.mic_rounded, const Color(0xFFF97316), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIVoiceLoggingScreen()))),
      ('Skin Analysis', 'Scan hormonal skin changes', Icons.camera_alt_rounded, const Color(0xFF3B82F6), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AICameraAnalysisScreen()))),
      ('AI Health Journal', 'Write to capture symptoms', Icons.menu_book_rounded, const Color(0xFF10B981), () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIJournalScreen()))),
      ('Predictions Hub', 'View next period forecasts', Icons.auto_awesome_rounded, const Color(0xFF8B5CF6), () => Navigator.push(context, MaterialPageRoute(builder: (_) => PredictionsHubScreen()))),
    ];

    return Column(
      children: tools.map((t) {
        final (title, subtitle, icon, color, onTap) = t;
        return Container(
          margin: const EdgeInsets.only(bottom: 8),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.04) : Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : Colors.grey.shade200),
          ),
          child: ListTile(
            onTap: onTap,
            leading: Container(
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: color, size: 20),
            ),
            title: Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14,
                color: isDark ? Colors.white : const Color(0xFF1D1A24),
              ),
            ),
            subtitle: Text(
              subtitle,
              style: TextStyle(
                fontSize: 11,
                color: isDark ? Colors.white38 : Colors.grey.shade500,
              ),
            ),
            trailing: Icon(Icons.chevron_right_rounded, color: isDark ? Colors.white12 : Colors.grey.shade300),
          ),
        );
      }).toList(),
    );
  }

  // ═══════════════════════════════════════════
  //  SAFETY BANNER (Clean Red Box)
  // ═══════════════════════════════════════════
  Widget _buildSafetyBanner(bool isDark) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SafetyCenterScreen())),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF7F1D1D).withOpacity(0.1) : const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.12)),
        ),
        child: Row(
          children: [
            const Icon(Icons.health_and_safety_rounded, color: Color(0xFFEF4444), size: 20),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Safety Center',
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                      color: isDark ? Colors.white : const Color(0xFF1D1A24),
                    ),
                  ),
                  Text(
                    'Emergency contacts and medical resource guides',
                    style: TextStyle(
                      fontSize: 11,
                      color: isDark ? Colors.white38 : Colors.grey.shade500,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: isDark ? Colors.white24 : Colors.grey.shade300),
          ],
        ),
      ),
    );
  }
}
