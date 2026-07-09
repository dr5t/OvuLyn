import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import '../theme/ovulyn_theme.dart';

class LunarSealButton extends StatefulWidget {
  final bool isEnabled;
  final VoidCallback onCommitted;

  const LunarSealButton({
    super.key,
    required this.isEnabled,
    required this.onCommitted,
  });

  @override
  State<LunarSealButton> createState() => _LunarSealButtonState();
}

class _LunarSealButtonState extends State<LunarSealButton> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  bool _isCommitted = false;
  
  // Track haptic milestones to prevent spamming
  double _lastHapticValue = 0.0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    _controller.addListener(() {
      setState(() {}); // Rebuild UI to update visual fill

      // Haptics at 25%, 50%, 75%
      if (_controller.value - _lastHapticValue >= 0.25 && _controller.value < 1.0) {
        _lastHapticValue = _controller.value;
        HapticFeedback.selectionClick();
      }

      if (_controller.value == 1.0 && !_isCommitted) {
        _isCommitted = true;
        HapticFeedback.heavyImpact();
        widget.onCommitted();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onPanDown(_) {
    if (!widget.isEnabled || _isCommitted) return;
    _lastHapticValue = 0.0;
    _controller.forward();
    HapticFeedback.lightImpact();
  }

  void _onPanCancel() {
    if (!widget.isEnabled || _isCommitted) return;
    _controller.reverse();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    final progress = _controller.value;
    
    // Scale slightly down when pressed
    final scale = 1.0 - (progress * 0.05);

    return Opacity(
      opacity: widget.isEnabled ? 1.0 : 0.4,
      child: GestureDetector(
        onPanDown: _onPanDown,
        onPanEnd: (_) => _onPanCancel(),
        onPanCancel: _onPanCancel,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          transformAlignment: Alignment.center,
          transform: Matrix4.identity()..scale(scale),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!_isCommitted) ...[
                Text(
                  'Place your thumb\non the lunar seal\nfor 3 seconds to begin',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: theme.textSecondary,
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              
              // The Seal
              Container(
                width: 100,
                height: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.surfaceElevated,
                  border: Border.all(
                    color: _isCommitted 
                        ? theme.primary 
                        : theme.border.withValues(alpha: progress * 0.5),
                    width: 2,
                  ),
                  boxShadow: [
                    if (progress > 0)
                      BoxShadow(
                        color: theme.glow.withValues(alpha: progress * 0.6),
                        blurRadius: 20 * progress,
                        spreadRadius: 5 * progress,
                      ),
                  ],
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Empty Moon
                    Icon(
                      Icons.nightlight_outlined,
                      size: 40,
                      color: theme.textSecondary.withValues(alpha: 0.5),
                    ),
                    
                    // Filling Glowing Moon
                    ClipRect(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        heightFactor: progress,
                        child: Icon(
                          Icons.nightlight_round,
                          size: 40,
                          color: theme.primary,
                        ),
                      ),
                    ),
                    
                    // Particles (Simulated with simple dots that appear based on progress)
                    if (progress > 0.3)
                      Positioned(top: 20, left: 20, child: _buildParticle(progress, theme.primary)),
                    if (progress > 0.6)
                      Positioned(bottom: 20, right: 20, child: _buildParticle(progress, theme.primary)),
                    if (progress > 0.8)
                      Positioned(top: 30, right: 20, child: _buildParticle(progress, theme.primary)),
                  ],
                ),
              ),

              const SizedBox(height: 24),
              
              // "C O M M I T T E D" Text
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _isCommitted
                    ? Column(
                        key: const ValueKey('committed'),
                        children: [
                          Text(
                            'C O M M I T T E D',
                            style: GoogleFonts.dotGothic16(
                              color: theme.primary,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 4.0,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Welcome to OvuLyn.',
                            style: TextStyle(
                              color: theme.textPrimary,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      )
                    : SizedBox(
                        key: const ValueKey('holding'),
                        height: 28, // Maintain height
                        child: progress > 0
                            ? Text(
                                '${(progress * 100).toInt()}%',
                                style: GoogleFonts.dotGothic16(
                                  color: theme.primary,
                                  fontSize: 18,
                                  letterSpacing: 2.0,
                                ),
                              )
                            : const SizedBox.shrink(),
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildParticle(double progress, Color color) {
    return Container(
      width: 4,
      height: 4,
      decoration: BoxDecoration(
        color: color.withValues(alpha: progress),
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
            color: color.withValues(alpha: progress),
            blurRadius: 4,
            spreadRadius: 2,
          ),
        ],
      ),
    );
  }
}
