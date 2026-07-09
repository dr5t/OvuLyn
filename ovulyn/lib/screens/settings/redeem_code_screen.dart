import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/ovulyn_theme.dart';

class RedeemCodeScreen extends StatefulWidget {
  const RedeemCodeScreen({super.key});

  @override
  State<RedeemCodeScreen> createState() => _RedeemCodeScreenState();
}

class _RedeemCodeScreenState extends State<RedeemCodeScreen> with SingleTickerProviderStateMixin {
  final TextEditingController _codeController = TextEditingController();
  bool _isRedeeming = false;
  String _errorMessage = '';
  String _successMessage = '';
  
  late AnimationController _animController;
  late Animation<double> _scaleAnimation;
  
  // A mock list of already redeemed codes to simulate backend rejection
  static final Set<String> _redeemedCodes = {};

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _scaleAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.elasticOut),
    );
  }

  @override
  void dispose() {
    _codeController.dispose();
    _animController.dispose();
    super.dispose();
  }

  Future<void> _redeemCode() async {
    final code = _codeController.text.trim().toUpperCase();
    
    if (code.isEmpty) {
      setState(() => _errorMessage = 'Please enter a code');
      return;
    }
    
    // Reset states
    setState(() {
      _isRedeeming = true;
      _errorMessage = '';
      _successMessage = '';
    });
    
    // Simulate backend network delay
    await Future.delayed(const Duration(milliseconds: 1500));
    if (!mounted) return;
    
    // Simulate basic validations
    if (!code.startsWith('OVU-') || code.length < 8) {
      setState(() {
        _isRedeeming = false;
        _errorMessage = 'Invalid code format. Example: OVU-XXXX-XXXX';
      });
      HapticFeedback.vibrate();
      return;
    }
    
    if (_redeemedCodes.contains(code)) {
      setState(() {
        _isRedeeming = false;
        _errorMessage = 'This code has already been redeemed.';
      });
      HapticFeedback.vibrate();
      return;
    }
    
    // Success Case!
    _redeemedCodes.add(code);
    setState(() {
      _isRedeeming = false;
      _successMessage = 'Theme: Sakura Bloom unlocked!';
    });
    
    HapticFeedback.heavyImpact();
    _animController.forward(from: 0.0);
    _codeController.clear();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        title: const Text('Redemption Center'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: theme.textPrimary,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 20),
              Icon(Icons.redeem, size: 80, color: theme.primary),
              const SizedBox(height: 24),
              Text(
                'Redeem Gift Code',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: theme.textPrimary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
              const SizedBox(height: 8),
              Text(
                'Enter your unique code below to unlock premium themes, badges, and features.',
                textAlign: TextAlign.center,
                style: TextStyle(color: theme.textSecondary, height: 1.5),
              ),
              const SizedBox(height: 48),
              
              // Input Field
              TextField(
                controller: _codeController,
                textCapitalization: TextCapitalization.characters,
                style: TextStyle(
                  color: theme.textPrimary, 
                  fontSize: 20, 
                  letterSpacing: 2.0, 
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
                decoration: InputDecoration(
                  hintText: 'OVU-XXXX-XXXX',
                  hintStyle: TextStyle(
                    color: theme.textSecondary.withValues(alpha: 0.5), 
                    letterSpacing: 2.0,
                  ),
                  filled: true,
                  fillColor: theme.surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: theme.border),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16),
                    borderSide: BorderSide(color: theme.primary, width: 2),
                  ),
                ),
                onChanged: (_) {
                  if (_errorMessage.isNotEmpty || _successMessage.isNotEmpty) {
                    setState(() {
                      _errorMessage = '';
                      _successMessage = '';
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              
              // Redeem Button
              ElevatedButton(
                onPressed: _isRedeeming ? null : _redeemCode,
                style: ElevatedButton.styleFrom(
                  backgroundColor: theme.primary,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 18),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  disabledBackgroundColor: theme.primary.withValues(alpha: 0.3),
                ),
                child: _isRedeeming
                    ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                    : const Text('Redeem Code', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              
              const SizedBox(height: 24),
              
              // Error Message
              if (_errorMessage.isNotEmpty)
                AnimatedOpacity(
                  opacity: 1.0,
                  duration: const Duration(milliseconds: 300),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.error.withValues(alpha: 0.1),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.error_outline, color: Theme.of(context).colorScheme.error),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            _errorMessage,
                            style: TextStyle(color: Theme.of(context).colorScheme.error),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              
              // Success Animation
              if (_successMessage.isNotEmpty)
                AnimatedBuilder(
                  animation: _scaleAnimation,
                  builder: (context, child) {
                    return Transform.scale(
                      scale: _scaleAnimation.value,
                      child: Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: theme.primary.withValues(alpha: 0.1),
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: theme.primary.withValues(alpha: 0.3)),
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: theme.primary,
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(Icons.star, color: Colors.white, size: 32),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Reward Unlocked!',
                              style: TextStyle(
                                color: theme.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              _successMessage,
                              textAlign: TextAlign.center,
                              style: TextStyle(color: theme.textPrimary, fontSize: 16),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
            ],
          ),
        ),
      ),
    );
  }
}
