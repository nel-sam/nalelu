import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/coach/choice_question_furigana.dart';
import 'package:nalelu/services/furigana_service.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';

/// One answered question, serialized as an item of the `Results` array
/// sent to `POST /api/coach/analyze`.
class CoachAnswer {
  final String question;
  final String correctAnswer;
  final String givenAnswer;

  /// The ids of the abilities the question tests.
  final List<String> testedAbilities;

  const CoachAnswer({
    required this.question,
    required this.correctAnswer,
    required this.givenAnswer,
    this.testedAbilities = const [],
  });

  /// The answer given by picking the choice at [choiceIndex].
  factory CoachAnswer.fromChoice(NChoiceQuestion question, int choiceIndex) {
    String plainText(List<FuriText> parts) =>
        parts.map((part) => part.text).join();

    return CoachAnswer(
      question: plainText(question.furiSentenceWith(choiceIndex)),
      correctAnswer:
          plainText(question.furiChoice(question.correctAnswerIndex)),
      givenAnswer: plainText(question.furiChoice(choiceIndex)),
      testedAbilities: question.testedAbilities,
    );
  }

  bool get isCorrect => givenAnswer == correctAnswer;

  Map<String, dynamic> toJson() => {
        'Question': question,
        'CorrectAnswer': correctAnswer,
        'GivenAnswer': givenAnswer,
        if (testedAbilities.isNotEmpty) 'TestedAbilities': testedAbilities,
      };
}

/// Response body of `POST /api/coach/analyze`.
class CoachFeedback {
  final List<FuriText> feedback;

  const CoachFeedback({required this.feedback});

  factory CoachFeedback.fromJson(Map<String, dynamic> json) {
    final feedback = json['feedback'];
    if (feedback is! String) {
      throw FormatException(
          'Expected "feedback" to be a string, got: $feedback');
    }

    final asFuriTexts = FuriganaService.formattedStringToFuriTexts(feedback);
    return CoachFeedback(feedback: asFuriTexts);
  }
}
