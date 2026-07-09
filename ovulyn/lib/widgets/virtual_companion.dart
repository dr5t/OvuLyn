import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../core/models/companion_models.dart';

class VirtualCompanion extends StatefulWidget {
  final CompanionType type;
  final CompanionState state;
  final double size;

  const VirtualCompanion({
    super.key,
    required this.type,
    this.state = CompanionState.idle,
    this.size = 60.0,
  });

  @override
  State<VirtualCompanion> createState() => _VirtualCompanionState();
}

class _VirtualCompanionState extends State<VirtualCompanion> with TickerProviderStateMixin {
  late AnimationController _breathingController;
  late AnimationController _eyeController;
  late AnimationController _celebrationController;

  @override
  void initState() {
    super.initState();
    
    // Slow breathing/bobbing animation
    _breathingController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);

    // Occasional blinking animation
    _eyeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _triggerRandomBlink();

    // Celebration particles/spin
    _celebrationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    
    if (widget.state == CompanionState.celebrating) {
      _celebrationController.repeat();
    }
  }

  void _triggerRandomBlink() async {
    while (mounted) {
      await Future.delayed(Duration(milliseconds: 2000 + math.Random().nextInt(4000)));
      if (!mounted) break;
      await _eyeController.forward();
      await _eyeController.reverse();
    }
  }

  @override
  void didUpdateWidget(covariant VirtualCompanion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.state != oldWidget.state) {
      if (widget.state == CompanionState.celebrating) {
        _celebrationController.repeat();
      } else {
        _celebrationController.stop();
        _celebrationController.reset();
      }
      
      if (widget.state == CompanionState.happy) {
        _breathingController.duration = const Duration(milliseconds: 1000);
        _breathingController.repeat(reverse: true);
      } else if (widget.state == CompanionState.comforting) {
        _breathingController.duration = const Duration(milliseconds: 3000);
        _breathingController.repeat(reverse: true);
      } else {
        _breathingController.duration = const Duration(milliseconds: 2000);
        _breathingController.repeat(reverse: true);
      }
    }
  }

  @override
  void dispose() {
    _breathingController.dispose();
    _eyeController.dispose();
    _celebrationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: Listenable.merge([_breathingController, _eyeController, _celebrationController]),
      builder: (context, child) {
        final bobOffset = math.sin(_breathingController.value * math.pi) * 8.0;
        
        return Transform.translate(
          offset: Offset(0, -bobOffset),
          child: SizedBox(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: _CompanionPainter(
                type: widget.type,
                cState: widget.state,
                breath: _breathingController.value,
                blink: _eyeController.value,
                celebration: _celebrationController.value,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CompanionPainter extends CustomPainter {
  final CompanionType type;
  final CompanionState cState;
  final double breath;
  final double blink;
  final double celebration;

  _CompanionPainter({
    required this.type,
    required this.cState,
    required this.breath,
    required this.blink,
    required this.celebration,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2.5 + (breath * 2.0); // Slight expansion on breath

    switch (type) {
      case CompanionType.luna:
        _drawLuna(canvas, center, radius);
        break;
      case CompanionType.flicker:
        _drawFlicker(canvas, center, radius);
        break;
      case CompanionType.sol:
        _drawSol(canvas, center, radius);
        break;
      case CompanionType.oliver:
        _drawOliver(canvas, center, radius);
        break;
    }
    
    _drawEyesAndMouth(canvas, center, radius, size);
    
    if (cState == CompanionState.celebrating) {
      _drawCelebration(canvas, center, size);
    }
  }
  
  void _drawLuna(Canvas canvas, Offset center, double radius) {
    // Soft Moon Spirit
    final paint = Paint()
      ..color = const Color(0xFFE0E7FF).withOpacity(0.9)
      ..style = PaintingStyle.fill;
      
    final glow = Paint()
      ..color = const Color(0xFF818CF8).withOpacity(0.4)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 12.0);
      
    canvas.drawCircle(center, radius, glow);
    canvas.drawCircle(center, radius, paint);
  }

  void _drawFlicker(Canvas canvas, Offset center, double radius) {
    // Energetic Firefly (slightly smaller, brighter glow)
    final r = radius * 0.8;
    final paint = Paint()
      ..color = const Color(0xFFFEF08A).withOpacity(0.9)
      ..style = PaintingStyle.fill;
      
    final glow = Paint()
      ..color = const Color(0xFFFDE047).withOpacity(0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 16.0);
      
    // Wings
    final wingPaint = Paint()..color = Colors.white.withOpacity(0.6);
    final wingOffset = math.sin(breath * math.pi * 8) * 4; // Fast flutter
    
    canvas.drawOval(Rect.fromCenter(center: center + Offset(-r, -r + wingOffset), width: r, height: r*1.5), wingPaint);
    canvas.drawOval(Rect.fromCenter(center: center + Offset(r, -r + wingOffset), width: r, height: r*1.5), wingPaint);
      
    canvas.drawCircle(center, r, glow);
    canvas.drawCircle(center, r, paint);
  }

  void _drawSol(Canvas canvas, Offset center, double radius) {
    // Golden Sun Orb
    final paint = Paint()
      ..color = const Color(0xFFFBBF24)
      ..style = PaintingStyle.fill;
      
    final glow = Paint()
      ..color = const Color(0xFFF59E0B).withOpacity(0.5 + breath * 0.2) // Pulses
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20.0);
      
    canvas.drawCircle(center, radius, glow);
    canvas.drawCircle(center, radius, paint);
  }

  void _drawOliver(Canvas canvas, Offset center, double radius) {
    // Minimalist Owl
    final paint = Paint()
      ..color = const Color(0xFF64748B) // Slate
      ..style = PaintingStyle.fill;
      
    // Body (slightly pill shaped)
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(center: center, width: radius * 2, height: radius * 2.2), 
        Radius.circular(radius)
      ), 
      paint
    );
    
    // Ears
    final path = Path()
      ..moveTo(center.dx - radius, center.dy - radius * 0.5)
      ..lineTo(center.dx - radius * 0.5, center.dy - radius * 1.2)
      ..lineTo(center.dx, center.dy - radius * 0.8)
      ..lineTo(center.dx + radius * 0.5, center.dy - radius * 1.2)
      ..lineTo(center.dx + radius, center.dy - radius * 0.5)
      ..close();
    canvas.drawPath(path, paint);
  }
  
  void _drawEyesAndMouth(Canvas canvas, Offset center, double radius, Size size) {
    final eyePaint = Paint()
      ..color = (type == CompanionType.oliver || type == CompanionType.sol) 
          ? Colors.white 
          : const Color(0xFF1E1B4B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.5
      ..strokeCap = StrokeCap.round;
      
    final eyeOffset = radius * 0.35;
    final eyeY = center.dy - radius * 0.1;
    
    // Blinking logic (height scales down)
    final eyeHeight = 4.0 * (1.0 - blink);
    
    if (cState == CompanionState.happy || cState == CompanionState.celebrating) {
      // Happy eyes ^^
      final pathL = Path()..moveTo(center.dx - eyeOffset - 4, eyeY)..quadraticBezierTo(center.dx - eyeOffset, eyeY - 4, center.dx - eyeOffset + 4, eyeY);
      final pathR = Path()..moveTo(center.dx + eyeOffset - 4, eyeY)..quadraticBezierTo(center.dx + eyeOffset, eyeY - 4, center.dx + eyeOffset + 4, eyeY);
      canvas.drawPath(pathL, eyePaint);
      canvas.drawPath(pathR, eyePaint);
    } else if (cState == CompanionState.comforting) {
      // Gentle/Concerned eyes
      final pathL = Path()..moveTo(center.dx - eyeOffset - 4, eyeY)..lineTo(center.dx - eyeOffset + 4, eyeY - 2);
      final pathR = Path()..moveTo(center.dx + eyeOffset - 4, eyeY - 2)..lineTo(center.dx + eyeOffset + 4, eyeY);
      canvas.drawPath(pathL, eyePaint);
      canvas.drawPath(pathR, eyePaint);
    } else {
      // Normal idle eyes (lines or dots)
      if (blink > 0.8) { // Closed
        canvas.drawLine(Offset(center.dx - eyeOffset - 3, eyeY), Offset(center.dx - eyeOffset + 3, eyeY), eyePaint);
        canvas.drawLine(Offset(center.dx + eyeOffset - 3, eyeY), Offset(center.dx + eyeOffset + 3, eyeY), eyePaint);
      } else {
        eyePaint.style = PaintingStyle.fill;
        canvas.drawOval(Rect.fromCenter(center: Offset(center.dx - eyeOffset, eyeY), width: 4, height: eyeHeight * 2), eyePaint);
        canvas.drawOval(Rect.fromCenter(center: Offset(center.dx + eyeOffset, eyeY), width: 4, height: eyeHeight * 2), eyePaint);
      }
    }
  }

  void _drawCelebration(Canvas canvas, Offset center, Size size) {
    final paint = Paint()
      ..color = Colors.amber
      ..style = PaintingStyle.fill;
      
    // Draw 3 orbiting stars
    for(int i = 0; i < 3; i++) {
      final angle = (celebration * math.pi * 2) + (i * math.pi * 2 / 3);
      final distance = size.width / 1.5;
      final x = center.dx + math.cos(angle) * distance;
      final y = center.dy + math.sin(angle) * distance;
      canvas.drawCircle(Offset(x, y), 3.0, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _CompanionPainter oldDelegate) {
    return true; // Simple approach for continuous animation
  }
}
