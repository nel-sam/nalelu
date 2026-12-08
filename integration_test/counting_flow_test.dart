import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a correct answer shows the reward and moves on', (tester) async {
    await _openCounting(tester);
    final question = _activeQuestion(tester);

    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);
    await typeSlowly(
      tester,
      answerInput(),
      question.expectedAnswer,
      feedbackWhileTyping: AnswerFeedback.onTrack,
    );
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.correct);

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('counting_correct_message'),
    );
    await continueFromRewardSheet(tester, NA.t('next'));
    _expectPosition(1);
  });

  testWidgets('a wrong answer gets no reward and is kept when coming back',
      (tester) async {
    await _openCounting(tester);
    final question = _activeQuestion(tester);

    // No counting reading starts with ん.
    await typeSlowly(tester, answerInput(), 'んん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);
    expect(find.byType(ExerciseRewardSheet), findsNothing);

    await tapAndSettle(tester, find.text(NA.t('next')));
    _expectPosition(1);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);

    await tapAndSettle(tester, find.byTooltip(NA.t('previous')));
    _expectPosition(0);
    expect(_activeQuestion(tester), same(question));
    expect(question.userInput, 'んん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);
  });

  testWidgets('leaving a wrong answer behind still counts after fixing it',
      (tester) async {
    await _openCounting(tester);
    final question = _activeQuestion(tester);

    await typeSlowly(tester, answerInput(), 'ん');
    await leaveAnswerInput(tester);
    expect(question.attempt.hadIncorrectAnswer, isTrue);

    await typeSlowly(tester, answerInput(), question.expectedAnswer);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.correct);
    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('counting_corrected_message'),
    );
  });

  testWidgets('a hint stays counted after Clear', (tester) async {
    await _openCounting(tester);
    final question = _activeQuestion(tester);

    await tapHint(tester, answerInput());
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedOnTrack);

    await tapAndSettle(tester, clearButton());
    expect(question.userInput, isEmpty);
    expect(question.attempt.usedHint, isTrue);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);

    await typeSlowly(
      tester,
      answerInput(),
      question.expectedAnswer,
      feedbackWhileTyping: AnswerFeedback.hintedOnTrack,
    );
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedCorrect);

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('counting_hint_used_message'),
    );
  });

  testWidgets('hints alone can complete the answer', (tester) async {
    await _openCounting(tester);
    final question = _activeQuestion(tester);

    for (var i = 0; i < question.expectedAnswer.runes.length; i++) {
      if (i > 0) {
        expectAnswerFeedback(
          tester,
          answerInput(),
          AnswerFeedback.hintedOnTrack,
        );
      }
      await tapHint(tester, answerInput());
    }

    expect(question.userInput, question.expectedAnswer);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedCorrect);
    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('counting_hint_used_message'),
    );
  });
}

Future<void> _openCounting(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
  await tapAndSettle(tester, find.text(NA.t('counting')));
  // The categories screen comes first; all categories are selected.
  await tapAndSettle(tester, find.text(NA.t('start')));
}

CountExerciseState _activeQuestion(WidgetTester tester) => tester
    .widget<CountingExerciseStateArea>(find.byType(CountingExerciseStateArea))
    .state;

void _expectPosition(int index) {
  expect(
    find.text('${index + 1} / ${CountingExercise.itemCount}'),
    findsOneWidget,
  );
}
