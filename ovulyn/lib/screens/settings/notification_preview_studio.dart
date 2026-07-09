import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import 'notification_settings_screen.dart';

class NotificationPreviewStudio extends StatefulWidget {
  final NotificationPersonality initialPersonality;
  final ValueChanged<NotificationPersonality> onSelect;

  const NotificationPreviewStudio({
    super.key,
    required this.initialPersonality,
    required this.onSelect,
  });

  @override
  State<NotificationPreviewStudio> createState() => _NotificationPreviewStudioState();
}

class _NotificationPreviewStudioState extends State<NotificationPreviewStudio> with SingleTickerProviderStateMixin {
  late NotificationPersonality _currentPersonality;
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _currentPersonality = widget.initialPersonality;
    _setupAnimations();
    _playAnimation();
  }

  void _setupAnimations() {
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );
    _slideAnimation = Tween<double>(begin: -50, end: 0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeOutBack),
    );
    _fadeAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeIn),
    );
  }

  void _playAnimation() {
    _animationController.reset();
    _animationController.forward();
  }

  void _changePersonality(NotificationPersonality newPersonality) {
    setState(() {
      _currentPersonality = newPersonality;
    });
    _playAnimation();
  }

  void _confirmSelection() {
    widget.onSelect(_currentPersonality);
    Navigator.pop(context);
    
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${_currentPersonality.title} applied!'),
        backgroundColor: Theme.of(context).extension<OvulynTheme>()!.primary,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Map<String, String> _getPreviewContent(NotificationPersonality personality) {
    switch (personality) {
      case NotificationPersonality.gentle:
        return {
          'title': 'Period starts soon',
          'body': 'Your period may arrive in 3 days. Take care of yourself today 🌷',
          'icon': '🌸',
        };
      case NotificationPersonality.professional:
        return {
          'title': 'Cycle Update',
          'body': 'Your follicular phase begins tomorrow. Log your symptoms to track trends.',
          'icon': '📊',
        };
      case NotificationPersonality.funny:
        return {
          'title': 'PMS Alert',
          'body': 'Warning: Hormones are preparing a surprise attack. Proceed with snacks.',
          'icon': '🍫',
        };
      case NotificationPersonality.cosmic:
        return {
          'title': 'Cosmic Shift',
          'body': 'The moon says you\'re entering a new phase. Cosmic energy suggests extra rest today.',
          'icon': '🌙',
        };
      case NotificationPersonality.sunflower:
        return {
          'title': 'Daily Check-in',
          'body': 'Today\'s a great day to check in with yourself 🌻 Small habits grow into strong roots.',
          'icon': '🌻',
        };
      case NotificationPersonality.romantic:
        return {
          'title': 'Thinking of You',
          'body': 'Your body is doing amazing things right now. Be gentle with yourself ❤️',
          'icon': '❤️',
        };
      case NotificationPersonality.bestFriend:
        return {
          'title': 'Hey Bestie',
          'body': 'Don\'t forget to drink water today! Your skin will thank you later ✨',
          'icon': '👯',
        };
      case NotificationPersonality.aiPersonalized:
        return {
          'title': 'Smart Insight',
          'body': 'You\'ve logged headaches during this phase for the past 4 cycles. Keep hydration in mind today.',
          'icon': '🤖',
        };
    }
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ovulynTheme = theme.extension<OvulynTheme>()!;
    final previewContent = _getPreviewContent(_currentPersonality);

    return Scaffold(
      backgroundColor: ovulynTheme.background,
      appBar: AppBar(
        title: const Text('Preview Studio'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: Column(
        children: [
          // Preview Area
          Expanded(
            flex: 4,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    ovulynTheme.surfaceElevated,
                    ovulynTheme.background,
                  ],
                ),
              ),
              child: SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  child: Column(
                    children: [
                      Text(
                        'See how it looks on your lock screen.',
                        style: TextStyle(
                          color: ovulynTheme.textSecondary,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 40),
                      AnimatedBuilder(
                        animation: _animationController,
                        builder: (context, child) {
                          return Transform.translate(
                            offset: Offset(0, _slideAnimation.value),
                            child: Opacity(
                              opacity: _fadeAnimation.value,
                              child: _buildMockNotification(previewContent, ovulynTheme),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Selector Area
          Expanded(
            flex: 5,
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: ovulynTheme.surface,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
                border: Border(top: BorderSide(color: ovulynTheme.border)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Personality',
                    style: TextStyle(
                      color: ovulynTheme.textPrimary,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Expanded(
                    child: ListView.builder(
                      itemCount: NotificationPersonality.values.length,
                      itemBuilder: (context, index) {
                        final p = NotificationPersonality.values[index];
                        final isSelected = p == _currentPersonality;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: InkWell(
                            onTap: () => _changePersonality(p),
                            borderRadius: BorderRadius.circular(12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: isSelected ? ovulynTheme.primary.withValues(alpha: 0.15) : ovulynTheme.surfaceElevated,
                                borderRadius: BorderRadius.circular(12),
                                border: Border.all(
                                  color: isSelected ? ovulynTheme.primary : ovulynTheme.border,
                                  width: isSelected ? 2 : 1,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text(
                                    p.title,
                                    style: TextStyle(
                                      color: ovulynTheme.textPrimary,
                                      fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                    ),
                                  ),
                                  const Spacer(),
                                  if (p.isPremium)
                                    Icon(Icons.lock, size: 16, color: ovulynTheme.primary)
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    height: 56,
                    child: ElevatedButton(
                      onPressed: _currentPersonality.isPremium ? () {
                        // TODO: Open Paywall
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text('OvuPro+ Subscription Required for this personality.')),
                        );
                      } : _confirmSelection,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: ovulynTheme.primary,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        elevation: _currentPersonality.isPremium ? 0 : 4,
                      ),
                      child: Text(
                        _currentPersonality.isPremium ? 'Unlock with OvuPro+' : 'Apply Personality',
                        style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMockNotification(Map<String, String> content, OvulynTheme theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border, width: 1),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.2),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: theme.primary.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(content['icon']!, style: const TextStyle(fontSize: 24)),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'OvuLyn',
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    Text(
                      'now',
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(
                  content['title']!,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  content['body']!,
                  style: TextStyle(
                    color: theme.textPrimary,
                    fontSize: 14,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
