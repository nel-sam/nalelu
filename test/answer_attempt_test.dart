import 'package:flutter_test/flutter_test.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';

NAnswerField _field(String value, {String key = 'a'}) =>
    (key: key, value: value, correctValues: ['あう']);

void main() {
  test('starts perfect and counts toward mastery', () {
    final attempt = NAnswerAttempt();
    expect(attempt.outcome, NAttemptOutcome.perfect);
    expect(attempt.countsTowardMastery, isTrue);
  });

  test('a hint makes it hinted', () {
    final attempt = NAnswerAttempt()..useHint('a');
    expect(attempt.isHinted('a'), isTrue);
    expect(attempt.isHinted('b'), isFalse);
    expect(attempt.outcome, NAttemptOutcome.hinted);
    expect(attempt.countsTowardMastery, isFalse);
  });

  test('leaving a field with a wrong answer makes it corrected', () {
    final attempt = NAnswerAttempt()..leaveField(_field('ん'));
    expect(attempt.outcome, NAttemptOutcome.corrected);
    expect(attempt.countsTowardMastery, isFalse);
  });

  test('leaving a field that is empty, correct or on track is fine', () {
    final attempt = NAnswerAttempt()
      ..leaveField(_field(''))
      ..leaveField(_field('あ'))
      ..leaveField(_field('あう'));
    expect(attempt.outcome, NAttemptOutcome.perfect);
  });

  test('moving on from an on-track but unfinished answer counts', () {
    final attempt = NAnswerAttempt()..leaveQuestion([_field('あ')]);
    expect(attempt.outcome, NAttemptOutcome.corrected);
  });

  test('a hint goes to the last used field, or the first unfinished one', () {
    final attempt = NAnswerAttempt();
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
    final attempt = NAnswerAttempt()
      ..leaveQuestion([_field('あう'), _field('', key: 'b')]);
    expect(attempt.outcome, NAttemptOutcome.corrected);
  });

  test('nothing counts against a completed attempt', () {
    final attempt = NAnswerAttempt()
      ..completionHandled = true
      ..leaveField(_field('ん'))
      ..leaveQuestion([_field('')]);
    expect(attempt.outcome, NAttemptOutcome.perfect);
  });

  test('a hint outranks a wrong answer', () {
    final attempt = NAnswerAttempt()
      ..leaveField(_field('ん'))
      ..useHint('a');
    expect(attempt.outcome, NAttemptOutcome.hinted);
    expect(attempt.hadIncorrectAnswer, isTrue);
  });

  test('round-trips through JSON', () {
    final attempt = NAnswerAttempt()
      ..useHint('a')
      ..leaveField(_field('ん', key: 'b'))
      ..completionHandled = true;
    final restored = NAnswerAttempt.fromJson(attempt.toJson());
    expect(restored.isHinted('a'), isTrue);
    expect(restored.hadIncorrectAnswer, isTrue);
    expect(restored.completionHandled, isTrue);
    expect(
        () => NAnswerAttempt.fromJson({'hintedKeys': 1}), throwsFormatException);
  });
}
