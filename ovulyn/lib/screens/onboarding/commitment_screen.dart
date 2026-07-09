import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import '../../widgets/lunar_seal_button.dart';
import 'legacy_reveal_screen.dart';

class CommitmentScreen extends StatefulWidget {
  final String email;
  final String username;
  // in a real app, we might also pass the auth provider token

  const CommitmentScreen({
    super.key,
    required this.email,
    required this.username,
  });

  @override
  State<CommitmentScreen> createState() => _CommitmentScreenState();
}

class _CommitmentScreenState extends State<CommitmentScreen> {
  bool _agreedToTerms = false;
  bool _agreedToPrivacy = false;
  bool _agreedToHealthDisclaimer = false;
  bool _isLoading = false;

  bool get _canSubmit => _agreedToTerms && _agreedToPrivacy && _agreedToHealthDisclaimer && !_isLoading;

  Future<void> _createAccount() async {
    setState(() => _isLoading = true);
    
    // Simulate API call to backend to finalize user creation
    // e.g. SupabaseManager.client.auth.signUp() ...
    await Future.delayed(const Duration(seconds: 2));
    
    if (mounted) {
      setState(() => _isLoading = false);
      
      // Assign Join Number (Mocked to 67 for now, would be returned from DB)
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (_) => const LegacyRevealScreen(joinNumber: 67)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    
    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: BackButton(color: theme.textPrimary),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Final Step, ${widget.username}',
                style: TextStyle(
                  color: theme.textPrimary,
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                'Please review and accept our policies to create your OvuLyn account.',
                style: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 16,
                  height: 1.5,
                ),
              ),
              const SizedBox(height: 40),
              
              // Legally Defensible Consent System
              Container(
                decoration: BoxDecoration(
                  color: theme.surfaceElevated,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: theme.border),
                ),
                child: Column(
                  children: [
                    _buildCheckboxTile(
                      theme,
                      'I have read and agree to the Terms & Conditions',
                      _agreedToTerms,
                      (val) => setState(() => _agreedToTerms = val),
                    ),
                    Divider(height: 1, color: theme.border),
                    _buildCheckboxTile(
                      theme,
                      'I have read and agree to the Privacy Policy',
                      _agreedToPrivacy,
                      (val) => setState(() => _agreedToPrivacy = val),
                    ),
                    Divider(height: 1, color: theme.border),
                    _buildCheckboxTile(
                      theme,
                      'I understand OvuLyn is not a substitute for professional medical advice',
                      _agreedToHealthDisclaimer,
                      (val) => setState(() => _agreedToHealthDisclaimer = val),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 60),
              
              if (_isLoading) ...[
                const Center(child: CircularProgressIndicator()),
                const SizedBox(height: 16),
                Center(
                  child: Text(
                    'Creating your account...',
                    style: TextStyle(color: theme.textSecondary),
                  ),
                ),
              ] else ...[
                Center(
                  child: LunarSealButton(
                    isEnabled: _canSubmit,
                    onCommitted: _createAccount,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCheckboxTile(OvulynTheme theme, String text, bool value, Function(bool) onChanged) {
    return Theme(
      data: Theme.of(context).copyWith(
        unselectedWidgetColor: theme.textSecondary,
      ),
      child: CheckboxListTile(
        title: Text(
          text, 
          style: TextStyle(
            fontSize: 14, 
            color: theme.textPrimary,
            height: 1.3,
          ),
        ),
        value: value,
        activeColor: theme.primary,
        checkColor: Colors.white,
        onChanged: (val) => onChanged(val ?? false),
        controlAffinity: ListTileControlAffinity.leading,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      ),
    );
  }
}
