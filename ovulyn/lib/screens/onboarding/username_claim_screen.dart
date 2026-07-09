import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/ovulyn_theme.dart';
import 'commitment_screen.dart';

class UsernameClaimScreen extends StatefulWidget {
  final String email;
  
  const UsernameClaimScreen({super.key, this.email = ''});

  @override
  State<UsernameClaimScreen> createState() => _UsernameClaimScreenState();
}

class _UsernameClaimScreenState extends State<UsernameClaimScreen> with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();
  
  bool _isValidating = false;
  bool _isAvailable = false;
  bool _isClaimed = false;
  String _errorMessage = '';
  String _successMessage = '';

  late AnimationController _animController;
  late Animation<double> _ringAnimation;

  final List<String> _reservedUsernames = [
    'admin', 'support', 'ovulyn', 'founder', 'staff', 'system', 'ai', 'help', 'official', 'api', 'security', 'team', 'root'
  ];

  @override
  void initState() {
    super.initState();
    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
    
    _ringAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
    );

    // Initial focus
    Future.delayed(const Duration(milliseconds: 300), () {
      if (mounted) _focusNode.requestFocus();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    _animController.dispose();
    super.dispose();
  }

  void _validateUsername(String value) {
    if (value.isEmpty) {
      setState(() {
        _isAvailable = false;
        _errorMessage = '';
        _successMessage = '';
      });
      return;
    }

    // Basic format validation
    final RegExp validChars = RegExp(r'^[a-z0-9_.]+$');
    if (!validChars.hasMatch(value)) {
      setState(() {
        _isAvailable = false;
        _successMessage = '';
        _errorMessage = 'Only lowercase letters, numbers, underscores, and dots.';
      });
      return;
    }

    if (value.length < 3 || value.length > 20) {
      setState(() {
        _isAvailable = false;
        _successMessage = '';
        _errorMessage = 'Must be between 3 and 20 characters.';
      });
      return;
    }

    // Check reserved
    final lower = value.toLowerCase();
    if (_reservedUsernames.contains(lower)) {
      setState(() {
        _isAvailable = false;
        _successMessage = '';
        _errorMessage = 'This username is reserved. Please choose another username.';
      });
      return;
    }

    // Mock check for existing username
    if (lower == 'arya') {
      setState(() {
        _isAvailable = false;
        _successMessage = '';
        _errorMessage = '💫 Someone already claimed that username. Try another one.';
      });
      return;
    }

    // If passed all frontend checks
    setState(() {
      _isAvailable = true;
      _errorMessage = '';
      _successMessage = '🌙 Great choice! @$value is available.';
    });
  }

  Future<void> _claimUsername() async {
    if (!_isAvailable) return;

    setState(() {
      _isValidating = true;
    });

    // Simulate backend check & claim
    await Future.delayed(const Duration(milliseconds: 800));

    if (!mounted) return;

    setState(() {
      _isValidating = false;
      _isClaimed = true;
    });
    
    HapticFeedback.heavyImpact();
    _animController.forward();

    // Wait for animation, then transition
    await Future.delayed(const Duration(milliseconds: 2000));
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => CommitmentScreen(
          email: widget.email,
          username: _controller.text,
        )),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: SafeArea(
        child: Stack(
          children: [
            // Moon Ring Animation
            if (_isClaimed)
              Positioned.fill(
                child: AnimatedBuilder(
                  animation: _ringAnimation,
                  builder: (context, child) {
                    return CustomPaint(
                      painter: RingPainter(
                        progress: _ringAnimation.value,
                        color: theme.primary,
                      ),
                    );
                  },
                ),
              ),

            Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 40),
                  Text(
                    'Choose your identity.',
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.textPrimary,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Your unique handle in the OvuLyn community.',
                    style: TextStyle(color: theme.textSecondary, fontSize: 16),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 60),

                  // Input Field
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                    decoration: BoxDecoration(
                      color: theme.surfaceElevated,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: _isClaimed 
                            ? theme.primary 
                            : (_isAvailable ? const Color(0xFF10B981) : theme.border),
                        width: _isAvailable || _isClaimed ? 2 : 1,
                      ),
                      boxShadow: [
                        if (_isClaimed || _isAvailable)
                          BoxShadow(
                            color: (_isClaimed ? theme.primary : const Color(0xFF10B981)).withValues(alpha: 0.2),
                            blurRadius: 16,
                            spreadRadius: 2,
                          ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Text(
                          '@',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: _isClaimed || _isAvailable ? theme.primary : theme.textSecondary,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: TextField(
                            controller: _controller,
                            focusNode: _focusNode,
                            enabled: !_isClaimed && !_isValidating,
                            onChanged: _validateUsername,
                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: theme.textPrimary,
                            ),
                            decoration: InputDecoration(
                              border: InputBorder.none,
                              hintText: 'username',
                              hintStyle: TextStyle(
                                color: theme.textSecondary.withValues(alpha: 0.5),
                              ),
                            ),
                          ),
                        ),
                        if (_isValidating)
                          SizedBox(
                            width: 20,
                            height: 20,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              valueColor: AlwaysStoppedAnimation(theme.primary),
                            ),
                          )
                        else if (_isAvailable && !_isClaimed)
                          Icon(Icons.check_circle, color: const Color(0xFF10B981))
                      ],
                    ),
                  ),

                  if (_errorMessage.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Text(
                        _errorMessage,
                        style: TextStyle(color: Theme.of(context).colorScheme.error),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  if (_successMessage.isNotEmpty && !_isClaimed)
                    Padding(
                      padding: const EdgeInsets.only(top: 12.0),
                      child: Text(
                        _successMessage,
                        style: TextStyle(color: const Color(0xFF10B981), fontWeight: FontWeight.bold),
                        textAlign: TextAlign.center,
                      ),
                    ),

                  const Spacer(),

                  if (_isClaimed)
                    AnimatedOpacity(
                      opacity: _isClaimed ? 1.0 : 0.0,
                      duration: const Duration(milliseconds: 500),
                      child: Center(
                        child: Column(
                          children: [
                            Icon(Icons.check_circle_outline, size: 48, color: theme.primary),
                            const SizedBox(height: 16),
                            Text(
                              'Username Reserved',
                              style: TextStyle(
                                color: theme.primary,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                  const Spacer(),

                  // Claim Button
                  AnimatedOpacity(
                    opacity: _isClaimed ? 0.0 : 1.0,
                    duration: const Duration(milliseconds: 300),
                    child: ElevatedButton(
                      onPressed: _isAvailable && !_isValidating && !_isClaimed 
                          ? _claimUsername 
                          : null,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        disabledBackgroundColor: theme.primary.withValues(alpha: 0.3),
                      ),
                      child: const Text(
                        'Claim Username',
                        style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class RingPainter extends CustomPainter {
  final double progress;
  final Color color;

  RingPainter({required this.progress, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    if (progress == 0) return;
    
    final paint = Paint()
      ..color = color.withValues(alpha: (1.0 - progress) * 0.5)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.0 + (progress * 20.0);

    final center = Offset(size.width / 2, size.height / 2);
    final maxRadius = size.height * 0.8;
    
    canvas.drawCircle(center, progress * maxRadius, paint);
  }

  @override
  bool shouldRepaint(RingPainter oldDelegate) {
    return oldDelegate.progress != progress;
  }
}
