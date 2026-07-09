import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'dart:math' as math;
import 'onboarding/welcome_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _mainController;
  late AnimationController _particleController;
  
  late Animation<double> _moonPhase;
  late Animation<double> _ringCompletion;
  late Animation<double> _logoFade;
  
  final List<_Particle> _particles = [];

  @override
  void initState() {
    super.initState();
    
    // Generate particles
    final random = math.Random();
    for (int i = 0; i < 20; i++) {
      _particles.add(_Particle(
        x: random.nextDouble(),
        y: random.nextDouble(),
        speed: 0.2 + random.nextDouble() * 0.5,
        size: 1.0 + random.nextDouble() * 3.0,
      ));
    }

    _particleController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();

    _mainController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 3500),
    );

    // Moon phase: 0.0 (full) to 1.0 (empty ring)
    _moonPhase = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.0, 0.4, curve: Curves.easeInOut)),
    );

    // Ring sweeps around
    _ringCompletion = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.3, 0.7, curve: Curves.easeInOut)),
    );

    // Logo fades in at the end
    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _mainController, curve: const Interval(0.7, 1.0, curve: Curves.easeIn)),
    );

    _playSequence();
  }

  Future<void> _playSequence() async {
    _mainController.forward();
    
    // Add haptic feedback at key moments
    Future.delayed(const Duration(milliseconds: 1400), () {
      HapticFeedback.lightImpact();
    });
    
    Future.delayed(const Duration(milliseconds: 2400), () {
      HapticFeedback.mediumImpact();
    });

    await Future.delayed(const Duration(milliseconds: 4000));
    
    if (mounted) {
      Navigator.pushReplacement(
        context,
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) => const WelcomeScreen(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    }
  }

  @override
  void dispose() {
    _mainController.dispose();
    _particleController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF9F6), // Very soft, warm off-white
      body: AnimatedBuilder(
        animation: Listenable.merge([_mainController, _particleController]),
        builder: (context, child) {
          return CustomPaint(
            painter: _SplashPainter(
              moonPhase: _moonPhase.value,
              ringCompletion: _ringCompletion.value,
              particles: _particles,
              particleTime: _particleController.value,
              primaryColor: const Color(0xFF7C3AED), // Soft Purple
              secondaryColor: const Color(0xFFEC4899), // Rose Pink
            ),
            child: Center(
              child: Opacity(
                opacity: _logoFade.value,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // New App Logo Image
                    Hero(
                      tag: 'app_logo',
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: const Color(0xFF7C3AED).withOpacity(0.2),
                              blurRadius: 24,
                              spreadRadius: 4,
                            )
                          ]
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: Image.asset('assets/images/ovulyn.png', width: 120, height: 120),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                    const Text(
                      'OvuLyn',
                      style: TextStyle(
                        fontSize: 42,
                        fontWeight: FontWeight.w300,
                        letterSpacing: 8.0,
                        color: Color(0xFF7C3AED),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Track your cycle. Understand your body.',
                      style: TextStyle(
                        fontSize: 14,
                        letterSpacing: 1.2,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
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

class _SplashPainter extends CustomPainter {
  final double moonPhase;
  final double ringCompletion;
  final List<_Particle> particles;
  final double particleTime;
  final Color primaryColor;
  final Color secondaryColor;

  _SplashPainter({
    required this.moonPhase,
    required this.ringCompletion,
    required this.particles,
    required this.particleTime,
    required this.primaryColor,
    required this.secondaryColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 40);
    final radius = 60.0;

    // Draw Particles
    final particlePaint = Paint()..color = primaryColor.withOpacity(0.15);
    for (var p in particles) {
      final yOffset = (p.y - particleTime * p.speed) % 1.0;
      // create a subtle sine wave sway
      final xOffset = p.x + math.sin(particleTime * math.pi * 4 * p.speed) * 0.05;
      
      canvas.drawCircle(
        Offset(xOffset * size.width, yOffset * size.height),
        p.size,
        particlePaint,
      );
    }

    // Draw Moon transforming into Ring
    if (moonPhase < 1.0) {
      // It's a filled circle that gets "eaten" away, creating a crescent, then disappearing.
      // We simulate this by drawing a solid circle, then drawing an offset background-colored circle over it.
      
      final moonPaint = Paint()
        ..color = primaryColor.withOpacity(1.0 - moonPhase)
        ..style = PaintingStyle.fill;
        
      canvas.drawCircle(center, radius, moonPaint);
      
      if (moonPhase > 0) {
        final shadowPaint = Paint()
          ..color = const Color(0xFFFAF9F6) // Background color to cut it out
          ..style = PaintingStyle.fill;
          
        // The shadow circle moves in from top right
        final offsetDistance = radius * 2 * moonPhase;
        canvas.drawCircle(center + Offset(offsetDistance, -offsetDistance), radius * 1.2, shadowPaint);
      }
    }

    // Draw Cycle Ring
    if (ringCompletion > 0) {
      final rect = Rect.fromCircle(center: center, radius: radius);
      
      // Background track (very faint)
      final trackPaint = Paint()
        ..color = primaryColor.withOpacity(0.05 * ringCompletion)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4.0;
      canvas.drawCircle(center, radius, trackPaint);

      // Glowing completed ring
      final ringPaint = Paint()
        ..shader = SweepGradient(
          colors: [primaryColor, secondaryColor, primaryColor],
          stops: const [0.0, 0.5, 1.0],
          transform: GradientRotation(-math.pi / 2),
        ).createShader(rect)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6.0
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * ringCompletion, false, ringPaint);
      
      // Add subtle glow
      final glowPaint = Paint()
        ..color = primaryColor.withOpacity(0.2 * ringCompletion)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 14.0
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8.0);
        
      canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * ringCompletion, false, glowPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _SplashPainter oldDelegate) {
    return oldDelegate.moonPhase != moonPhase ||
           oldDelegate.ringCompletion != ringCompletion ||
           oldDelegate.particleTime != particleTime;
  }
}
