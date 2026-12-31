import 'package:nalelu/furi_text.dart';
import 'package:nalelu/services/furigana_service.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

/// A question's texts with their furigana.
extension ChoiceQuestionFurigana on NChoiceQuestion {
  /// The sentence with the choice at [choiceIndex] emphasized in the gap.
  /// The gap stays while nothing, or "I don't know", is selected.
  List<FuriText> furiSentenceWith(int? choiceIndex) {
    final filled = filledIn(choiceIndex);
    if (filled == null) {
      return FuriganaService.formattedStringToFuriTexts(question);
    }
    final (before, after) = parts;
    return [
      ...FuriganaService.formattedStringToFuriTexts(before),
      for (final part in FuriganaService.formattedStringToFuriTexts(filled))
        FuriText(text: part.text, furigana: part.furigana, emphasize: true),
      ...FuriganaService.formattedStringToFuriTexts(after),
    ];
  }

  List<FuriText> furiChoice(int index) =>
      FuriganaService.formattedStringToFuriTexts(choices[index]);
}
