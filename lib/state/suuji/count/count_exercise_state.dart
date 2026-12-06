import 'package:material_ui/material_ui.dart';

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
  bool usedHint = false;
  bool completionHandled = false;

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

  bool get isCorrect => !usedHint && correctAnswers.contains(userInput);

  void markCompleted() {
    completionHandled = true;
  }

  void clear() {
    userInput = '';
    usedHint = false;
    completionHandled = false;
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
        'usedHint': usedHint,
        'completionHandled': completionHandled,
      };
}
