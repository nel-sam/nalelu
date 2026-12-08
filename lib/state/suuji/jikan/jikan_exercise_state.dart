import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

class JikanExerciseState {
  List<String> correctHours;
  String userHour = '';
  List<String> correctMins;
  String userMin = '';
  List<String> correctSecs;
  String userSec = '';
  final AnswerAttempt attempt = AnswerAttempt();
  String hour;
  String min;
  String sec;

  JikanExerciseState({
    required this.hour,
    required this.min,
    required this.sec,
    required this.correctHours,
    required this.correctMins,
    required this.correctSecs,
  });

  // The inputs accept only the first spelling of each unit.
  AnswerField get hourField => (
        key: 'hour',
        value: userHour,
        correctValues: correctHours.take(1).toList()
      );
  AnswerField get minuteField => (
        key: 'minute',
        value: userMin,
        correctValues: correctMins.take(1).toList()
      );
  AnswerField get secondField => (
        key: 'second',
        value: userSec,
        correctValues: correctSecs.take(1).toList()
      );

  List<AnswerField> get answerFields => [hourField, minuteField, secondField];

  /// Clears the typed answers only; [attempt] keeps its hints and wrong
  /// answers.
  void clear() {
    userHour = '';
    userMin = '';
    userSec = '';
  }

  bool get isAnswerComplete =>
      correctHours.contains(userHour) &&
      correctMins.contains(userMin) &&
      correctSecs.contains(userSec);

  void updateHour(String input) {
    userHour = input;
  }

  void updateMin(String input) {
    userMin = input;
  }

  void updateSec(String input) {
    userSec = input;
  }
}
