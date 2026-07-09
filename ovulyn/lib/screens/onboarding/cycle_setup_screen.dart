import 'package:flutter/material.dart';
import '../main_screen.dart';

class CycleSetupScreen extends StatefulWidget {
  const CycleSetupScreen({super.key});

  @override
  State<CycleSetupScreen> createState() => _CycleSetupScreenState();
}

class _CycleSetupScreenState extends State<CycleSetupScreen> {
  int _cycleLength = 28;
  int _periodLength = 5;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'About your cycle',
                style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                'Help us understand your typical menstrual cycle.',
                style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey),
              ),
              const SizedBox(height: 48),
              
              Text('Average Cycle Length', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => setState(() { if (_cycleLength > 15) _cycleLength--; }),
                    icon: Icon(Icons.remove_circle_outline, color: theme.colorScheme.primary, size: 32),
                  ),
                  Text('$_cycleLength days', style: theme.textTheme.headlineMedium),
                  IconButton(
                    onPressed: () => setState(() { if (_cycleLength < 60) _cycleLength++; }),
                    icon: Icon(Icons.add_circle_outline, color: theme.colorScheme.primary, size: 32),
                  ),
                ],
              ),
              
              const SizedBox(height: 48),
              
              Text('Average Period Length', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () => setState(() { if (_periodLength > 1) _periodLength--; }),
                    icon: Icon(Icons.remove_circle_outline, color: theme.colorScheme.secondary, size: 32),
                  ),
                  Text('$_periodLength days', style: theme.textTheme.headlineMedium),
                  IconButton(
                    onPressed: () => setState(() { if (_periodLength < 14) _periodLength++; }),
                    icon: Icon(Icons.add_circle_outline, color: theme.colorScheme.secondary, size: 32),
                  ),
                ],
              ),
              
              const Spacer(),
              ElevatedButton(
                onPressed: () {
                  // Finish onboarding and go to MainScreen
                  Navigator.pushAndRemoveUntil(
                    context, 
                    MaterialPageRoute(builder: (_) => const MainScreen()), 
                    (route) => false
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                child: const Text('Complete Setup', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
