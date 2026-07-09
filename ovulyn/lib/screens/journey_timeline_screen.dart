import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../core/theme_provider.dart';

class JourneyNode {
  final String title;
  final String description;
  final String date;
  final IconData icon;

  JourneyNode({
    required this.title,
    required this.description,
    required this.date,
    required this.icon,
  });
}

class JourneyTimelineScreen extends StatefulWidget {
  const JourneyTimelineScreen({super.key});

  @override
  State<JourneyTimelineScreen> createState() => _JourneyTimelineScreenState();
}

class _JourneyTimelineScreenState extends State<JourneyTimelineScreen> {
  final List<JourneyNode> _nodes = [
    JourneyNode(
      title: 'Current Cycle',
      description: 'You are on Day 14, entering the Ovulatory phase.',
      date: 'Today',
      icon: Icons.calendar_month,
    ),
    JourneyNode(
      title: 'Health Milestone',
      description: 'Logged symptoms for 7 days in a row!',
      date: 'Oct 20, 2026',
      icon: Icons.emoji_events,
    ),
    JourneyNode(
      title: 'Cycle Regulated',
      description: 'Your average cycle length stabilized at 28 days.',
      date: 'Sep 15, 2026',
      icon: Icons.timeline,
    ),
    JourneyNode(
      title: 'First Log',
      description: 'You began tracking your journey with OvuLyn.',
      date: 'Jan 10, 2026',
      icon: Icons.favorite,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Journey', style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            icon: const Icon(Icons.palette),
            onPressed: () {
              themeProvider.cycleNextPhase();
            },
            tooltip: 'Cycle Theme Phase',
          )
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
        itemCount: _nodes.length,
        itemBuilder: (context, index) {
          return _buildTimelineNode(context, _nodes[index], index == _nodes.length - 1, index);
        },
      ),
    );
  }

  Widget _buildTimelineNode(BuildContext context, JourneyNode node, bool isLast, int index) {
    final theme = Theme.of(context);
    final isFirst = index == 0;

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.0, end: 1.0),
      duration: Duration(milliseconds: 600 + (index * 200)),
      curve: Curves.easeOutCubic,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, 50 * (1 - value)),
            child: IntrinsicHeight(
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Timeline connector
                  Column(
                    children: [
                      Container(
                        width: 48,
                        height: 48,
                        decoration: BoxDecoration(
                          color: isFirst ? theme.colorScheme.primary : theme.cardColor,
                          shape: BoxShape.circle,
                          border: Border.all(color: theme.colorScheme.primary, width: 2),
                          boxShadow: [
                            if (isFirst)
                              BoxShadow(
                                color: theme.colorScheme.primary.withOpacity(0.4),
                                blurRadius: 10,
                                offset: const Offset(0, 4),
                              )
                          ],
                        ),
                        child: Icon(
                          node.icon,
                          color: isFirst ? Colors.white : theme.colorScheme.primary,
                          size: 24,
                        ),
                      ),
                      if (!isLast)
                        Expanded(
                          child: Container(
                            width: 2,
                            color: theme.colorScheme.primary.withOpacity(0.3),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(width: 16),
                  
                  // Content Card
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 32.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            node.date,
                            style: TextStyle(
                              color: theme.colorScheme.primary,
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: theme.cardColor,
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.05),
                                  blurRadius: 10,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  node.title,
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  node.description,
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: Colors.grey.shade600,
                                    height: 1.4,
                                  ),
                                ),
                              ],
                            ),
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
      },
    );
  }
}
