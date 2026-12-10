import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

class AgeExerciseState {
  final int age;
  final List<String> correctAnswers;
  String userInput = '';
  AnswerAttempt attempt = AnswerAttempt();

  static const answerKey = 'answer';

  AgeExerciseState({
    required this.age,
    required this.correctAnswers,
  });

  void clear() {
    userInput = '';
  }

  bool get isCorrect => correctAnswers.contains(userInput);

  bool getIsCorrect() => isCorrect;

  String get kanjiAge =>
      correctAnswers.length > 1 ? correctAnswers.last : '$age歳';

  void updateAge(String newVal) {
    userInput = newVal;
  }

  AnswerField get answerField => (
        key: answerKey,
        value: userInput,
        correctValues: correctAnswers,
      );
}
