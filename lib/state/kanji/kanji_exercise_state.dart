import 'dart:collection';

import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/kanji.dart';

class KanjiExerciseState {
  HashMap<String, String> userInput = HashMap<String, String>();
  final KanjiLevel level;
  final Set<String> hintedAnswerKeys = {};
  bool completionHandled = false;
  Kanji kanji;

  bool get usedHint => hintedAnswerKeys.isNotEmpty;

  KanjiExerciseState({
    required this.level,
    required this.kanji,
  });

  void clear() {
    userInput.clear();
  }

  String getUserInput(String key) {
    return userInput[key] ?? '';
  }

  void updateUserInput(String key, String newValue) {
    userInput[key] = newValue;
  }
}
