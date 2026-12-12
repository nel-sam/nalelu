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
/// - Deleting the typed answers resets neither, so retyping can't turn an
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

  /// The field a Hint button should help with: the last one the user was in
  /// ([lastFocusedKey]), or the first unfinished one if that one is done or
  /// none was used. Null when there is nothing left to hint.
  AnswerField? hintTarget(
    Iterable<AnswerField> fields,
    String? lastFocusedKey,
  ) {
    if (completionHandled) return null;
    final unfinished = fields.where(
      (field) => _status(field) != UniversalTextInputStatus.correct,
    );
    return unfinished
            .where((field) => field.key == lastFocusedKey)
            .firstOrNull ??
        unfinished.firstOrNull;
  }

  /// Focus left [field]. A wrong answer left behind counts against the
  /// attempt. An empty field or a correct beginning doesn't: the user may be
  /// moving around or closing the keyboard to reach the Hint button.
  void leaveField(AnswerField field) {
    if (completionHandled) return;
    if (_status(field) == UniversalTextInputStatus.incorrect) {
      _incorrectKeys.add(field.key);
    }
  }

  /// The user moved on to the next question. Every unfinished field counts,
  /// empty ones included, so skipping and coming back isn't a perfect run.
  void leaveQuestion(Iterable<AnswerField> fields) {
    if (completionHandled) return;
    for (final field in fields) {
      if (_status(field) != UniversalTextInputStatus.correct) {
        _incorrectKeys.add(field.key);
      }
    }
  }

  UniversalTextInputStatus _status(AnswerField field) =>
      universalTextInputStatus(
        value: field.value,
        correctValues: field.correctValues,
      );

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
