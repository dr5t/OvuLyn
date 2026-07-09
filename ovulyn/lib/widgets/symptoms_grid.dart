import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class _SymptomChip extends StatefulWidget {
  final String symptom;
  final bool isSelected;
  final IconData icon;
  final VoidCallback onTap;

  const _SymptomChip({
    required this.symptom,
    required this.isSelected,
    required this.icon,
    required this.onTap,
  });

  @override
  State<_SymptomChip> createState() => _SymptomChipState();
}

class _SymptomChipState extends State<_SymptomChip> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 150),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 1.1).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void didUpdateWidget(covariant _SymptomChip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.isSelected && !oldWidget.isSelected) {
      _controller.forward().then((_) => _controller.reverse());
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
    
    return GestureDetector(
      onTap: () {
        HapticFeedback.lightImpact(); // Tiny vibration
        widget.onTap();
      },
      child: ScaleTransition(
        scale: _scaleAnimation,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOutCubic,
          padding: EdgeInsets.symmetric(
            horizontal: widget.isSelected ? 20 : 16, // Card expands horizontally
            vertical: widget.isSelected ? 14 : 12,   // Card expands vertically
          ),
          decoration: BoxDecoration(
            gradient: widget.isSelected 
                ? LinearGradient(
                    colors: [theme.colorScheme.primary, const Color(0xFFD946EF)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  )
                : null,
            color: widget.isSelected ? null : theme.cardColor,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: widget.isSelected ? Colors.transparent : Colors.grey.withOpacity(0.3),
            ),
            boxShadow: widget.isSelected 
              ? [
                  BoxShadow(
                    color: theme.colorScheme.primary.withOpacity(0.4), 
                    blurRadius: 12, 
                    offset: const Offset(0, 6)
                  )
                ]
              : [],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                transitionBuilder: (child, animation) => ScaleTransition(scale: animation, child: child),
                child: Icon(
                  widget.icon,
                  key: ValueKey<bool>(widget.isSelected),
                  size: widget.isSelected ? 22 : 18, // Icon animates larger
                  color: widget.isSelected ? Colors.white : theme.colorScheme.primary,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                widget.symptom,
                style: TextStyle(
                  color: widget.isSelected ? Colors.white : Colors.black87,
                  fontWeight: widget.isSelected ? FontWeight.bold : FontWeight.normal,
                  fontSize: widget.isSelected ? 15 : 14, // Text slightly larger
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SymptomsGrid extends StatefulWidget {
  final List<String> availableSymptoms;
  final Function(List<String>) onSelectionChanged;

  const SymptomsGrid({
    super.key,
    required this.availableSymptoms,
    required this.onSelectionChanged,
  });

  @override
  State<SymptomsGrid> createState() => _SymptomsGridState();
}

class _SymptomsGridState extends State<SymptomsGrid> {
  final Set<String> _selectedSymptoms = {};

  void _toggleSymptom(String symptom) {
    setState(() {
      if (_selectedSymptoms.contains(symptom)) {
        _selectedSymptoms.remove(symptom);
      } else {
        _selectedSymptoms.add(symptom);
      }
      widget.onSelectionChanged(_selectedSymptoms.toList());
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Wrap(
      spacing: 12.0,
      runSpacing: 12.0,
      children: widget.availableSymptoms.map((symptom) {
        final isSelected = _selectedSymptoms.contains(symptom);
        return _SymptomChip(
          symptom: symptom,
          isSelected: isSelected,
          icon: _getIconForSymptom(symptom),
          onTap: () => _toggleSymptom(symptom),
        );
      }).toList(),
    );
  }

  IconData _getIconForSymptom(String symptom) {
    switch (symptom.toLowerCase()) {
      case 'cramps': return Icons.bolt;
      case 'headache': return Icons.sentiment_dissatisfied;
      case 'bloating': return Icons.air;
      case 'fatigue': return Icons.battery_0_bar;
      case 'acne': return Icons.face_retouching_natural;
      case 'happy': return Icons.sentiment_very_satisfied;
      case 'anxious': return Icons.mood_bad;
      default: return Icons.healing;
    }
  }
}
