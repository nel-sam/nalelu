import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';

class JikanExerciseState {
  List<String> correctHours;
  String userHour = '';
  List<String> correctMins;
  String userMin = '';
  List<String> correctSecs;
  String userSec = '';
  final NAnswerAttempt attempt = NAnswerAttempt();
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
  NAnswerField get hourField => (
        key: 'hour',
        value: userHour,
        correctValues: correctHours.take(1).toList()
      );
  NAnswerField get minuteField => (
        key: 'minute',
        value: userMin,
        correctValues: correctMins.take(1).toList()
      );
  NAnswerField get secondField => (
        key: 'second',
        value: userSec,
        correctValues: correctSecs.take(1).toList()
      );

  List<NAnswerField> get answerFields => [hourField, minuteField, secondField];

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
