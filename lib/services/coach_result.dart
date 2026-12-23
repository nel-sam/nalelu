import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/coach/coach_questions.dart';
import 'package:nalelu/services/furigana_service.dart';

/// One answered question, serialized as an item of the `Results` array
/// sent to `POST /api/coach/analyze`.
class CoachAnswer {
  final String question;
  final String correctAnswer;
  final String givenAnswer;

  const CoachAnswer({
    required this.question,
    required this.correctAnswer,
    required this.givenAnswer,
  });

  /// The answer given by picking the choice at [choiceIndex].
  factory CoachAnswer.fromChoice(CoachQuestion question, int choiceIndex) {
    String plainText(List<FuriText> parts) =>
        parts.map((part) => part.text).join();

    return CoachAnswer(
      question: plainText(question.sentenceWith(choiceIndex)),
      correctAnswer: plainText(question.choices[question.correctAnswerIndex]),
      givenAnswer: plainText(question.choices[choiceIndex]),
    );
  }

  bool get isCorrect => givenAnswer == correctAnswer;

  Map<String, dynamic> toJson() => {
        'Question': question,
        'CorrectAnswer': correctAnswer,
        'GivenAnswer': givenAnswer,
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
