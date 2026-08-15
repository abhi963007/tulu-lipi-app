import 'package:shared_preferences/shared_preferences.dart';

/// Persistent storage service for user progress, scores, and preferences.
class StorageService {
  static final StorageService _instance = StorageService._internal();
  factory StorageService() => _instance;
  StorageService._internal();

  SharedPreferences? _prefs;

  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // ── Character progress ──

  /// Mark a character as completed with star rating (0-3)
  Future<void> setCharacterStars(int codepoint, int stars) async {
    await _prefs?.setInt('char_stars_$codepoint', stars);
  }

  /// Get star rating for a character
  int getCharacterStars(int codepoint) {
    return _prefs?.getInt('char_stars_$codepoint') ?? 0;
  }

  /// Check if a character has been completed (at least 1 star)
  bool isCharacterCompleted(int codepoint) {
    return getCharacterStars(codepoint) > 0;
  }

  // ── Lesson progress ──

  /// Mark a lesson as completed with score
  Future<void> setLessonScore(String lessonId, int score) async {
    await _prefs?.setInt('lesson_score_$lessonId', score);
  }

  /// Get lesson score
  int getLessonScore(String lessonId) {
    return _prefs?.getInt('lesson_score_$lessonId') ?? 0;
  }

  /// Check if a lesson is completed
  bool isLessonCompleted(String lessonId) {
    return (_prefs?.getInt('lesson_score_$lessonId') ?? 0) > 0;
  }

  // ── Quiz / Exam scores ──

  Future<void> setQuizScore(String quizId, int score, int total) async {
    await _prefs?.setInt('quiz_score_$quizId', score);
    await _prefs?.setInt('quiz_total_$quizId', total);
  }

  int getQuizScore(String quizId) {
    return _prefs?.getInt('quiz_score_$quizId') ?? 0;
  }

  // ── General preferences ──

  Future<void> setMuted(bool muted) async {
    await _prefs?.setBool('is_muted', muted);
  }

  bool isMuted() {
    return _prefs?.getBool('is_muted') ?? false;
  }

  Future<void> setSelectedBrushColor(int colorIndex) async {
    await _prefs?.setInt('brush_color', colorIndex);
  }

  int getSelectedBrushColor() {
    return _prefs?.getInt('brush_color') ?? 0;
  }

  /// Get total stars earned across all characters
  int getTotalStars() {
    int total = 0;
    for (final key in _prefs?.getKeys() ?? <String>{}) {
      if (key.startsWith('char_stars_')) {
        total += _prefs?.getInt(key) ?? 0;
      }
    }
    return total;
  }

  /// Get total characters completed
  int getTotalCompleted() {
    int count = 0;
    for (final key in _prefs?.getKeys() ?? <String>{}) {
      if (key.startsWith('char_stars_') && (_prefs?.getInt(key) ?? 0) > 0) {
        count++;
      }
    }
    return count;
  }
}
