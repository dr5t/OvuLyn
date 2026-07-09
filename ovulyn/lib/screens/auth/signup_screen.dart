import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';
import '../onboarding/username_claim_screen.dart';
import '../../core/supabase_client.dart';
import '../../theme/ovulyn_theme.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  String? _errorMessage;

  bool _agreedToTerms = false;
  bool _agreedToPrivacy = false;
  bool _agreedToHealth = false;
  bool _agreedToAI = false;

  bool get _allConsentsGiven => _agreedToTerms && _agreedToPrivacy && _agreedToHealth && _agreedToAI;

  Future<void> _continueWithEmail() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || !email.contains('@')) {
      setState(() => _errorMessage = 'Please enter a valid email address.');
      return;
    }

    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    // Simulate backend check: Does user already exist?
    await Future.delayed(const Duration(seconds: 1));
    
    // For mock purposes, let's assume 'test@ovulyn.com' already exists
    if (email == 'test@ovulyn.com') {
      setState(() {
        _isLoading = false;
        _errorMessage = 'This email is already registered. Please log in.';
      });
      return;
    }

    if (mounted) {
      setState(() => _isLoading = false);
      Navigator.pushReplacement(
        context, 
        MaterialPageRoute(builder: (_) => UsernameClaimScreen(email: email)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    
    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        leading: BackButton(color: theme.textPrimary),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Welcome',
                style: TextStyle(
                  color: theme.textPrimary,
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Create an account to begin your journey.',
                style: TextStyle(
                  color: theme.textSecondary,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 40),
              
              if (_errorMessage != null)
                Container(
                  padding: const EdgeInsets.all(12),
                  margin: const EdgeInsets.only(bottom: 24),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(_errorMessage!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                      ),
                    ],
                  ),
                ),

              // Social Logins (Mocked)
              _buildSocialButton(
                theme,
                'Continue with Google',
                Icons.g_mobiledata,
                Colors.white,
                Colors.black,
              ),
              const SizedBox(height: 12),
              _buildSocialButton(
                theme,
                'Continue with Apple',
                Icons.apple,
                Colors.black,
                Colors.white,
              ),
              
              const SizedBox(height: 24),
              Row(
                children: [
                  Expanded(child: Divider(color: theme.border)),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: Text('OR', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                  ),
                  Expanded(child: Divider(color: theme.border)),
                ],
              ),
              const SizedBox(height: 24),

              TextField(
                controller: _emailController,
                style: TextStyle(color: theme.textPrimary),
                decoration: InputDecoration(
                  labelText: 'Email Address',
                  labelStyle: TextStyle(color: theme.textSecondary),
                  prefixIcon: Icon(Icons.email_outlined, color: theme.textSecondary),
                  filled: true,
                  fillColor: theme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                    borderSide: BorderSide(color: theme.primary, width: 2),
                  ),
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 16),
              _buildConsentCheckbox(theme, 'I agree to the Terms & Conditions', _agreedToTerms, (val) => setState(() => _agreedToTerms = val!)),
              _buildConsentCheckbox(theme, 'I agree to the Privacy Policy', _agreedToPrivacy, (val) => setState(() => _agreedToPrivacy = val!)),
              _buildConsentCheckbox(theme, 'I have read the Health Disclaimer', _agreedToHealth, (val) => setState(() => _agreedToHealth = val!)),
              _buildConsentCheckbox(theme, 'I have read the AI Disclaimer', _agreedToAI, (val) => setState(() => _agreedToAI = val!)),
              const SizedBox(height: 24),
              
              SizedBox(
                height: 56,
                child: ElevatedButton(
                  onPressed: (_isLoading || !_allConsentsGiven) ? null : _continueWithEmail,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.primary,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: theme.surface,
                    disabledForegroundColor: theme.textSecondary.withOpacity(0.5),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  child: _isLoading
                      ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                      : const Text('Continue with Email', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                ),
              ),
              
              const SizedBox(height: 24),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const LoginScreen()));
                },
                child: Text.rich(
                  TextSpan(
                    text: 'Already have an account? ',
                    style: TextStyle(color: theme.textSecondary),
                    children: [
                      TextSpan(
                        text: 'Log In',
                        style: TextStyle(color: theme.primary, fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton(OvulynTheme theme, String text, IconData icon, Color bgColor, Color fgColor) {
    return SizedBox(
      height: 56,
      child: ElevatedButton.icon(
        onPressed: () {},
        icon: Icon(icon, size: 28),
        label: Text(text, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        style: ElevatedButton.styleFrom(
          backgroundColor: bgColor,
          foregroundColor: fgColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: theme.border),
          ),
        ),
      ),
    );
  }

  Widget _buildConsentCheckbox(OvulynTheme theme, String title, bool value, ValueChanged<bool?> onChanged) {
    return Row(
      children: [
        SizedBox(
          height: 32,
          width: 32,
          child: Checkbox(
            value: value,
            onChanged: onChanged,
            activeColor: theme.primary,
            side: BorderSide(color: theme.border, width: 2),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
          ),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            title,
            style: TextStyle(color: theme.textSecondary, fontSize: 13),
          ),
        ),
      ],
    );
  }
}
