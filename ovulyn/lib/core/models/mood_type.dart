enum MoodType {
  happy,     // Sunny Sky
  calm,      // Aurora Lights
  stressed,  // Cloudy Sky
  energetic  // Ocean Waves
}

extension MoodTypeExtension on MoodType {
  String get name {
    switch (this) {
      case MoodType.happy:
        return 'Happy';
      case MoodType.calm:
        return 'Calm';
      case MoodType.stressed:
        return 'Stressed';
      case MoodType.energetic:
        return 'Energetic';
    }
  }
}
