import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'dart:math' as math;

class CyclePlanet extends StatefulWidget {
  final double radius;
  final int currentDay;
  final int cycleLength;

  const CyclePlanet({
    super.key,
    required this.radius,
    required this.currentDay,
    required this.cycleLength,
  });

  @override
  State<CyclePlanet> createState() => _CyclePlanetState();
}

class _CyclePlanetState extends State<CyclePlanet> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  double _rotationY = 0.0;
  double _lastRotationY = 0.0;
  
  // Animation for the target rotation based on current day
  late Animation<double> _targetRotationAnim;
  
  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
    
    // Calculate the target rotation based on the current day.
    // The globe maps 0 to 2PI for the entire cycle.
    final targetRotation = (widget.currentDay / widget.cycleLength) * 2 * math.pi;
    
    _targetRotationAnim = Tween<double>(begin: _rotationY, end: targetRotation).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic)
    )..addListener(() {
      setState(() {
        _rotationY = _targetRotationAnim.value;
      });
    });
    
    // Auto-rotate to current day on start
    _controller.forward();
  }

  @override
  void didUpdateWidget(covariant CyclePlanet oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.currentDay != widget.currentDay || oldWidget.cycleLength != widget.cycleLength) {
      final targetRotation = (widget.currentDay / widget.cycleLength) * 2 * math.pi;
      _targetRotationAnim = Tween<double>(begin: _rotationY, end: targetRotation).animate(
        CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic)
      )..addListener(() {
        setState(() {
          _rotationY = _targetRotationAnim.value;
        });
      });
      _controller.forward(from: 0.0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanStart(DragStartDetails details) {
    _controller.stop();
    _lastRotationY = _rotationY;
  }

  void _onPanUpdate(DragUpdateDetails details) {
    setState(() {
      // Sensitivity factor
      _rotationY = _lastRotationY - (details.delta.dx * 0.01);
      _lastRotationY = _rotationY;
    });
  }

  void _onPanEnd(DragEndDetails details) {
    // Snap back to current day with a spring animation
    final targetRotation = (widget.currentDay / widget.cycleLength) * 2 * math.pi;
    
    final spring = SpringDescription(
      mass: 1.0,
      stiffness: 100.0,
      damping: 10.0,
    );
    
    final simulation = SpringSimulation(spring, _rotationY, targetRotation, details.velocity.pixelsPerSecond.dx * 0.01);
    
    _controller.animateWith(simulation).then((_) {
      setState(() {
         _rotationY = targetRotation;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onPanStart: _onPanStart,
      onPanUpdate: _onPanUpdate,
      onPanEnd: _onPanEnd,
      child: Container(
        width: widget.radius * 2,
        height: widget.radius * 2,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF7C3AED).withOpacity(0.15),
              blurRadius: 30,
              spreadRadius: 10,
            ),
          ],
        ),
        child: CustomPaint(
          painter: _PlanetPainter(
            rotationY: _rotationY,
            cycleLength: widget.cycleLength,
          ),
        ),
      ),
    );
  }
}

class _PlanetPainter extends CustomPainter {
  final double rotationY;
  final int cycleLength;

