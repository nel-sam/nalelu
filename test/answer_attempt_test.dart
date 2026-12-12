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
      ..leaveField(_field('あ'))
      ..leaveField(_field('あう'));
    expect(attempt.outcome, AttemptOutcome.perfect);
  });

  test('moving on from an on-track but unfinished answer counts', () {
    final attempt = AnswerAttempt()..leaveQuestion([_field('あ')]);
    expect(attempt.outcome, AttemptOutcome.corrected);
  });

  test('a hint goes to the last used field, or the first unfinished one', () {
    final attempt = AnswerAttempt();
    final fields = [
      _field('あう', key: 'a'),
      _field('', key: 'b'),
      _field('あ', key: 'c'),
    ];
    expect(attempt.hintTarget(fields, 'c')?.key, 'c');
    expect(attempt.hintTarget(fields, 'a')?.key, 'b');
    expect(attempt.hintTarget(fields, null)?.key, 'b');
    expect(attempt.hintTarget([_field('あう')], 'a'), isNull);

    attempt.completionHandled = true;
    expect(attempt.hintTarget(fields, 'c'), isNull);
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
