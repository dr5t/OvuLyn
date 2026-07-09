import 'package:flutter/material.dart';
import '../widgets/virtual_companion.dart';
import '../core/models/companion_models.dart';
import '../widgets/mood_atmosphere.dart';
import '../core/models/mood_type.dart';
import '../widgets/cycle_planet.dart';

class AiCycleReplayScreen extends StatefulWidget {
  final String month;
  
  const AiCycleReplayScreen({super.key, required this.month});

  @override
  State<AiCycleReplayScreen> createState() => _AiCycleReplayScreenState();
}

class _AiCycleReplayScreenState extends State<AiCycleReplayScreen> with SingleTickerProviderStateMixin {
  late AnimationController _progressController;
  final int _slideCount = 4;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6), // 6 seconds per slide
    )..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _nextSlide();
        }
      });
    _progressController.forward();
  }

  void _nextSlide() {
    if (_currentIndex < _slideCount - 1) {
      setState(() {
        _currentIndex++;
      });
      _progressController.reset();
      _progressController.forward();
    } else {
      Navigator.pop(context);
    }
  }

  void _previousSlide() {
    if (_currentIndex > 0) {
      setState(() {
        _currentIndex--;
      });
      _progressController.reset();
      _progressController.forward();
    }
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: GestureDetector(
          onTapDown: (details) {
            final screenWidth = MediaQuery.of(context).size.width;
            if (details.globalPosition.dx < screenWidth / 3) {
              _previousSlide();
            } else {
              _nextSlide();
            }
          },
          onLongPressDown: (_) => _progressController.stop(),
          onLongPressUp: () => _progressController.forward(),
          child: Stack(
            fit: StackFit.expand,
            children: [
              // Slide Content
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _buildSlideContent(_currentIndex),
              ),
              
              // Instagram-style Progress Bars
              Positioned(
                top: 16,
                left: 16,
                right: 16,
                child: Row(
                  children: List.generate(_slideCount, (index) {
                    return Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 2.0),
                        child: LinearProgressIndicator(
                          value: _getIndicatorValue(index),
                          backgroundColor: Colors.white.withOpacity(0.3),
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.white),
                          minHeight: 3,
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    );
                  }),
                ),
              ),
              
              // Header actions
              Positioned(
                top: 32,
                left: 16,
                right: 16,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 28),
                      onPressed: () => Navigator.pop(context),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSlideContent(int index) {
    switch (index) {
      case 0:
        return _buildIntroSlide();
      case 1:
        return _buildMoodSlide();
      case 2:
        return _buildSymptomsSlide();
      case 3:
        return _buildFertilitySlide();
      default:
        return const SizedBox();
    }
  }

  // Slide 1: Intro
  Widget _buildIntroSlide() {
    return Container(
      key: const ValueKey(0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF4F46E5), Color(0xFF9333EA)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const VirtualCompanion(
            type: CompanionType.luna,
            state: CompanionState.celebrating,
            size: 150,
          ),
          const SizedBox(height: 40),
          const Text(
            'Your Cycle\nReplay',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 48, fontWeight: FontWeight.w900, color: Colors.white, height: 1.1),
          ),
          const SizedBox(height: 16),
          Text(
            widget.month,
            style: TextStyle(fontSize: 24, color: Colors.white.withOpacity(0.8), letterSpacing: 4),
          ),
        ],
      ),
    );
  }

  // Slide 2: Mood
  Widget _buildMoodSlide() {
    return Container(
      key: const ValueKey(1),
      child: Stack(
        fit: StackFit.expand,
        children: [
          const MoodAtmosphere(
            mood: MoodType.calm,
            width: double.infinity,
            height: double.infinity,
          ),
          Container(color: Colors.black.withOpacity(0.3)), // Overlay for text readability
          Center(
            child: Padding(
              padding: const EdgeInsets.all(32.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'This month,\nyou felt mostly',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, color: Colors.white, fontWeight: FontWeight.w300),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'CALM',
                    style: TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: Colors.greenAccent.shade100, letterSpacing: 8),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Slide 3: Symptoms
  Widget _buildSymptomsSlide() {
    return Container(
      key: const ValueKey(2),
      color: const Color(0xFF18181B), // Dark sleek background
      child: Center(
        child: Padding(
          padding: const EdgeInsets.all(32.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Top Symptoms',
                style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold, color: Colors.white),
              ),
              const SizedBox(height: 40),
              _buildSymptomRow('Cramps', 'Logged 5 times', const Color(0xFFF43F5E), 1.0),
              const SizedBox(height: 24),
              _buildSymptomRow('Fatigue', 'Logged 3 times', const Color(0xFF8B5CF6), 0.6),
              const SizedBox(height: 24),
              _buildSymptomRow('Bloating', 'Logged 2 times', const Color(0xFF0EA5E9), 0.4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSymptomRow(String name, String count, Color color, double widthRatio) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(name, style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
            Text(count, style: TextStyle(fontSize: 16, color: Colors.grey.shade400)),
          ],
        ),
        const SizedBox(height: 12),
        FractionallySizedBox(
          widthFactor: widthRatio,
          child: Container(
            height: 12,
            decoration: BoxDecoration(
              color: color,
              borderRadius: BorderRadius.circular(6),
              boxShadow: [
                BoxShadow(color: color.withOpacity(0.5), blurRadius: 10, offset: const Offset(0, 2)),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // Slide 4: Fertility & Cycle
  Widget _buildFertilitySlide() {
    return Container(
      key: const ValueKey(3),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F172A), Color(0xFF1E293B)],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Cycle Overview',
            style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.white),
          ),
          const SizedBox(height: 48),
          const SizedBox(
            height: 250,
            child: CyclePlanet(
              radius: 100,
              currentDay: 28, // End of cycle
              cycleLength: 28,
            ),
          ),
          const SizedBox(height: 48),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 32),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.05),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.1)),
            ),
            child: Column(
              children: [
                _buildOverviewStat('Period Length', '5 Days'),
                const Divider(color: Colors.white24, height: 32),
                _buildOverviewStat('Cycle Length', '28 Days'),
                const Divider(color: Colors.white24, height: 32),
                _buildOverviewStat('Ovulation', 'Day 14'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOverviewStat(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: TextStyle(fontSize: 18, color: Colors.grey.shade300)),
        Text(value, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
      ],
    );
  }

  double _getIndicatorValue(int index) {
    if (index < _currentIndex) {
      return 1.0;
    } else if (index == _currentIndex) {
      return _progressController.value;
    } else {
      return 0.0;
    }
  }
}