  _PlanetPainter({
    required this.rotationY,
    required this.cycleLength,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;

    // 1. Draw base sphere background (dark deep space color)
    final basePaint = Paint()
      ..color = const Color(0xFF0F172A)
      ..style = PaintingStyle.fill;
    canvas.drawCircle(center, radius, basePaint);

    // 2. Draw longitudinal lines and phase regions
    // We project 3D spherical coordinates to 2D
    final int numLines = 24; // Resolution of the grid
    
    // We map days 0 -> cycleLength to angles 0 -> 2PI.
    // Menstrual: ~Days 1-5 (approx 0 to 0.4 rad)
    // Follicular: ~Days 6-13 (approx 0.4 to 1.1 rad)
    // Ovulation: ~Days 14-15 (approx 1.1 to 1.3 rad)
    // Luteal: ~Days 16-28 (approx 1.3 to 2PI)
    // We'll color the lines based on their "longitude" angle.
    
    for (int i = 0; i < numLines; i++) {
      final double longitude = (i / numLines) * 2 * math.pi;
      
      // Calculate where this longitude is after applying user rotation
      // Add PI/2 so day 0 starts at the right/front
      final double currentLon = (longitude - rotationY + math.pi/2) % (2 * math.pi);
      
      // Normalize to -PI to PI
      double normalizedLon = currentLon;
      if (normalizedLon > math.pi) normalizedLon -= 2 * math.pi;
      
      // If the line is on the back side of the planet, we fade it out heavily or don't draw it
      final double z = math.cos(normalizedLon); // 1 is front, -1 is back
      if (z < -0.2) continue; // Cull back faces for performance and cleaner look
      
      // Determine color based on original longitude position (phase)
      Color regionColor;
      final double progress = longitude / (2 * math.pi);
      if (progress < 0.2) { // Menstrual
        regionColor = const Color(0xFF1E1B4B); 
      } else if (progress < 0.45) { // Follicular
        regionColor = const Color(0xFFFCE7F3); 
      } else if (progress < 0.55) { // Ovulation
        regionColor = const Color(0xFFFDE68A);
      } else { // Luteal
        regionColor = const Color(0xFFFFEDD5);
      }

      // Draw the curve
      final Path path = Path();
      bool first = true;
      
      // Draw latitude points for this longitude curve
      for (int j = 0; j <= 20; j++) {
        final double latitude = (j / 20) * math.pi - math.pi / 2; // -PI/2 to PI/2 (poles)
        
        // 3D coordinates on sphere
        final double x3d = math.sin(normalizedLon) * math.cos(latitude);
        final double y3d = math.sin(latitude);
        // z is math.cos(normalizedLon) * math.cos(latitude)
        
        // Project to 2D
        final double x2d = center.dx + x3d * radius;
        final double y2d = center.dy + y3d * radius;
        
        if (first) {
          path.moveTo(x2d, y2d);
          first = false;
        } else {
          path.lineTo(x2d, y2d);
        }
      }
      
      final double opacity = math.max(0.0, z * 0.8); // Fade towards edges
      final linePaint = Paint()
        ..color = regionColor.withOpacity(opacity)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.0;
        
      canvas.drawPath(path, linePaint);
    }

    // 3. Draw Shading/Lighting to give 3D Volume
    // Inner shadow (edges)
    final shaderPaint = Paint()
      ..shader = RadialGradient(
        center: const Alignment(-0.3, -0.3), // Light source top left
        radius: 1.0,
        colors: [
          Colors.white.withOpacity(0.1),
          Colors.transparent,
          Colors.black.withOpacity(0.7),
        ],
        stops: const [0.0, 0.4, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    
    canvas.drawCircle(center, radius, shaderPaint);

    // 4. Draw Orbiting Indicator (Target)
    // The target is always at longitude rotationY (which maps to center front when rested)
    // We want the indicator to visually sit at the current day's location. 
    // If the user hasn't rotated, it's at the center front.
    final double targetLon = math.pi/2; // Center front in our projection
    final double targetLat = 0.0; // Equator
    
    final double x3d = math.sin(targetLon) * math.cos(targetLat);
    final double y3d = math.sin(targetLat);
    
    final double x2d = center.dx + x3d * radius;
    final double y2d = center.dy + y3d * radius;
    
    // Draw the glowing marker
    final markerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;
      
    final markerGlow = Paint()
      ..color = Colors.white.withOpacity(0.4)
      ..style = PaintingStyle.fill
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8.0);
      
    canvas.drawCircle(Offset(x2d, y2d), 12.0, markerGlow);
    canvas.drawCircle(Offset(x2d, y2d), 6.0, markerPaint);
    
    // Draw connecting ring around marker
    final markerRing = Paint()
      ..color = Colors.white.withOpacity(0.8)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0;
    canvas.drawCircle(Offset(x2d, y2d), 16.0, markerRing);
  }

  @override
  bool shouldRepaint(covariant _PlanetPainter oldDelegate) {
    return oldDelegate.rotationY != rotationY || oldDelegate.cycleLength != cycleLength;
  }
}
