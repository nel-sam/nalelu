class JikanExerciseState {
  List<String> correctHours;
  String userHour = '';
  bool hourUsedHint = false;
  List<String> correctMins;
  String userMin = '';
  bool minuteUsedHint = false;
  List<String> correctSecs;
  String userSec = '';
  bool secondUsedHint = false;
  bool completionHandled = false;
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

  void clear() {
    userHour = '';
    userMin = '';
    userSec = '';
    hourUsedHint = false;
    minuteUsedHint = false;
    secondUsedHint = false;
    completionHandled = false;
  }

  bool get isAnswerComplete =>
      correctHours.contains(userHour) &&
      correctMins.contains(userMin) &&
      correctSecs.contains(userSec);

  bool getIsCorrect() {
    return getIsHourCorrect() && getIsMinCorrect() && getIsSecCorrect();
  }

  bool getIsHourCorrect() {
    return !hourUsedHint && correctHours.contains(userHour);
  }

  bool getIsSecCorrect() {
    return !secondUsedHint && correctSecs.contains(userSec);
  }

  bool getIsMinCorrect() {
    return !minuteUsedHint && correctMins.contains(userMin);
  }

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
