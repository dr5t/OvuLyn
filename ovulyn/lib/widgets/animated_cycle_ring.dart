import 'package:flutter/material.dart';

class AnimatedCycleRing extends StatefulWidget {
  final int currentDay;
  final String statusText;
  final double progress; // 0.0 to 1.0

  const AnimatedCycleRing({
    super.key,
    required this.currentDay,
    required this.statusText,
    required this.progress,
  });

  @override
  State<AnimatedCycleRing> createState() => _AnimatedCycleRingState();
}

class _AnimatedCycleRingState extends State<AnimatedCycleRing> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _glowAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _glowAnimation = Tween<double>(begin: 10.0, end: 35.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return AnimatedBuilder(
      animation: _glowAnimation,
      builder: (context, child) {
        return Container(
          width: 270,
          height: 270,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: theme.colorScheme.primary.withOpacity(0.2),
                blurRadius: _glowAnimation.value,
                spreadRadius: _glowAnimation.value / 3,
              ),
              BoxShadow(
                color: theme.colorScheme.secondary.withOpacity(0.15),
                blurRadius: _glowAnimation.value * 1.5,
                spreadRadius: _glowAnimation.value / 4,
              )
            ],
          ),
          child: child,
        );
      },
      child: Stack(
        alignment: Alignment.center,
        children: [
          // Background track
          SizedBox(
            width: 250,
            height: 250,
            child: CircularProgressIndicator(
              value: 1.0,
              strokeWidth: 20,
              color: Theme.of(context).colorScheme.primary.withOpacity(0.05),
            ),
          ),
          // Foreground progress with SweepGradient using ShaderMask
          SizedBox(
            width: 250,
            height: 250,
            child: ShaderMask(
              shaderCallback: (rect) {
                return SweepGradient(
                  colors: [
                    Theme.of(context).colorScheme.primary,
                    Theme.of(context).colorScheme.secondary,
                    Theme.of(context).colorScheme.primary,
                  ],
                  stops: const [0.0, 0.5, 1.0],
                ).createShader(rect);
              },
              child: CircularProgressIndicator(
                value: widget.progress,
                strokeWidth: 20,
                strokeCap: StrokeCap.round,
                backgroundColor: Colors.transparent,
                color: Colors.white, // Color is overridden by ShaderMask
              ),
            ),
          ),
          // Inner text content
          Container(
            width: 210,
            height: 210,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Theme.of(context).scaffoldBackgroundColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'CYCLE DAY',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    letterSpacing: 2.0,
                    color: Colors.grey,
                  ),
                ),
                Text(
                  '${widget.currentDay}',
                  style: Theme.of(context).textTheme.displayLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Theme.of(context).colorScheme.primary,
                  ),
                ),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.secondary.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    widget.statusText,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
