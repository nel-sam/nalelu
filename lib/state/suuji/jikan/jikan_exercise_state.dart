import 'package:nrs_flutter_lib/cute/c_answer_attempt.dart';

class JikanExerciseState {
  List<String> correctHours;
  String userHour = '';
  List<String> correctMins;
  String userMin = '';
  List<String> correctSecs;
  String userSec = '';
  final CAnswerAttempt attempt = CAnswerAttempt();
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
  CAnswerField get hourField => (
        key: 'hour',
        value: userHour,
        correctValues: correctHours.take(1).toList()
      );
  CAnswerField get minuteField => (
        key: 'minute',
        value: userMin,
        correctValues: correctMins.take(1).toList()
      );
  CAnswerField get secondField => (
        key: 'second',
        value: userSec,
        correctValues: correctSecs.take(1).toList()
      );

  List<CAnswerField> get answerFields => [hourField, minuteField, secondField];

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
