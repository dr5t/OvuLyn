import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import 'dart:ui';

class AnnualWrappedScreen extends StatefulWidget {
  const AnnualWrappedScreen({super.key});

  @override
  State<AnnualWrappedScreen> createState() => _AnnualWrappedScreenState();
}

class _AnnualWrappedScreenState extends State<AnnualWrappedScreen> with TickerProviderStateMixin {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  
  late AnimationController _progressController;
  final int _totalPages = 5;

  @override
  void initState() {
    super.initState();
    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5), // 5 seconds per slide
    )..addListener(() {
        setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _nextPage();
        }
      });
      
    _progressController.forward();
  }

  @override
  void dispose() {
    _pageController.dispose();
    _progressController.dispose();
    super.dispose();
  }

  void _nextPage() {
    if (_currentPage < _totalPages - 1) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.pop(context); // Close wrapped at the end
    }
  }

  void _previousPage() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    }
  }

  void _onPageChanged(int index) {
    setState(() {
      _currentPage = index;
    });
    _progressController.reset();
    _progressController.forward();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Wrapped is always dark/cinematic
      body: Stack(
        children: [
          // Background Gradient / Animation
          AnimatedContainer(
            duration: const Duration(milliseconds: 1000),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: _getBackgroundColorsForPage(_currentPage),
              ),
            ),
          ),
          
          // Page View Content
          PageView(
            controller: _pageController,
            onPageChanged: _onPageChanged,
            physics: const NeverScrollableScrollPhysics(), // Disable swipe, use tap
            children: [
              _buildSlide1(),
              _buildSlide2(),
              _buildSlide3(),
              _buildSlide4(),
              _buildSlide5(),
            ],
          ),

          // Tap Detectors for Navigation
          Row(
            children: [
              Expanded(
                child: GestureDetector(
                  onTap: _previousPage,
                  onLongPressDown: (_) => _progressController.stop(),
                  onLongPressUp: () => _progressController.forward(),
                  behavior: HitTestBehavior.opaque,
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: _nextPage,
                  onLongPressDown: (_) => _progressController.stop(),
                  onLongPressUp: () => _progressController.forward(),
                  behavior: HitTestBehavior.opaque,
                ),
              ),
            ],
          ),

          // Top Progress Bars
          Positioned(
            top: 50,
            left: 16,
            right: 16,
            child: Row(
              children: List.generate(_totalPages, (index) {
                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2.0),
                    child: LinearProgressIndicator(
                      value: _getProgressValue(index),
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

          // Close Button
          Positioned(
            top: 64,
            right: 16,
            child: IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
        ],
      ),
    );
  }

  double _getProgressValue(int index) {
    if (index < _currentPage) return 1.0;
    if (index == _currentPage) return _progressController.value;
    return 0.0;
  }

  List<Color> _getBackgroundColorsForPage(int page) {
    switch (page) {
      case 0:
        return [const Color(0xFF1E1E2C), const Color(0xFF2D2A4A)]; // Night sky
      case 1:
        return [const Color(0xFF2D2A4A), const Color(0xFF6B4C7A)]; // Purple dawn
      case 2:
        return [const Color(0xFF6B4C7A), const Color(0xFFC06C84)]; // Pink sunrise
      case 3:
        return [const Color(0xFF1E1E2C), const Color(0xFF222831)]; // Deep contrast
      case 4:
        return [const Color(0xFF0F2027), const Color(0xFF203A43), const Color(0xFF2C5364)]; // Teal premium
      default:
        return [Colors.black, Colors.black87];
    }
  }

  // SLIDE 1: Intro
  Widget _buildSlide1() {
    return const Padding(
      padding: EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.auto_awesome, color: Colors.amber, size: 48),
          SizedBox(height: 24),
          Text(
            "It's been a\ncosmic journey.",
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white, height: 1.1),
          ),
          SizedBox(height: 16),
          Text(
            "Let's look back at your 2026.",
            style: TextStyle(fontSize: 20, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // SLIDE 2: Cycle Stats
  Widget _buildSlide2() {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "You tracked",
            style: TextStyle(fontSize: 24, color: Colors.white70),
          ),
          const SizedBox(height: 8),
          const Text(
            "12 Cycles",
            style: TextStyle(fontSize: 64, fontWeight: FontWeight.w900, color: Colors.white),
          ),
          const SizedBox(height: 16),
          Text(
            "Your body was in sync. Your average cycle length was exactly 28 days.",
            style: TextStyle(fontSize: 18, color: Colors.white.withOpacity(0.9), height: 1.4),
          ),
        ],
      ),
    );
  }

  // SLIDE 3: Moods & Symptoms
  Widget _buildSlide3() {
    return const Padding(
      padding: EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            "Your defining mood this year was...",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, color: Colors.white70),
          ),
          SizedBox(height: 40),
          Icon(Icons.spa, color: Colors.white, size: 80),
          SizedBox(height: 16),
          Text(
            "Calm & Grounded",
            style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white),
            textAlign: TextAlign.center,
          ),
          SizedBox(height: 24),
          Text(
            "You logged 'Calm' 42 times, proving that even through the shifts, you stayed centered.",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 18, color: Colors.white70),
          ),
        ],
      ),
    );
  }

  // SLIDE 4: Lunar Persona
  Widget _buildSlide4() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text("Your Lunar Persona", style: TextStyle(color: Colors.white70, fontSize: 20)),
          const SizedBox(height: 40),
          Container(
            padding: const EdgeInsets.all(40),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.amber.withOpacity(0.3),
                  blurRadius: 100,
                  spreadRadius: 20,
                )
              ],
            ),
            child: const Text("🌙", style: TextStyle(fontSize: 120)),
          ),
          const SizedBox(height: 40),
          const Text("Waxing Crescent", style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.white)),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "You are focused on growth. You log most consistently during your follicular phase, bringing energy and intention to new beginnings.",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
            ),
          )
        ],
      ),
    );
  }

  // SLIDE 5: Share Card
  Widget _buildSlide5() {
    return Padding(
      padding: const EdgeInsets.all(40.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.1),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: Colors.white.withOpacity(0.2)),
            ),
            child: const Column(
              children: [
                Text("OvuLyn 2026", style: TextStyle(color: Colors.white54, fontWeight: FontWeight.bold, letterSpacing: 2)),
                SizedBox(height: 24),
                Text("Waxing Crescent", style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                SizedBox(height: 8),
                Text("12 Cycles Tracked", style: TextStyle(color: Colors.amber, fontSize: 16)),
                SizedBox(height: 32),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Column(
                      children: [
                        Text("Top Mood", style: TextStyle(color: Colors.white54, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("Calm", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                    Column(
                      children: [
                        Text("Avg Cycle", style: TextStyle(color: Colors.white54, fontSize: 12)),
                        SizedBox(height: 4),
                        Text("28 Days", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
          ElevatedButton.icon(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Saved to camera roll!')));
            },
            icon: const Icon(Icons.share),
            label: const Text('Share Your Journey'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
            ),
          )
        ],
      ),
    );
  }
}
