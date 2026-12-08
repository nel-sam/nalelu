import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

AnswerField _field(String value, {String key = 'a'}) =>
    (key: key, value: value, correctValues: ['あう']);

void main() {
  test('starts perfect and counts toward mastery', () {
    final attempt = AnswerAttempt();
    expect(attempt.outcome, AttemptOutcome.perfect);
    expect(attempt.countsTowardMastery, isTrue);
  });

  test('a hint makes it hinted', () {
    final attempt = AnswerAttempt()..useHint('a');
    expect(attempt.isHinted('a'), isTrue);
    expect(attempt.isHinted('b'), isFalse);
    expect(attempt.outcome, AttemptOutcome.hinted);
    expect(attempt.countsTowardMastery, isFalse);
  });

  test('leaving a field with a wrong answer makes it corrected', () {
    final attempt = AnswerAttempt()..leaveField(_field('ん'));
    expect(attempt.outcome, AttemptOutcome.corrected);
    expect(attempt.countsTowardMastery, isFalse);
  });

  test('leaving a field that is empty, correct or on track is fine', () {
    final attempt = AnswerAttempt()
      ..leaveField(_field(''))
      ..leaveField(_field('あう'));
    expect(attempt.outcome, AttemptOutcome.perfect);

    // On track but unfinished still counts as wrong once you leave it.
    attempt.leaveField(_field('あ'));
    expect(attempt.outcome, AttemptOutcome.corrected);
  });

  test('leaving the question counts empty fields too', () {
    final attempt = AnswerAttempt()
      ..leaveQuestion([_field('あう'), _field('', key: 'b')]);
    expect(attempt.outcome, AttemptOutcome.corrected);
  });

  test('nothing counts against a completed attempt', () {
    final attempt = AnswerAttempt()
      ..completionHandled = true
      ..leaveField(_field('ん'))
      ..leaveQuestion([_field('')]);
    expect(attempt.outcome, AttemptOutcome.perfect);
  });

  test('a hint outranks a wrong answer', () {
    final attempt = AnswerAttempt()
      ..leaveField(_field('ん'))
      ..useHint('a');
    expect(attempt.outcome, AttemptOutcome.hinted);
    expect(attempt.hadIncorrectAnswer, isTrue);
  });

  test('round-trips through JSON', () {
    final attempt = AnswerAttempt()
      ..useHint('a')
      ..leaveField(_field('ん', key: 'b'))
      ..completionHandled = true;
    final restored = AnswerAttempt.fromJson(attempt.toJson());
    expect(restored.isHinted('a'), isTrue);
    expect(restored.hadIncorrectAnswer, isTrue);
    expect(restored.completionHandled, isTrue);
    expect(
        () => AnswerAttempt.fromJson({'hintedKeys': 1}), throwsFormatException);
  });
}
