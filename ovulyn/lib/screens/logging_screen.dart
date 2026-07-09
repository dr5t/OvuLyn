import 'package:flutter/material.dart';
import '../widgets/symptoms_grid.dart';
import '../widgets/mood_atmosphere.dart';
import '../core/models/mood_type.dart';

class LoggingScreen extends StatefulWidget {
  const LoggingScreen({super.key});

  @override
  State<LoggingScreen> createState() => _LoggingScreenState();
}

class _LoggingScreenState extends State<LoggingScreen> {
  MoodType _currentMood = MoodType.calm; // Default mood

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text('Log Today'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('Save', style: TextStyle(color: theme.colorScheme.primary, fontWeight: FontWeight.bold, fontSize: 16)),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Dynamic Mood Atmosphere Header
            AnimatedSwitcher(
              duration: const Duration(milliseconds: 800),
              child: MoodAtmosphere(
                key: ValueKey(_currentMood),
                mood: _currentMood,
                width: double.infinity,
                height: 200,
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Mood & Emotions', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  
                  // Custom Mood Selector
                  Wrap(
                    spacing: 12,
                    runSpacing: 12,
                    children: MoodType.values.map((mood) {
                      final isSelected = _currentMood == mood;
                      return ChoiceChip(
                        label: Text(mood.name),
                        selected: isSelected,
                        onSelected: (selected) {
                          if (selected) {
                            setState(() {
                              _currentMood = mood;
                            });
                          }
                        },
                        selectedColor: theme.colorScheme.primary.withOpacity(0.2),
                        labelStyle: TextStyle(
                          color: isSelected ? theme.colorScheme.primary : Colors.black87,
                          fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                        ),
                      );
                    }).toList(),
                  ),
                  
                  const SizedBox(height: 40),
                  
                  Text('Physical Symptoms', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  SymptomsGrid(
                    availableSymptoms: const ['Cramps', 'Headache', 'Bloating', 'Fatigue', 'Acne'],
                    onSelectionChanged: (selected) {
                      // Handle selection
                    },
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
