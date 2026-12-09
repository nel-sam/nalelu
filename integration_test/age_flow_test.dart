import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/age/age_exercise_state.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';
import 'package:nalelu/widgets/suuji_exercise/age/age_exercise.dart';
import 'package:provider/provider.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

/// Matches the question count the Numbers menu opens Age with.
const _itemCount = 10;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the hero shows the age to read', (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    expect(find.text('1 / $_itemCount'), findsOneWidget);
    final hero = find.byKey(const ValueKey('age-balloons-hero'));
    expect(
      find.descendant(of: hero, matching: find.text(question.kanjiAge)),
      findsOneWidget,
    );
    expect(
      find.descendant(of: hero, matching: find.text('${question.age}')),
      findsOneWidget,
    );
  });

  testWidgets('a correct reading shows the reward and moves on',
      (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);
    await typeSlowly(
      tester,
      answerInput(),
      _reading(question),
      feedbackWhileTyping: AnswerFeedback.onTrack,
    );
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.correct);

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('age_correct_message'),
    );
    await continueFromRewardSheet(tester, NA.t('next'));
    await _waitForPosition(tester, 1);
    expect(_activeQuestion(tester), isNot(same(question)));
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);
  });

  testWidgets('the kanji form is accepted too', (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    await typeSlowly(tester, answerInput(), question.kanjiAge);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.correct);
    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('age_correct_message'),
    );
  });

  testWidgets('a wrong answer gets no reward and is kept when coming back',
      (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    // No age reading starts with ん.
    await typeSlowly(tester, answerInput(), 'んん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);
    expect(find.byType(ExerciseRewardSheet), findsNothing);

    await tapAndSettle(tester, find.text(NA.t('next')));
    await _waitForPosition(tester, 1);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);

    await tapAndSettle(tester, find.byTooltip(NA.t('previous')));
    await _waitForPosition(tester, 0);
    expect(_activeQuestion(tester), same(question));
    expect(question.userInput, 'んん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);
  });

  testWidgets('leaving a wrong answer behind still counts after fixing it',
      (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    await typeSlowly(tester, answerInput(), 'ん');
    await leaveAnswerInput(tester);
    expect(question.attempt.hadIncorrectAnswer, isTrue);

    await typeSlowly(tester, answerInput(), _reading(question));

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('age_corrected_message'),
    );
  });

  testWidgets('a hint stays counted after Clear', (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    await tapHint(tester, answerInput());
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedOnTrack);

    await tapAndSettle(tester, clearButton());
    await pumpUntilFound(tester, _inputWithValue(''));
    expect(question.attempt.isHinted(AgeExerciseState.answerKey), isTrue);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);

    await typeSlowly(
      tester,
      answerInput(),
      _reading(question),
      feedbackWhileTyping: AnswerFeedback.hintedOnTrack,
    );
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedCorrect);

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('age_hint_used_message'),
    );
  });

  testWidgets('hints alone can complete the age', (tester) async {
    await _openAge(tester);
    final question = _activeQuestion(tester);

    final length = _reading(question).runes.length;
    for (var i = 0; i < length; i++) {
      if (i > 0) {
        expectAnswerFeedback(
          tester,
          answerInput(),
          AnswerFeedback.hintedOnTrack,
        );
      }
      await tapHint(tester, answerInput());
    }
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedCorrect);

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('age_hint_used_message'),
    );
  });

  testWidgets('Finish on the last question returns to the Numbers menu',
      (tester) async {
    await _openAge(tester);
    expect(find.byTooltip(NA.t('previous')), findsOneWidget);

    for (var index = 1; index < _itemCount; index++) {
      await tapAndSettle(tester, find.text(NA.t('next')));
      await _waitForPosition(tester, index);
    }
    expect(find.text(NA.t('next')), findsNothing);

    await tapAndSettle(tester, find.text(NA.t('finish_session')));
    await pumpUntil(
      tester,
      () => find.byType(AgeExercise).evaluate().isEmpty,
      description: 'Age exercise to close',
    );
    expect(find.byType(NumbersMenu), findsOneWidget);
  });
}

Future<void> _openAge(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('age')),
  );
  await pumpUntilFound(tester, find.text('1 / $_itemCount'));
}

AgeExerciseState _activeQuestion(WidgetTester tester) {
  final nav = Provider.of<ExerciseNavNotifier>(
    tester.element(find.byType(UniversalTextInput)),
    listen: false,
  );
  return nav.getActive() as AgeExerciseState;
}

/// The hiragana reading; hints spell this one out.
String _reading(AgeExerciseState question) => question.correctAnswers.first;

Finder _inputWithValue(String value) => find.byWidgetPredicate(
      (widget) => widget is UniversalTextInput && widget.value == value,
    );

/// Next, Previous and Clear rebuild the screen after a debounce, so wait for
/// the position label instead of settling.
Future<void> _waitForPosition(WidgetTester tester, int index) => pumpUntilFound(
      tester,
      find.text('${index + 1} / $_itemCount'),
    );
