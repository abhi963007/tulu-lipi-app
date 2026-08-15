/// Model for quiz/assessment questions
class QuizQuestion {
  final String id;
  final QuizType type;
  final String questionText;
  final String? questionCharacter; // The Tulu character in question
  final List<String> options;
  final int correctIndex;
  final String? explanation;

  const QuizQuestion({
    required this.id,
    required this.type,
    required this.questionText,
    this.questionCharacter,
    required this.options,
    required this.correctIndex,
    this.explanation,
  });

  String get correctAnswer => options[correctIndex];
}

enum QuizType {
  identifyCharacter('Identify the Character'),
  listenAndPick('Listen & Pick'),
  fillInBlank('Fill in the Blank'),
  matchEquivalent('Match Equivalent'),
  strokeOrder('Stroke Order');

  final String label;

  const QuizType(this.label);
}
