import 'package:flutter/material.dart';
import 'dart:math' as math;

class CycleRing extends StatefulWidget {
  final double radius;
  final int currentDay;
  final int cycleLength;
  final String phaseName;
  final Color phaseColor;
  final String statusText;

  const CycleRing({
    super.key,
    required this.radius,
    required this.currentDay,
    required this.cycleLength,
    required this.phaseName,
    required this.phaseColor,
    required this.statusText,
  });

  @override
  State<CycleRing> createState() => _CycleRingState();
}

class _CycleRingState extends State<CycleRing> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    );

    _animation = Tween<double>(
      begin: 0.0,
      end: widget.currentDay / widget.cycleLength,
    ).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
    );

    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CycleRing oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentDay != widget.currentDay || oldWidget.cycleLength != widget.cycleLength) {
      _animation = Tween<double>(
        begin: _animation.value,
        end: widget.currentDay / widget.cycleLength,
      ).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic),
      );
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return SizedBox(
      width: widget.radius * 2,
      height: widget.radius * 2,
      child: Stack(
        alignment: Alignment.center,
        children: [
          // ── Animated Progress Ring ──
          AnimatedBuilder(
            animation: _animation,
            builder: (context, child) {
              return CustomPaint(
                size: Size(widget.radius * 2, widget.radius * 2),
                painter: _CycleRingPainter(
                  progress: _animation.value,
                  color: widget.phaseColor,
                  isDark: isDark,
                ),
              );
            },
          ),

          // ── Center Content ──
          Container(
            width: widget.radius * 1.6,
            height: widget.radius * 1.6,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xFF161422) : Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: widget.phaseColor.withOpacity(isDark ? 0.08 : 0.05),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
              border: Border.all(
                color: isDark ? Colors.white.withOpacity(0.04) : Colors.grey.shade100,
                width: 1,
              ),
            ),
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  widget.phaseName.toUpperCase(),
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: widget.phaseColor,
                    letterSpacing: 1.5,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 6),
                Text(
                  'Day ${widget.currentDay}',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white : const Color(0xFF1D1A24),
                    letterSpacing: -1,
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 4),
                Text(
                  widget.statusText,
                  style: TextStyle(
                    fontSize: 12,
                    color: isDark ? Colors.white54 : Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CycleRingPainter extends CustomPainter {
  final double progress;
  final Color color;
  final bool isDark;

  _CycleRingPainter({
    required this.progress,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final strokeWidth = 14.0;
    final radius = (size.width - strokeWidth) / 2;

    // 1. Draw Ring Background (Track)
    final trackPaint = Paint()
      ..color = isDark ? Colors.white.withOpacity(0.05) : const Color(0xFFEADDFF).withOpacity(0.4)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;

    canvas.drawCircle(center, radius, trackPaint);

    // 2. Draw Progress Ring Arc
    // The cycle starts at -90 degrees (top center) and sweeps clockwise
    final startAngle = -math.pi / 2;
    final sweepAngle = progress * 2 * math.pi;

    if (sweepAngle > 0) {
      final progressPaint = Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = strokeWidth
        ..strokeCap = StrokeCap.round;

      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
        progressPaint,
      );

      // 3. Draw Active Indicator Dot at the end of the sweep
      final endAngle = startAngle + sweepAngle;
      final dotX = center.dx + radius * math.cos(endAngle);
      final dotY = center.dy + radius * math.sin(endAngle);

      final dotPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.fill;

      final shadowPaint = Paint()
        ..color = Colors.black.withOpacity(0.15)
        ..style = PaintingStyle.fill
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 4.0);

      // Subtle drop shadow for the dot
      canvas.drawCircle(Offset(dotX, dotY + 1), 6.5, shadowPaint);
      canvas.drawCircle(Offset(dotX, dotY), 6.5, dotPaint);

      // Inner core color dot
      final innerDotPaint = Paint()
        ..color = color
        ..style = PaintingStyle.fill;
      canvas.drawCircle(Offset(dotX, dotY), 3.0, innerDotPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _CycleRingPainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.color != color ||
        oldDelegate.isDark != isDark;
  }
}
