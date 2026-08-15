import '../models/tulu_character.dart';

/// Lesson model representing a single learning unit
class LessonModel {
  final String id;
  final String title;
  final String subtitle;
  final int levelNumber; // 1, 2, 3...
  final int lessonNumber; // 1-based within level
  final List<TuluCharacter> characters;
  final bool isUnlocked;
  final double completionPercent;
  final int starsEarned; // 0..3

  const LessonModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.levelNumber,
    required this.lessonNumber,
    required this.characters,
    this.isUnlocked = false,
    this.completionPercent = 0.0,
    this.starsEarned = 0,
  });

  LessonModel copyWith({
    bool? isUnlocked,
    double? completionPercent,
    int? starsEarned,
  }) {
    return LessonModel(
      id: id,
      title: title,
      subtitle: subtitle,
      levelNumber: levelNumber,
      lessonNumber: lessonNumber,
      characters: characters,
      isUnlocked: isUnlocked ?? this.isUnlocked,
      completionPercent: completionPercent ?? this.completionPercent,
      starsEarned: starsEarned ?? this.starsEarned,
    );
  }
}
