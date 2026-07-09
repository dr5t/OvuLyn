import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../auth/signup_screen.dart';
import 'legal_document_viewer.dart';

class LegalConsentScreen extends StatefulWidget {
  const LegalConsentScreen({super.key});

  @override
  State<LegalConsentScreen> createState() => _LegalConsentScreenState();
}

class _LegalConsentScreenState extends State<LegalConsentScreen> {
  bool _privacyRead = false;
  bool _termsRead = false;
  bool _healthDisclaimerRead = false;
  bool _healthDataConsent = false;

  final String _mockPrivacyText = List.generate(50, (index) => "This is a paragraph of the Privacy Policy outlining how we protect and manage your data. We take your privacy very seriously.\n\n").join();
  final String _mockTermsText = List.generate(50, (index) => "These are the Terms & Conditions governing your use of OvuLyn. By using this app, you agree to these terms.\n\n").join();
  final String _mockHealthText = "Ovulyn provides informational insights only.\n\nOvulyn is not a medical device.\n\nOvulyn does not provide medical diagnosis.\n\nPredictions may not be accurate.\n\nAlways consult a qualified healthcare professional for medical concerns.\n\n" + List.generate(20, (index) => "Additional disclaimer details...\n\n").join();

  bool get _canContinue => _privacyRead && _termsRead && _healthDisclaimerRead && _healthDataConsent;

  Future<void> _openDocument(String title, String content, Function(bool) onComplete) async {
    final result = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => LegalDocumentViewer(title: title, content: content),
      ),
    );

    if (result == true) {
      onComplete(true);
    }
  }

  Future<void> _agreeAndContinue() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('has_consented_to_terms', true);

    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const SignUpScreen()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Legal & Privacy'),
        backgroundColor: Colors.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(Icons.security, size: 64, color: Colors.purpleAccent),
              const SizedBox(height: 24),
              Text(
                'Your Data. Your Rules.',
                style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Text(
                'Before continuing, please review and accept our policies. We prioritize your privacy and security above all else.',
                style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 32),
              
              _buildDocumentRow(
                "Privacy Policy", 
                _privacyRead,
                () => _openDocument("Privacy Policy", _mockPrivacyText, (val) => setState(() => _privacyRead = val)),
              ),
              _buildDocumentRow(
                "Terms & Conditions", 
                _termsRead,
                () => _openDocument("Terms & Conditions", _mockTermsText, (val) => setState(() => _termsRead = val)),
              ),
              _buildDocumentRow(
                "Health Disclaimer", 
                _healthDisclaimerRead,
                () => _openDocument("Health Disclaimer", _mockHealthText, (val) => setState(() => _healthDisclaimerRead = val)),
              ),
              
              const SizedBox(height: 24),
              
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary.withOpacity(0.05),
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 24,
                      width: 24,
                      child: Checkbox(
                        value: _healthDataConsent,
                        activeColor: theme.colorScheme.primary,
                        onChanged: (val) {
                          setState(() {
                            _healthDataConsent = val ?? false;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Text(
                        "Explicit Health Data Consent: I consent to the collection and processing of health-related information as described in the Privacy Policy.",
                        style: TextStyle(fontSize: 12, height: 1.4),
                      ),
                    ),
                  ],
                ),
              ),
              
              const Spacer(),
              
              ElevatedButton(
                onPressed: _canContinue ? _agreeAndContinue : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.infinity,
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),
                child: const Text('I Agree & Continue', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildDocumentRow(String title, bool isRead, VoidCallback onTap) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Material(
        color: theme.cardColor,
        borderRadius: BorderRadius.circular(16),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(16),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            decoration: BoxDecoration(
              border: Border.all(color: isRead ? Colors.green : Colors.grey.shade300),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Icon(
                  isRead ? Icons.check_circle : Icons.radio_button_unchecked,
                  color: isRead ? Colors.green : Colors.grey,
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                ),
                Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey.shade400),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
