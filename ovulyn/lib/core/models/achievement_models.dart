class Achievement {
  final String id;
  final String title;
  final String description;
  final String iconEmoji;
  final int progress;
  final int target;
  final bool isUnlocked;

  const Achievement({
    required this.id,
    required this.title,
    required this.description,
    required this.iconEmoji,
    required this.progress,
    required this.target,
    required this.isUnlocked,
  });
}

class StreakData {
  final int currentStreak;
  final int longestStreak;
  final DateTime lastLogDate;

  const StreakData({
    required this.currentStreak,
    required this.longestStreak,
    required this.lastLogDate,
  });
}

// Dummy data for UI building
final dummyStreakData = StreakData(
  currentStreak: 5,
  longestStreak: 12,
  lastLogDate: DateTime.now(),
);

final List<Achievement> dummyAchievements = [
  const Achievement(
    id: 'week_warrior',
    title: 'Week Warrior',
    description: 'Log your symptoms 7 days in a row.',
    iconEmoji: '🛡️',
    progress: 5,
    target: 7,
    isUnlocked: false,
  ),
  const Achievement(
    id: 'cycle_master',
    title: 'Cycle Master',
    description: 'Complete cycle tracking for 3 full months.',
    iconEmoji: '👑',
    progress: 3,
    target: 3,
    isUnlocked: true,
  ),
  const Achievement(
    id: 'pill_popper',
    title: 'Pill Popper',
    description: 'Log your medication for 14 consecutive days.',
    iconEmoji: '💊',
    progress: 14,
    target: 14,
    isUnlocked: true,
  ),
  const Achievement(
    id: 'hydration_hero',
    title: 'Hydration Hero',
    description: 'Hit your water intake goal 5 times.',
    iconEmoji: '💧',
    progress: 2,
    target: 5,
    isUnlocked: false,
  ),
];
