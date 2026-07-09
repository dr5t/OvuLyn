import 'package:flutter/material.dart';
import 'dart:math' as math;
import '../core/models/mood_type.dart';

class MoodAtmosphere extends StatefulWidget {
  final MoodType mood;
  final double width;
  final double height;
  final bool animate;

  const MoodAtmosphere({
    super.key,
    required this.mood,
    required this.width,
    required this.height,
    this.animate = true,
  });

  @override
  State<MoodAtmosphere> createState() => _MoodAtmosphereState();
}

class _MoodAtmosphereState extends State<MoodAtmosphere> with TickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10), // Base loop length
    );
    if (widget.animate) {
      _controller.repeat();
    }
  }

  @override
  void didUpdateWidget(covariant MoodAtmosphere oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.animate != oldWidget.animate) {
      if (widget.animate) {
        _controller.repeat();
      } else {
        _controller.stop();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 1000),
        width: widget.width,
        height: widget.height,
        child: AnimatedBuilder(
          animation: _controller,
          builder: (context, _) {
            return CustomPaint(
              painter: _MoodPainter(
                mood: widget.mood,
                time: _controller.value,
              ),
            );
          },
        ),
      ),
    );
  }
}

class _MoodPainter extends CustomPainter {
  final MoodType mood;
  final double time;

  _MoodPainter({required this.mood, required this.time});

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(0, 0, size.width, size.height);
    
    switch (mood) {
      case MoodType.happy:
        _drawSunnySky(canvas, size, rect);
        break;
      case MoodType.calm:
        _drawAurora(canvas, size, rect);
        break;
      case MoodType.stressed:
        _drawCloudySky(canvas, size, rect);
        break;
      case MoodType.energetic:
        _drawOcean(canvas, size, rect);
        break;
    }
  }

  void _drawSunnySky(Canvas canvas, Size size, Rect rect) {
    // Warm gradient background
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF38BDF8), Color(0xFFBAE6FD)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Sun with rays
    final sunCenter = Offset(size.width * 0.8, size.height * 0.3);
    final sunPaint = Paint()
      ..shader = RadialGradient(
        colors: [const Color(0xFFFDE047), const Color(0xFFFDE047).withOpacity(0.0)],
        stops: const [0.3, 1.0],
      ).createShader(Rect.fromCircle(center: sunCenter, radius: size.width * 0.4));
    
    canvas.drawCircle(sunCenter, size.width * 0.4, sunPaint);

    // Drifting clouds
    final cloudPaint = Paint()..color = Colors.white.withOpacity(0.9);
    final driftOffset1 = (time * size.width * 0.5) % size.width;
    final driftOffset2 = ((time + 0.5) * size.width * 0.3) % size.width;

    _drawCloud(canvas, Offset(size.width - driftOffset1, size.height * 0.5), size.width * 0.15, cloudPaint);
    _drawCloud(canvas, Offset(driftOffset2, size.height * 0.7), size.width * 0.2, cloudPaint);
  }

  void _drawCloud(Canvas canvas, Offset center, double radius, Paint paint) {
    canvas.drawCircle(center, radius, paint);
    canvas.drawCircle(center + Offset(-radius * 0.8, radius * 0.2), radius * 0.7, paint);
    canvas.drawCircle(center + Offset(radius * 0.9, radius * 0.1), radius * 0.8, paint);
  }

  void _drawAurora(Canvas canvas, Size size, Rect rect) {
    // Deep night sky
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0F172A), Color(0xFF1E1B4B)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);
    
    // Draw tiny stars
    final starPaint = Paint()..color = Colors.white.withOpacity(0.6);
    final random = math.Random(42); // Deterministic stars
    for (int i = 0; i < 20; i++) {
      canvas.drawCircle(
        Offset(random.nextDouble() * size.width, random.nextDouble() * size.height * 0.6),
        0.5 + random.nextDouble(),
        starPaint,
      );
    }

    // Undulating Aurora Waves
    _drawAuroraWave(canvas, size, time, const Color(0xFF10B981).withOpacity(0.3), 0.4);
    _drawAuroraWave(canvas, size, time + 0.3, const Color(0xFF8B5CF6).withOpacity(0.2), 0.6);
  }

  void _drawAuroraWave(Canvas canvas, Size size, double t, Color color, double heightFactor) {
    final path = Path();
    path.moveTo(0, size.height);
    
    for (double i = 0; i <= size.width; i += 10) {
      final y = size.height * heightFactor + 
                math.sin((i / size.width) * math.pi * 2 + (t * math.pi * 4)) * 30 +
                math.cos((i / size.width) * math.pi * 4 - (t * math.pi * 2)) * 20;
      path.lineTo(i, y);
    }
    path.lineTo(size.width, size.height);
    path.close();

    final paint = Paint()
      ..color = color
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 20.0);
    canvas.drawPath(path, paint);
  }

  void _drawCloudySky(Canvas canvas, Size size, Rect rect) {
    // Muted grey tones
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF64748B), Color(0xFF94A3B8)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Subtle lightning flicker (random based on time)
    final flicker = math.pow(math.sin(time * math.pi * 30), 20).toDouble();
    if (flicker > 0.8) {
      final lightning = Paint()..color = Colors.white.withOpacity(0.3);
      canvas.drawRect(rect, lightning);
    }

    // Heavy dense fog/clouds
    final cloudPaint = Paint()
      ..color = const Color(0xFF475569).withOpacity(0.6)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 30.0);
      
    final xOffset = math.sin(time * math.pi * 2) * 20;
    
    canvas.drawCircle(Offset(size.width * 0.2 + xOffset, size.height * 0.4), size.width * 0.4, cloudPaint);
    canvas.drawCircle(Offset(size.width * 0.8 - xOffset, size.height * 0.6), size.width * 0.5, cloudPaint);
  }

  void _drawOcean(Canvas canvas, Size size, Rect rect) {
    // Turquoise sky/water base
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        colors: [Color(0xFF0EA5E9), Color(0xFF0369A1)],
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
      ).createShader(rect);
    canvas.drawRect(rect, bgPaint);

    // Overlapping sine waves
    _drawOceanWave(canvas, size, time, const Color(0xFF38BDF8).withOpacity(0.6), 0.5);
    _drawOceanWave(canvas, size, time + 0.5, const Color(0xFF0284C7).withOpacity(0.8), 0.65);
    
    // Sparkles
    final sparklePaint = Paint()..color = Colors.white.withOpacity(math.sin(time * math.pi * 8).abs() * 0.6);
    canvas.drawCircle(Offset(size.width * 0.3, size.height * 0.6), 2, sparklePaint);
    canvas.drawCircle(Offset(size.width * 0.7, size.height * 0.7), 1.5, sparklePaint);
  }
  
  void _drawOceanWave(Canvas canvas, Size size, double t, Color color, double heightFactor) {
    final path = Path();
    path.moveTo(0, size.height);
    
    for (double i = 0; i <= size.width; i += 5) {
      // Faster rolling wave math
      final y = size.height * heightFactor + 
                math.sin((i / size.width) * math.pi * 4 - (t * math.pi * 6)) * 15;
      path.lineTo(i, y);
    }
    path.lineTo(size.width, size.height);
    path.close();

    final paint = Paint()..color = color;
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _MoodPainter oldDelegate) {
    return oldDelegate.time != time || oldDelegate.mood != mood;
  }
}
