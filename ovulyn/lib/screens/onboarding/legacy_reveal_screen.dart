import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/ovulyn_theme.dart';
import '../dashboard_screen.dart';

class LegacyRevealScreen extends StatefulWidget {
  final int joinNumber;

  const LegacyRevealScreen({
    super.key,
    required this.joinNumber,
  });

  @override
  State<LegacyRevealScreen> createState() => _LegacyRevealScreenState();
}

class _LegacyRevealScreenState extends State<LegacyRevealScreen> with TickerProviderStateMixin {
  late String _legacyTitle;
  late String _legacyIcon;
  
  // Animation States
  bool _showJoinNumber = false;
  bool _triggerExplosion = false;
  bool _showReveal = false;

  late AnimationController _explosionController;
  late Animation<double> _scaleAnimation;
  late Animation<double> _rotateAnimation;

  @override
  void initState() {
    super.initState();
    _determineLegacyTier();
    
    _explosionController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    );

    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _explosionController, curve: Curves.elasticOut),
    );
    
    _rotateAnimation = Tween<double>(begin: -0.5, end: 0.0).animate(
      CurvedAnimation(parent: _explosionController, curve: Curves.easeOutBack),
    );

    _startSequence();
  }

  void _determineLegacyTier() {
    if (widget.joinNumber <= 10) {
      _legacyTitle = 'Lunar Genesis';
      _legacyIcon = '👑';
    } else if (widget.joinNumber <= 100) {
      _legacyTitle = 'Celestial Hundred';
      _legacyIcon = '💎';
    } else if (widget.joinNumber <= 1000) {
      _legacyTitle = 'Cosmic Thousand';
      _legacyIcon = '🚀';
    } else {
      _legacyTitle = 'Day One';
      _legacyIcon = '🌅';
    }
  }

  Future<void> _startSequence() async {
    // 1. Show Welcome
    await Future.delayed(const Duration(seconds: 1));
    if (!mounted) return;
    setState(() => _showJoinNumber = true);
    HapticFeedback.lightImpact();

    // 2. Wait, then Trigger Explosion
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _triggerExplosion = true;
    });
    HapticFeedback.heavyImpact();
    _explosionController.forward();

    // 3. Reveal Text
    await Future.delayed(const Duration(milliseconds: 800));
    if (!mounted) return;
    setState(() => _showReveal = true);
  }

  @override
  void dispose() {
    _explosionController.dispose();
    super.dispose();
  }

  void _goToDashboard() {
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const DashboardScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: SafeArea(
        child: Stack(
          alignment: Alignment.center,
          children: [
            // The Particles / Confetti layer
            if (_triggerExplosion)
              Positioned.fill(
                child: CustomPaint(
                  painter: ExplosionPainter(
                    progress: _explosionController.value,
                    color: theme.primary,
                  ),
                ),
              ),

            // Step 1: Initial Welcome
            AnimatedOpacity(
              opacity: !_triggerExplosion ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 500),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Welcome to OvuLyn',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          color: theme.textPrimary,
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  const SizedBox(height: 40),
                  Icon(
                    Icons.nightlight_round,
                    size: 80,
                    color: theme.primary,
                  ),
                  const SizedBox(height: 40),
                  AnimatedOpacity(
                    opacity: _showJoinNumber ? 1.0 : 0.0,
                    duration: const Duration(milliseconds: 800),
                    child: Text(
                      'Join Number:\n#${widget.joinNumber}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        color: theme.secondary,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 2.0,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Step 2: The Reveal
            if (_triggerExplosion)
              AnimatedBuilder(
                animation: _explosionController,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleAnimation.value,
                    child: Transform.rotate(
                      angle: _rotateAnimation.value,
                      child: child,
                    ),
                  );
                },
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(32),
                      decoration: BoxDecoration(
                        color: theme.surfaceElevated,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: theme.glow.withValues(alpha: 0.5),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Text(
                        _legacyIcon,
                        style: const TextStyle(fontSize: 80),
                      ),
                    ),
                    const SizedBox(height: 40),
                    AnimatedOpacity(
                      opacity: _showReveal ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 800),
                      child: Column(
                        children: [
                          Text(
                            'Congratulations',
                            style: TextStyle(
                              fontSize: 18,
                              color: theme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'You are one of the',
                            style: TextStyle(
                              fontSize: 16,
                              color: theme.textSecondary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text(
                            _legacyTitle,
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                  color: theme.primary,
                                  fontWeight: FontWeight.bold,
                                  letterSpacing: 1.5,
                                ),
                          ),
                          const SizedBox(height: 40),
                          Text(
                            'This title will remain\non your profile forever.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 14,
                              color: theme.textSecondary.withValues(alpha: 0.7),
                            ),
                          ),
                          const SizedBox(height: 60),
                          ElevatedButton(
                            onPressed: _goToDashboard,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: theme.primary,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                            ),
                            child: const Text('Enter OvuLyn', style: TextStyle(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class ExplosionPainter extends CustomPainter {
  final double progress;
  final Color color;

  ExplosionPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0 || progress == 1) return; // Hide when done

    final paint = Paint()
      ..color = color.withValues(alpha: 1.0 - progress)
      ..style = PaintingStyle.fill;

    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.height * 0.6;
    
    // Draw particles expanding outward
    for (int i = 0; i < 12; i++) {
      final angle = (i * 30) * math.pi / 180;
      final distance = progress * maxRadius * (i % 2 == 0 ? 1.5 : 1.0);
      final dx = center.dx + distance * math.cos(angle);
      final dy = center.dy + distance * math.sin(angle);
      
      canvas.drawCircle(Offset(dx, dy), 4.0 * (1.0 - progress), paint);
    }
    
    // Simple ring explosion since dart:math is not imported
    final ringPaint = Paint()
      ..color = color.withValues(alpha: (1.0 - progress) * 0.3)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20.0 * (1.0 - progress);
      
    canvas.drawCircle(center, progress * maxRadius, ringPaint);
    canvas.drawCircle(center, progress * maxRadius * 0.7, ringPaint..strokeWidth = 10 * (1.0 - progress));
  }

  @override
  bool shouldRepaint(ExplosionPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
