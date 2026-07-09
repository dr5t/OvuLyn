import 'package:flutter/material.dart';
import '../../core/theme_provider.dart';
import '../../theme/ovulyn_theme.dart';
import 'notification_preview_studio.dart';

enum NotificationPersonality {
  gentle('🌸 Gentle', 'Soft and supportive.'),
  professional('💼 Professional', 'Clear and concise.'),
  funny('😂 Funny', 'Playful and relatable. (OvuPro+)', isPremium: true),
  cosmic('🌙 Midnight Aurora', 'Cosmic personality. (OvuPro+)', isPremium: true),
  sunflower('🌻 Sunflower', 'Positive energy. (OvuPro+)', isPremium: true),
  romantic('❤️ Romantic', 'Sweet and loving. (OvuPro+)', isPremium: true),
  bestFriend('👯 Best Friend', 'Like a text from your bestie. (OvuPro+)', isPremium: true),
  aiPersonalized('🤖 AI Personalized', 'Smart dynamic messages. (OvuPro+)', isPremium: true);

  final String title;
  final String description;
  final bool isPremium;

  const NotificationPersonality(this.title, this.description, {this.isPremium = false});
}

class NotificationSettingsScreen extends StatefulWidget {
  const NotificationSettingsScreen({super.key});

  @override
  State<NotificationSettingsScreen> createState() => _NotificationSettingsScreenState();
}

class _NotificationSettingsScreenState extends State<NotificationSettingsScreen> {
  // Mock state for toggles
  final Map<String, bool> _toggles = {
    'Period Reminders': true,
    'Ovulation Reminders': true,
    'Fertility Reminders': true,
    'Medication Reminders': false,
    'Hydration Reminders': true,
    'Symptom Logging': true,
    'Stories': false,
    'Partner Updates': true,
  };

  NotificationPersonality _selectedPersonality = NotificationPersonality.gentle;

  void _openPreviewStudio(NotificationPersonality personality) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => NotificationPreviewStudio(
          initialPersonality: personality,
          onSelect: (selected) {
            setState(() {
              _selectedPersonality = selected;
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final ovulynTheme = theme.extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: ovulynTheme.background,
      appBar: AppBar(
        title: const Text('Notifications'),
        backgroundColor: Colors.transparent,
        elevation: 0,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          _buildSectionHeader('Notification Types', ovulynTheme),
          const SizedBox(height: 12),
          Container(
            decoration: BoxDecoration(
              color: ovulynTheme.surface,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: ovulynTheme.border),
            ),
            child: Column(
              children: _toggles.keys.map((key) {
                return Column(
                  children: [
                    SwitchListTile(
                      title: Text(
                        key,
                        style: TextStyle(
                          color: ovulynTheme.textPrimary,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      value: _toggles[key]!,
                      activeColor: ovulynTheme.primary,
                      onChanged: (val) {
                        setState(() {
                          _toggles[key] = val;
                        });
                      },
                    ),
                    if (key != _toggles.keys.last)
                      Divider(color: ovulynTheme.border, height: 1),
                  ],
                );
              }).toList(),
            ),
          ),
          
          const SizedBox(height: 32),
          
          Row(
            children: [
              Icon(Icons.psychology, color: ovulynTheme.primary),
              const SizedBox(width: 8),
              _buildSectionHeader('Notification Personality', ovulynTheme),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            'Customize how Ovulyn speaks to you in push notifications.',
            style: TextStyle(color: ovulynTheme.textSecondary, fontSize: 14),
          ),
          const SizedBox(height: 16),
          
          ...NotificationPersonality.values.map((p) => _buildPersonalityOption(p, ovulynTheme)).toList(),
          
          const SizedBox(height: 40),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title, OvulynTheme theme) {
    return Text(
      title,
      style: TextStyle(
        color: theme.textPrimary,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildPersonalityOption(NotificationPersonality personality, OvulynTheme theme) {
    final isSelected = _selectedPersonality == personality;
    
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: InkWell(
        onTap: () => _openPreviewStudio(personality),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: isSelected ? theme.primary.withValues(alpha: 0.15) : theme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: isSelected ? theme.primary : theme.border,
              width: isSelected ? 2 : 1,
            ),
            boxShadow: isSelected ? [
              BoxShadow(
                color: theme.primary.withValues(alpha: 0.2),
                blurRadius: 12,
              )
            ] : [],
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text(
                          personality.title,
                          style: TextStyle(
                            color: theme.textPrimary,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                        if (personality.isPremium) ...[
                          const SizedBox(width: 8),
                          Icon(Icons.lock, size: 14, color: theme.primary),
                        ]
                      ],
                    ),
                    const SizedBox(height: 4),
                    Text(
                      personality.description,
                      style: TextStyle(
                        color: theme.textSecondary,
                        fontSize: 13,
                      ),
                    ),
                  ],
                ),
              ),
              Icon(
                Icons.chevron_right,
                color: theme.textSecondary,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
