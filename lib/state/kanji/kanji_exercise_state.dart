import 'dart:collection';

import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/kanji.dart';

class KanjiExerciseState {
  HashMap<String, String> userInput = HashMap<String, String>();
  final KanjiLevel level;
  final AnswerAttempt attempt = AnswerAttempt();
  Kanji kanji;

  KanjiExerciseState({
    required this.level,
    required this.kanji,
  });

  static String inputKey(PhraseAnswer answer) =>
      answer.phraseParts.map((part) => part.text).join();

  List<AnswerField> get answerFields => [
        for (final answer in kanji.phraseAnswers)
          (
            key: inputKey(answer),
            value: getUserInput(inputKey(answer)),
            correctValues: [answer.answer],
          ),
      ];

  /// Clears the typed answers only; [attempt] keeps its hints and wrong
  /// answers.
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
