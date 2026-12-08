import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

/// One answer field of a question: what the user typed and what is accepted.
typedef AnswerField = ({String key, String value, List<String> correctValues});

enum AttemptOutcome { perfect, hinted, corrected }

/// The rules every exercise uses to judge one question.
///
/// - Using a hint on any field makes the attempt [AttemptOutcome.hinted].
/// - Leaving a field that holds a wrong answer, or moving on to the next
///   question while any field is unfinished, makes it
///   [AttemptOutcome.corrected]. Going back to an earlier question doesn't
///   count as leaving: exercises only call [leaveQuestion] on Next.
/// - Clearing the typed answers resets neither, so Clear can't turn an
///   assisted or imperfect attempt into a perfect one.
/// - Only a perfect attempt counts toward mastery.
class AnswerAttempt {
  AnswerAttempt();

  final Set<String> _hintedKeys = {};
  final Set<String> _incorrectKeys = {};
  bool completionHandled = false;

  bool get usedHint => _hintedKeys.isNotEmpty;
  bool get hadIncorrectAnswer => _incorrectKeys.isNotEmpty;

  AttemptOutcome get outcome => usedHint
      ? AttemptOutcome.hinted
      : hadIncorrectAnswer
          ? AttemptOutcome.corrected
          : AttemptOutcome.perfect;

  bool get countsTowardMastery => outcome == AttemptOutcome.perfect;

  bool isHinted(String key) => _hintedKeys.contains(key);

  void useHint(String key) => _hintedKeys.add(key);

  /// Focus left [field]. A wrong answer left behind counts against the
  /// attempt; an empty field doesn't, the user may just be moving around.
  void leaveField(AnswerField field) {
    if (field.value.isEmpty) return;
    _markIfUnfinished(field);
  }

  /// The user moved on to the next question. Every unfinished field counts,
  /// empty ones included, so skipping and coming back isn't a perfect run.
  void leaveQuestion(Iterable<AnswerField> fields) {
    for (final field in fields) {
      _markIfUnfinished(field);
    }
  }

  void _markIfUnfinished(AnswerField field) {
    if (completionHandled) return;
    final status = universalTextInputStatus(
      value: field.value,
      correctValues: field.correctValues,
    );
    if (status != UniversalTextInputStatus.correct) {
      _incorrectKeys.add(field.key);
    }
  }

  Map<String, Object?> toJson() => {
        'hintedKeys': _hintedKeys.toList(),
        'incorrectKeys': _incorrectKeys.toList(),
        'completionHandled': completionHandled,
      };

  /// Throws [FormatException] for anything that isn't a saved attempt.
  factory AnswerAttempt.fromJson(Object? json) {
    if (json is! Map<String, dynamic>) {
      throw const FormatException('Invalid saved answer attempt.');
    }
    final hintedKeys = json['hintedKeys'];
    final incorrectKeys = json['incorrectKeys'];
    final completionHandled = json['completionHandled'];
    if (hintedKeys is! List ||
        !hintedKeys.every((key) => key is String) ||
        incorrectKeys is! List ||
        !incorrectKeys.every((key) => key is String) ||
        completionHandled is! bool) {
      throw const FormatException('Invalid saved answer attempt.');
    }
    return AnswerAttempt()
      .._hintedKeys.addAll(hintedKeys.cast<String>())
      .._incorrectKeys.addAll(incorrectKeys.cast<String>())
      ..completionHandled = completionHandled;
  }
}
