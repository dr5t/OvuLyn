import 'package:flutter/material.dart';
import '../widgets/symptoms_grid.dart';

class LoggingScreen extends StatelessWidget {
  const LoggingScreen({super.key});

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
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Physical Symptoms', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SymptomsGrid(
              availableSymptoms: const ['Cramps', 'Headache', 'Bloating', 'Fatigue', 'Acne'],
              onSelectionChanged: (selected) {
                // Handle selection
              },
            ),
            
            const SizedBox(height: 40),
            
            Text('Mood & Emotions', style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            SymptomsGrid(
              availableSymptoms: const ['Happy', 'Anxious', 'Irritable', 'Calm', 'Sad'],
              onSelectionChanged: (selected) {
                // Handle selection
              },
            ),
          ],
        ),
      ),
    );
  }
}
