import 'package:material_ui/material_ui.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

class CountExerciseState {
  final IconData icon;
  final String categoryKey;
  final String label;
  final String? examples;
  final int count;
  final List<String> correctAnswers;
  final String counter;
  final bool isSino;
  String userInput = '';
  AnswerAttempt attempt = AnswerAttempt();

  /// Whether this question's result went into the category's % correct.
  /// Each question counts once, at completion or when first left unfinished.
  bool resultRecorded = false;

  static const answerKey = 'answer';

  CountExerciseState({
    required this.icon,
    required this.categoryKey,
    required this.label,
    this.examples,
    required this.isSino,
    required this.count,
    required this.counter,
    required this.correctAnswers,
  });

  String get expectedAnswer => correctAnswers.first;

  CountCategory get category =>
      CountCategory.fromKey(categoryKey) ??
      (throw StateError('Unknown counting category: $categoryKey'));

  bool get isCorrect => correctAnswers.contains(userInput);

  AnswerField get answerField =>
      (key: answerKey, value: userInput, correctValues: correctAnswers);

  /// Clears the typed answer only; [attempt] keeps its hint and wrong
  /// answers.
  void clear() {
    userInput = '';
  }

  void updateCount(String userInput) {
    this.userInput = userInput;
  }

  Map<String, Object?> toJson() => {
        'categoryKey': categoryKey,
        'label': label,
        'examples': examples,
        'count': count,
        'correctAnswers': correctAnswers,
        'counter': counter,
        'isSino': isSino,
        'userInput': userInput,
        'attempt': attempt.toJson(),
        'resultRecorded': resultRecorded,
      };
}
