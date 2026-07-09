import 'package:flutter/material.dart';
import '../theme/ovulyn_theme.dart';

class WidgetPreviewScreen extends StatelessWidget {
  const WidgetPreviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      appBar: AppBar(
        title: const Text('Widget Gallery'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: theme.textPrimary,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          Text(
            'See how Ovulyn will look on your home screen.',
            style: TextStyle(color: theme.textSecondary, fontSize: 16),
          ),
          const SizedBox(height: 32),
          
          _buildSectionHeader('🆓 Free Widgets', theme),
          const SizedBox(height: 16),
          _buildFreeWidgetsRow(theme),
          const SizedBox(height: 16),
          _buildMediumFreeWidget(theme),

          const SizedBox(height: 48),
          
          Row(
            children: [
              _buildSectionHeader('💎 OvuPro+ Widgets', theme),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.primary.withValues(alpha: 0.2),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text('PREMIUM', style: TextStyle(color: theme.primary, fontSize: 10, fontWeight: FontWeight.bold)),
              )
            ],
          ),
          const SizedBox(height: 16),
          _buildPremiumWidgetsList(theme),
          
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
        fontSize: 22,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _buildFreeWidgetsRow(OvulynTheme theme) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      clipBehavior: Clip.none,
      child: Row(
        children: [
          _SmallWidgetWrapper(
            theme: theme,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    CircularProgressIndicator(
                      value: 12 / 28,
                      strokeWidth: 6,
                      color: theme.primary,
                      backgroundColor: theme.border,
                    ),
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('DAY', style: TextStyle(fontSize: 10, color: theme.textSecondary, fontWeight: FontWeight.bold)),
                        Text('12', style: TextStyle(fontSize: 20, color: theme.textPrimary, fontWeight: FontWeight.bold, height: 1.0)),
                      ],
                    )
                  ],
                ),
                const SizedBox(height: 16),
                Text('Next in 7 days', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _SmallWidgetWrapper(
            theme: theme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.pinkAccent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.favorite, color: Colors.pinkAccent, size: 20),
                ),
                const Spacer(),
                Text('Ovulation', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
                Text('in 2 days', style: TextStyle(fontSize: 18, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('High Fertility', style: TextStyle(fontSize: 11, color: Colors.pinkAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _SmallWidgetWrapper(
            theme: theme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.blueAccent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.water_drop, color: Colors.blueAccent, size: 20),
                ),
                const Spacer(),
                Text('Water', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
                Text('5 / 8', style: TextStyle(fontSize: 20, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Glasses', style: TextStyle(fontSize: 11, color: theme.textSecondary)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          _SmallWidgetWrapper(
            theme: theme,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: Colors.purpleAccent.withValues(alpha: 0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.mood, color: Colors.purpleAccent, size: 20),
                ),
                const Spacer(),
                Text('Today\'s Mood', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
                Text('Calm', style: TextStyle(fontSize: 18, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text('Lavender', style: TextStyle(fontSize: 11, color: Colors.purpleAccent, fontWeight: FontWeight.bold)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMediumFreeWidget(OvulynTheme theme) {
    return _MediumWidgetWrapper(
      theme: theme,
      child: Row(
        children: [
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('CYCLE DAY 12', style: TextStyle(fontSize: 10, color: theme.primary, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                const SizedBox(height: 8),
                Text('Next Period', style: TextStyle(fontSize: 14, color: theme.textSecondary)),
                Text('July 18', style: TextStyle(fontSize: 24, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                const SizedBox(height: 8),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: theme.border,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Text('in 7 days', style: TextStyle(fontSize: 12, color: theme.textPrimary, fontWeight: FontWeight.w600)),
                )
              ],
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 70,
                    height: 70,
                    child: CircularProgressIndicator(
                      value: 12 / 28,
                      strokeWidth: 8,
                      color: theme.primary,
                      backgroundColor: theme.border,
                    ),
                  ),
                  Icon(Icons.nightlight_round, color: theme.primary, size: 24),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPremiumWidgetsList(OvulynTheme theme) {
    return Column(
      children: [
        // Cycle Planet
        _MediumWidgetWrapper(
          theme: theme,
          child: Stack(
            children: [
              // Mock Planet Background Glow
              Positioned(
                right: -20,
                bottom: -20,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: theme.glow,
                        blurRadius: 60,
                        spreadRadius: 20,
                      )
                    ],
                  ),
                ),
              ),
              Row(
                children: [
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Row(
                          children: [
                            Icon(Icons.auto_awesome, color: theme.primary, size: 16),
                            const SizedBox(width: 4),
                            Text('OvuPro+ Planet', style: TextStyle(fontSize: 10, color: theme.primary, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text('Follicular Phase', style: TextStyle(fontSize: 14, color: theme.textSecondary)),
                        Text('Day 12', style: TextStyle(fontSize: 24, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: Center(
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: theme.primary,
                          gradient: RadialGradient(
                            colors: [theme.primary, theme.primary.withValues(alpha: 0.5)],
                          ),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.3), width: 2),
                        ),
                        child: const Icon(Icons.public, color: Colors.white, size: 40),
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // AI Insight
        _MediumWidgetWrapper(
          theme: theme,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: theme.primary.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(Icons.psychology, color: theme.primary, size: 16),
                  ),
                  const SizedBox(width: 8),
                  Text('AI INSIGHT', style: TextStyle(fontSize: 10, color: theme.primary, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                ],
              ),
              const Spacer(),
              Text('Energy levels are rising today. It\'s a great time for a workout!', style: TextStyle(fontSize: 18, color: theme.textPrimary, fontWeight: FontWeight.w600, height: 1.3)),
            ],
          ),
        ),
        const SizedBox(height: 16),
        
        // Daily Story
        _MediumWidgetWrapper(
          theme: theme,
          child: Row(
            children: [
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('TODAY\'S STORY', style: TextStyle(fontSize: 10, color: theme.textSecondary, fontWeight: FontWeight.bold, letterSpacing: 1.2)),
                    const SizedBox(height: 8),
                    Text('Why you\'re more energetic during the follicular phase.', style: TextStyle(fontSize: 16, color: theme.textPrimary, fontWeight: FontWeight.w600, height: 1.3)),
                    const SizedBox(height: 8),
                    Text('2 min read', style: TextStyle(fontSize: 12, color: theme.primary, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              const SizedBox(width: 16),
              Container(
                width: 70,
                height: 90,
                decoration: BoxDecoration(
                  color: theme.border,
                  borderRadius: BorderRadius.circular(12),
                  image: const DecorationImage(
                    image: NetworkImage('https://images.unsplash.com/photo-1518173946687-a4c8892bbd9f?q=80&w=200&auto=format&fit=crop'),
                    fit: BoxFit.cover,
                  ),
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 16),

        // Partner + Pregnancy Row
        Row(
          children: [
            _SmallWidgetWrapper(
              theme: theme,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      color: Colors.teal.withValues(alpha: 0.2),
                      shape: BoxShape.circle,
                    ),
                    child: const Icon(Icons.people, color: Colors.teal, size: 20),
                  ),
                  const Spacer(),
                  Text('Partner Connected', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
                  Text('Day 18', style: TextStyle(fontSize: 18, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 4),
                  Text('Mood: Calm', style: TextStyle(fontSize: 11, color: Colors.teal, fontWeight: FontWeight.bold)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _SmallWidgetWrapper(
                theme: theme,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(6),
                      decoration: BoxDecoration(
                        color: Colors.orange.withValues(alpha: 0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.child_care, color: Colors.orange, size: 20),
                    ),
                    const Spacer(),
                    Text('Pregnancy', style: TextStyle(fontSize: 12, color: theme.textSecondary, fontWeight: FontWeight.w600)),
                    Text('Week 23', style: TextStyle(fontSize: 18, color: theme.textPrimary, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text('Size: Mango', style: TextStyle(fontSize: 11, color: Colors.orange, fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
            )
          ],
        )
      ],
    );
  }
}

class _SmallWidgetWrapper extends StatelessWidget {
  final OvulynTheme theme;
  final Widget child;

  const _SmallWidgetWrapper({required this.theme, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 150,
      height: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }
}

class _MediumWidgetWrapper extends StatelessWidget {
  final OvulynTheme theme;
  final Widget child;

  const _MediumWidgetWrapper({required this.theme, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 150,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: theme.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: theme.border),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: child,
    );
  }
}
