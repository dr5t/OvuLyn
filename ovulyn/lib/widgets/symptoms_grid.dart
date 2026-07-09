import 'package:flutter/material.dart';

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
        return GestureDetector(
          onTap: () => _toggleSymptom(symptom),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              color: isSelected ? theme.colorScheme.primary : theme.cardColor,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: isSelected ? theme.colorScheme.primary : Colors.grey.withOpacity(0.3),
              ),
              boxShadow: isSelected 
                ? [
                    BoxShadow(
                      color: theme.colorScheme.primary.withOpacity(0.4), 
                      blurRadius: 8, 
                      offset: const Offset(0, 4)
                    )
                  ]
                : [],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  _getIconForSymptom(symptom),
                  size: 18,
                  color: isSelected ? Colors.white : theme.colorScheme.primary,
                ),
                const SizedBox(width: 8),
                Text(
                  symptom,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.black87,
                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ],
            ),
          ),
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
