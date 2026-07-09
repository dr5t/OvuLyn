import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'dart:ui';
import '../widgets/cycle_planet.dart';
import 'logging_screen.dart';
import 'story_viewer_screen.dart';
import 'ai_camera_analysis_screen.dart';
import 'ai_voice_logging_screen.dart';
import 'ai_journal_screen.dart';
import 'predictions_hub_screen.dart';
import 'safety_center_screen.dart';
import 'journey_timeline_screen.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> with SingleTickerProviderStateMixin {
  final int currentCycleDay = 12;
  final int cycleLength = 28;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _floatController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _floatController.dispose();
    super.dispose();
  }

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

  Color get _primaryAccent => const Color(0xFF7C3AED);
  Color get _secondaryAccent => const Color(0xFFEC4899);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0D0B14) : const Color(0xFFFEF7FF),
      body: Stack(
        children: [
          // ── Background Glow Orbs ──
          Positioned(
            top: -80,
            right: -60,
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _primaryAccent.withOpacity(isDark ? 0.12 : 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Positioned(
            bottom: 200,
            left: -100,
            child: Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    _secondaryAccent.withOpacity(isDark ? 0.08 : 0.06),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          // ── Main Scroll Content ──
          SafeArea(
            child: SingleChildScrollView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 100),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildHeader(isDark),
                  const SizedBox(height: 24),
                  _buildAIInsightCard(isDark),
                  const SizedBox(height: 20),
                  _buildBentoGrid(isDark),
                  const SizedBox(height: 20),
                  _buildMoodCard(isDark),
                  const SizedBox(height: 24),
                  _buildSymptomTrendsCard(isDark),
                  const SizedBox(height: 24),
                  _buildAIToolsSection(isDark),
                  const SizedBox(height: 24),
                  _buildSafetyBanner(isDark),
                ],
              ),
            ),
          ),

          // ── Floating Action Button ──
          Positioned(
            bottom: 16,
            left: 0,
            right: 0,
            child: Center(
              child: AnimatedBuilder(
                animation: _floatController,
                builder: (context, child) {
                  final offset = math.sin(_floatController.value * math.pi) * 3;
                  return Transform.translate(
                    offset: Offset(0, -offset),
                    child: child,
                  );
                },
                child: GestureDetector(
                  onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const LoggingScreen())),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [_primaryAccent, const Color(0xFF630ED4)]),
                      borderRadius: BorderRadius.circular(999),
                      boxShadow: [
                        BoxShadow(
                          color: _primaryAccent.withOpacity(0.35),
                          blurRadius: 24,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.add_rounded, color: Colors.white, size: 22),
                        const SizedBox(width: 8),
                        const Text(
                          "Log Today's Symptoms",
                          style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  HEADER
  // ═══════════════════════════════════════════
  Widget _buildHeader(bool isDark) {
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: _primaryAccent.withOpacity(0.25), width: 2),
            image: const DecorationImage(
              image: AssetImage('assets/images/ovulyn.png'),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$_greeting, Sarah.',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                  color: isDark ? Colors.white : const Color(0xFF1D1A24),
                  letterSpacing: -0.5,
                ),
              ),
              Text(
                'Day $currentCycleDay of your cycle',
                style: TextStyle(
                  fontSize: 14,
                  color: isDark ? Colors.white54 : const Color(0xFF4A4455),
                ),
              ),
            ],
          ),
        ),
        _glassIcon(Icons.notifications_none_rounded, isDark),
      ],
    );
  }

  Widget _glassIcon(IconData icon, bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          width: 42,
          height: 42,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: isDark ? Colors.white.withOpacity(0.06) : Colors.white.withOpacity(0.7),
            border: Border.all(color: isDark ? Colors.white10 : Colors.white.withOpacity(0.4)),
          ),
          child: Icon(icon, color: _primaryAccent, size: 22),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  AI INSIGHT CARD (Glass)
  // ═══════════════════════════════════════════
  Widget _buildAIInsightCard(bool isDark) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.06) : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.white10 : Colors.white.withOpacity(0.4)),
            boxShadow: [
              BoxShadow(color: _primaryAccent.withOpacity(0.06), blurRadius: 20),
            ],
          ),
          child: Stack(
            children: [
              // Decorative glow
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 100,
                  height: 100,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _primaryAccent.withOpacity(0.08),
                  ),
                ),
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [_primaryAccent, const Color(0xFFA855F7)]),
                          borderRadius: BorderRadius.circular(8),
                          boxShadow: [BoxShadow(color: _primaryAccent.withOpacity(0.3), blurRadius: 8)],
                        ),
                        child: const Icon(Icons.auto_awesome, color: Colors.white, size: 16),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'AI INSIGHT',
                        style: TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: _primaryAccent,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  RichText(
                    text: TextSpan(
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                        color: isDark ? Colors.white : const Color(0xFF1D1A24),
                        height: 1.4,
                      ),
                      children: [
                        const TextSpan(text: "You're on Cycle Day 12. Ovulation may occur within the next "),
                        TextSpan(
                          text: '48 hours',
                          style: TextStyle(color: _primaryAccent, fontWeight: FontWeight.w700),
                        ),
                        const TextSpan(text: '.'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Based on your sleep and symptom trends, consider increasing hydration today. Your energy levels are peaking.',
                    style: TextStyle(
                      fontSize: 13,
                      height: 1.5,
                      color: isDark ? Colors.white54 : const Color(0xFF4A4455),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Container(
                    padding: const EdgeInsets.only(top: 12),
                    decoration: BoxDecoration(border: Border(top: BorderSide(color: _primaryAccent.withOpacity(0.08)))),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline_rounded, color: _primaryAccent, size: 14),
                        const SizedBox(width: 6),
                        Text(
                          'Prediction confidence: 94%',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: _primaryAccent, letterSpacing: 0.8),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  BENTO METRICS GRID
  // ═══════════════════════════════════════════
  Widget _buildBentoGrid(bool isDark) {
    return Column(
      children: [
        Row(
          children: [
            _bentoMetricCard(
              'CURRENT PHASE', _phaseName, Icons.autorenew_rounded,
              _secondaryAccent, isDark,
            ),
            const SizedBox(width: 12),
            _bentoMetricCard(
              'NEXT PERIOD', '${cycleLength - currentCycleDay} Days', Icons.calendar_month_rounded,
              _primaryAccent, isDark,
            ),
          ],
        ),
        const SizedBox(height: 12),
        // Daily Tip (full width, gradient)
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(colors: [_primaryAccent, const Color(0xFF630ED4)]),
            borderRadius: BorderRadius.circular(20),
            boxShadow: [BoxShadow(color: _primaryAccent.withOpacity(0.2), blurRadius: 16, offset: const Offset(0, 6))],
          ),
          child: Stack(
            children: [
              Positioned(
                right: -10,
                top: -10,
                child: Icon(Icons.lightbulb_outline_rounded, size: 80, color: Colors.white.withOpacity(0.08)),
              ),
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.15),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Icon(Icons.tips_and_updates_rounded, color: Colors.white, size: 22),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'DAILY TIP',
                          style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, color: Colors.white.withOpacity(0.6), letterSpacing: 1.2),
                        ),
                        const SizedBox(height: 3),
                        const Text(
                          'Magnesium for energy',
                          style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: Colors.white),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _bentoMetricCard(String label, String value, IconData icon, Color color, bool isDark) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: const BoxConstraints(minHeight: 130),
        decoration: BoxDecoration(
          color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : const Color(0xFFCCC3D8).withOpacity(0.15)),
          boxShadow: isDark ? [] : [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              width: 34,
              height: 34,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(isDark ? 0.2 : 0.1),
              ),
              child: Icon(icon, color: color, size: 18),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isDark ? Colors.white38 : const Color(0xFF4A4455), letterSpacing: 0.8),
            ),
            const SizedBox(height: 4),
            Text(
              value,
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: color),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  MOOD CARD
  // ═══════════════════════════════════════════
  Widget _buildMoodCard(bool isDark) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withOpacity(0.05) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: isDark ? Colors.white.withOpacity(0.06) : const Color(0xFFCCC3D8).withOpacity(0.15)),
      ),
      child: Row(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isDark ? const Color(0xFF1E1530) : const Color(0xFFF3EBFA),
            ),
            child: const Center(child: Text('⚡', style: TextStyle(fontSize: 22))),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "TODAY'S MOOD",
                  style: TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: isDark ? Colors.white38 : const Color(0xFF4A4455), letterSpacing: 0.8),
                ),
                const SizedBox(height: 2),
                Text(
                  'Energetic',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1D1A24)),
                ),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('Change', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600, color: _primaryAccent)),
                Icon(Icons.chevron_right_rounded, color: _primaryAccent, size: 16),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  SYMPTOM TRENDS CHART
  // ═══════════════════════════════════════════
  Widget _buildSymptomTrendsCard(bool isDark) {
    final days = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    final heights = [0.3, 0.55, 0.4, 0.65, 0.85, 0.45, 0.25];
    final peakIndex = 4;

    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: isDark ? Colors.white.withOpacity(0.06) : Colors.white.withOpacity(0.7),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: isDark ? Colors.white10 : Colors.white.withOpacity(0.4)),
          ),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Symptom Trends',
                    style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1D1A24)),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                    decoration: BoxDecoration(
                      color: isDark ? _primaryAccent.withOpacity(0.15) : const Color(0xFFEADDFF),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: Text(
                      'Last 7 Days',
                      style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: _primaryAccent),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              SizedBox(
                height: 120,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: List.generate(7, (i) {
                    final isPeak = i == peakIndex;
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            if (isPeak)
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                                margin: const EdgeInsets.only(bottom: 4),
                                decoration: BoxDecoration(
                                  color: _primaryAccent,
                                  borderRadius: BorderRadius.circular(4),
                                  boxShadow: [BoxShadow(color: _primaryAccent.withOpacity(0.3), blurRadius: 6)],
                                ),
                                child: const Text('Peak', style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.w700)),
                              ),
                            Flexible(
                              child: FractionallySizedBox(
                                heightFactor: heights[i],
                                child: Container(
                                  decoration: BoxDecoration(
                                    color: isPeak
                                        ? _primaryAccent.withOpacity(isDark ? 0.4 : 0.3)
                                        : _primaryAccent.withOpacity(isDark ? 0.15 : 0.1),
                                    borderRadius: const BorderRadius.vertical(top: Radius.circular(6)),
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
                children: days.map((d) => Expanded(
                  child: Center(
                    child: Text(
                      d,
                      style: TextStyle(fontSize: 9, fontWeight: FontWeight.w600, color: isDark ? Colors.white30 : const Color(0xFF4A4455), letterSpacing: 0.5),
                    ),
                  ),
                )).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  AI TOOLS
  // ═══════════════════════════════════════════
  Widget _buildAIToolsSection(bool isDark) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'AI Tools',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: isDark ? Colors.white : const Color(0xFF1D1A24), letterSpacing: -0.3),
        ),
        const SizedBox(height: 14),
        Row(
          children: [
            _aiTool('Voice', Icons.mic_rounded, const Color(0xFFF97316), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIVoiceLoggingScreen()))),
            const SizedBox(width: 10),
            _aiTool('Skin Scan', Icons.camera_alt_rounded, const Color(0xFF3B82F6), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AICameraAnalysisScreen()))),
            const SizedBox(width: 10),
            _aiTool('Journal', Icons.menu_book_rounded, const Color(0xFF10B981), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => const AIJournalScreen()))),
            const SizedBox(width: 10),
            _aiTool('Predict', Icons.auto_awesome_rounded, const Color(0xFF8B5CF6), isDark,
                () => Navigator.push(context, MaterialPageRoute(builder: (_) => PredictionsHubScreen()))),
          ],
        ),
      ],
    );
  }

  Widget _aiTool(String label, IconData icon, Color color, bool isDark, VoidCallback onTap) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          children: [
            Container(
              width: 56,
              height: 56,
              decoration: BoxDecoration(
                color: isDark ? color.withOpacity(0.15) : color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: color.withOpacity(0.12)),
              ),
              child: Icon(icon, color: color, size: 24),
            ),
            const SizedBox(height: 8),
            Text(
              label,
              style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: isDark ? Colors.white60 : const Color(0xFF4A4455)),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════
  //  SAFETY BANNER
  // ═══════════════════════════════════════════
  Widget _buildSafetyBanner(bool isDark) {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SafetyCenterScreen())),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF7F1D1D).withOpacity(0.15) : const Color(0xFFFEF2F2),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.12)),
        ),
        child: Row(
          children: [
            Container(
              width: 36,
              height: 36,
              decoration: BoxDecoration(
                color: const Color(0xFFEF4444).withOpacity(0.1),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(Icons.health_and_safety_rounded, color: Color(0xFFEF4444), size: 18),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Safety Center', style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13, color: isDark ? Colors.white : const Color(0xFF1D1A24))),
                  Text('Emergency info & resources', style: TextStyle(fontSize: 11, color: isDark ? Colors.white38 : const Color(0xFF4A4455))),
                ],
              ),
            ),
            Icon(Icons.chevron_right_rounded, size: 18, color: isDark ? Colors.white24 : const Color(0xFFCCC3D8)),
          ],
        ),
      ),
    );
  }
}
