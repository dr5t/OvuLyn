import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../core/models/cycle_phase.dart';

class DynamicCycleBackground extends StatefulWidget {
  final Widget child;
  final CyclePhase currentPhase;

  const DynamicCycleBackground({
    super.key,
    required this.child,
    required this.currentPhase,
  });

  @override
  State<DynamicCycleBackground> createState() => _DynamicCycleBackgroundState();
}

class _DynamicCycleBackgroundState extends State<DynamicCycleBackground> with TickerProviderStateMixin {
  late AnimationController _animationController;
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 15),
    )..repeat();

    _initializeParticles();
  }

  void _initializeParticles() {
    final random = math.Random();
    _particles.clear();
    for (int i = 0; i < 30; i++) {
      _particles.add(_Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        speed: 0.1 + random.nextDouble() * 0.5,
        size: 1.0 + random.nextDouble() * 4.0,
      ));
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  List<Color> _getGradientColors(CyclePhase phase) {
    switch (phase) {
      case CyclePhase.menstrual:
        return [const Color(0xFF3B0764), const Color(0xFF1E1B4B)]; // Dark Purple
      case CyclePhase.follicular:
        return [const Color(0xFFF3E8FF), const Color(0xFFFCE7F3)]; // Bright Pastel
      case CyclePhase.ovulation:
        return [const Color(0xFFFEF3C7), const Color(0xFFFDE68A)]; // Golden Glow
      case CyclePhase.luteal:
        return [const Color(0xFFFFEDD5), const Color(0xFFFBCFE8)]; // Warm Sunset
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // 1. Animated Gradient Background
        AnimatedContainer(
          duration: const Duration(milliseconds: 1500),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: _getGradientColors(widget.currentPhase),
            ),
          ),
        ),
        
        // 2. Custom Painted Atmosphere
        AnimatedBuilder(
          animation: _animationController,
          builder: (context, _) {
            return CustomPaint(
              size: Size.infinite,
              painter: _AtmospherePainter(
                phase: widget.currentPhase,
                time: _animationController.value,
                particles: _particles,
              ),
            );
          },
        ),
        
        // 3. The actual app content
        widget.child,
      ],
    );
  }
}

class _Particle {
  final double x;
  final double y;
  final double speed;
  final double size;

  _Particle({required this.x, required this.y, required this.speed, required this.size});
}

class _AtmospherePainter extends CustomPainter {
  final CyclePhase phase;
  final double time;
  final List<_Particle> particles;

  _AtmospherePainter({
    required this.phase,
    required this.time,
    required this.particles,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (phase == CyclePhase.follicular) {
      // Energetic floating particles
      final paint = Paint()..color = Colors.white.withOpacity(0.4);
      for (var p in particles) {
        final yOffset = (p.y - time * p.speed) % 1.0;
        final xOffset = p.x + math.sin(time * math.pi * 6 * p.speed) * 0.05;
        canvas.drawCircle(Offset(xOffset * size.width, yOffset * size.height), p.size, paint);
      }
    } 
    else if (phase == CyclePhase.menstrual) {
      // Slow downward flow lines
      final paint = Paint()
        ..color = Colors.white.withOpacity(0.03)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
      for (int i = 0; i < 5; i++) {
        final yOffset = ((time + (i * 0.2)) % 1.0) * size.height;
        canvas.drawLine(
          Offset(size.width * 0.2 * i, yOffset - 100),
          Offset(size.width * 0.2 * (i + 1), yOffset + 100),
          paint,
        );
      }
    }
    else if (phase == CyclePhase.ovulation) {
      // Blooming light (expanding radial gradient)
      final center = Offset(size.width / 2, size.height * 0.3);
      final radius = size.width * 0.8 + (math.sin(time * math.pi * 2) * 50);
      
      final paint = Paint()
        ..shader = RadialGradient(
          colors: [Colors.white.withOpacity(0.3), Colors.transparent],
        ).createShader(Rect.fromCircle(center: center, radius: radius));
        
      canvas.drawCircle(center, radius, paint);
    }
    else if (phase == CyclePhase.luteal) {
      // Warm breathing pulse (full screen overlay fading in and out)
      final opacity = (math.sin(time * math.pi * 4) + 1) / 2 * 0.15; // 0.0 to 0.15
      final paint = Paint()..color = const Color(0xFFF43F5E).withOpacity(opacity); // Rose
      canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
    }
  }

  @override
  bool shouldRepaint(covariant _AtmospherePainter oldDelegate) {
    return oldDelegate.time != time || oldDelegate.phase != phase;
  }
}
