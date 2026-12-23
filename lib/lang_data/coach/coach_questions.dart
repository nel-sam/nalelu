import 'dart:core';
import 'dart:convert';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/services/furigana_service.dart';

class CoachQuestion {
  final List<FuriText> questionParts;
  final int correctAnswerIndex;
  final List<List<FuriText>> choices;
  final List<String> testedAbilities;

  CoachQuestion({
    required this.questionParts,
    required this.correctAnswerIndex,
    required this.choices,
    required this.testedAbilities,
  });

  /// "I don't know": a choice that isn't a word to put in the sentence.
  bool isUnknownChoice(int index) =>
      choices[index].first.text == unknownTranslationKey;

  /// The sentence with the choice at [choiceIndex] emphasized in place of the
  /// blank. The blank stays when nothing, or "I don't know", is selected.
  ///
  /// Always built from the untouched [questionParts], so a previous selection
  /// can't leave anything behind.
  List<FuriText> sentenceWith(int? choiceIndex) {
    if (choiceIndex == null || isUnknownChoice(choiceIndex)) {
      return questionParts;
    }
    return [
      for (final part in questionParts)
        if (part.text == questionBlank)
          for (final choicePart in choices[choiceIndex])
            FuriText(
              text: choicePart.text,
              furigana: choicePart.furigana,
              emphasize: true,
            )
        else
          part,
    ];
  }
}

List<CoachQuestion>? _cachedQuestions;

// Lazy parser pattern
Future<List<CoachQuestion>> getCoachQuestionBank(
    String questionDataJson) async {
  if (_cachedQuestions != null) return _cachedQuestions!;

  final jsonData = jsonDecode(questionDataJson) as List<dynamic>;

  _cachedQuestions = jsonData.map((item) {
    final question = item['question'] as String;
    final choices = (item['choices'] as List<dynamic>).cast<String>();
    final testedAbilities =
        (item['tested-abilities'] as List<dynamic>).cast<String>();
    final correctAnswerIndex = item['correct-answer-index'] as int;

    return CoachQuestion(
      questionParts: FuriganaService.formattedStringToFuriTexts(question),
      correctAnswerIndex: correctAnswerIndex,
      choices: choices
          .map((c) => FuriganaService.formattedStringToFuriTexts(c))
          .toList(),
      testedAbilities: testedAbilities,
    );
  }).toList();

  return _cachedQuestions!;
}
