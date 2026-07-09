import 'package:flutter/material.dart';
import 'legal_consent_screen.dart';

class AgeVerificationScreen extends StatefulWidget {
  const AgeVerificationScreen({super.key});

  @override
  State<AgeVerificationScreen> createState() => _AgeVerificationScreenState();
}

class _AgeVerificationScreenState extends State<AgeVerificationScreen> {
  final TextEditingController _ageController = TextEditingController();
  bool _isError = false;

  void _verifyAge() {
    final ageText = _ageController.text.trim();
    if (ageText.isEmpty) return;

    final age = int.tryParse(ageText);
    if (age == null) return;

    if (age < 13) {
      setState(() {
        _isError = true;
      });
    } else {
      setState(() {
        _isError = false;
      });
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LegalConsentScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Age Verification'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 32),
              const Icon(Icons.cake, size: 64, color: Colors.purpleAccent),
              const SizedBox(height: 24),
              Text(
                'How old are you?',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'To protect your privacy and comply with regulations, we need to verify your age before you can use OvuLyn.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 48),
              
              TextField(
                controller: _ageController,
                keyboardType: TextInputType.number,
                textAlign: TextAlign.center,
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                decoration: InputDecoration(
                  hintText: 'e.g. 25',
                  errorText: _isError ? 'You must be at least 13 years old to use OvuLyn.' : null,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  filled: true,
                  fillColor: theme.cardColor,
                ),
                onSubmitted: (_) => _verifyAge(),
              ),
              
              const Spacer(),
              
              ElevatedButton(
                onPressed: _verifyAge,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.infinity,
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('Continue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
