import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise.dart';
import 'package:provider/provider.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a correct time shows the reward and moves on', (tester) async {
    await _openJikan(tester);
    final question = _activeQuestion(tester);

    for (final (unit, answer) in _answers(question)) {
      expectAnswerFeedback(tester, _input(unit), AnswerFeedback.empty);
      await typeSlowly(
        tester,
        _input(unit),
        answer,
        feedbackWhileTyping: AnswerFeedback.onTrack,
      );
      expectAnswerFeedback(tester, _input(unit), AnswerFeedback.correct);
    }

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('jikan_correct_message'),
    );
    await continueFromRewardSheet(tester, NA.t('next'));
    await _waitForPosition(tester, 1);
  });

  testWidgets('a wrong answer gets no reward and is kept when coming back',
      (tester) async {
    await _openJikan(tester);
    final question = _activeQuestion(tester);

    // No hour reading starts with ん.
    await typeSlowly(tester, _input('時'), 'んん');
    expectAnswerFeedback(tester, _input('時'), AnswerFeedback.incorrect);
    expect(find.byType(ExerciseRewardSheet), findsNothing);

    await tapAndSettle(tester, find.text(NA.t('next')));
    await _waitForPosition(tester, 1);
    expectAnswerFeedback(tester, _input('時'), AnswerFeedback.empty);

    await tapAndSettle(tester, find.byTooltip(NA.t('previous')));
    await _waitForPosition(tester, 0);
    expect(_activeQuestion(tester), same(question));
    expect(question.userHour, 'んん');
    expectAnswerFeedback(tester, _input('時'), AnswerFeedback.incorrect);
  });

  testWidgets('leaving a wrong answer behind still counts after fixing it',
      (tester) async {
    await _openJikan(tester);
    final question = _activeQuestion(tester);

    await typeSlowly(tester, _input('時'), 'ん');
    await leaveAnswerInput(tester);
    expect(question.attempt.hadIncorrectAnswer, isTrue);

    for (final (unit, answer) in _answers(question)) {
      await typeSlowly(tester, _input(unit), answer);
    }

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('jikan_corrected_message'),
    );
  });

  testWidgets('a hint stays counted after Clear', (tester) async {
    await _openJikan(tester);
    final question = _activeQuestion(tester);

    await tapHint(tester, _input('時'));
    expectAnswerFeedback(tester, _input('時'), AnswerFeedback.hintedOnTrack);

    await tapAndSettle(tester, clearButton());
    await pumpUntilFound(tester, _inputWithValue('時', ''));
    expect(question.attempt.isHinted('hour'), isTrue);
    expectAnswerFeedback(tester, _input('時'), AnswerFeedback.empty);

    // The hinted hour keeps the hint palette, minutes and seconds stay green.
    for (final (unit, answer) in _answers(question)) {
      final hinted = unit == '時';
      await typeSlowly(
        tester,
        _input(unit),
        answer,
        feedbackWhileTyping:
            hinted ? AnswerFeedback.hintedOnTrack : AnswerFeedback.onTrack,
      );
      expectAnswerFeedback(
        tester,
        _input(unit),
        hinted ? AnswerFeedback.hintedCorrect : AnswerFeedback.correct,
      );
    }

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('jikan_hint_used_message'),
    );
  });

  testWidgets('hints alone can complete the time', (tester) async {
    await _openJikan(tester);
    final question = _activeQuestion(tester);

    for (final (unit, answer) in _answers(question)) {
      for (var i = 0; i < answer.runes.length; i++) {
        if (i > 0) {
          expectAnswerFeedback(
            tester,
            _input(unit),
            AnswerFeedback.hintedOnTrack,
          );
        }
        await tapHint(tester, _input(unit));
      }
      expectAnswerFeedback(tester, _input(unit), AnswerFeedback.hintedCorrect);
    }

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('jikan_hint_used_message'),
    );
  });
}

Future<void> _openJikan(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('time')),
  );
}

JikanExerciseState _activeQuestion(WidgetTester tester) {
  final nav = Provider.of<ExerciseNavNotifier>(
    tester.element(find.byType(UniversalTextInput).first),
    listen: false,
  );
  return nav.getActive() as JikanExerciseState;
}

/// The answer each field accepts, top to bottom.
List<(String, String)> _answers(JikanExerciseState question) => [
      ('時', question.correctHours.first),
      ('分', question.correctMins.first),
      ('秒', question.correctSecs.first),
    ];

Finder _input(String unit) => find.descendant(
      of: find.byKey(ValueKey('jikan-field-$unit')),
      matching: find.byType(UniversalTextInput),
    );

Finder _inputWithValue(String unit, String value) => find.descendant(
      of: find.byKey(ValueKey('jikan-field-$unit')),
      matching: find.byWidgetPredicate(
        (widget) => widget is UniversalTextInput && widget.value == value,
      ),
    );

/// Next, Previous and Clear rebuild the screen after a debounce, so wait for
/// the position label instead of settling.
Future<void> _waitForPosition(WidgetTester tester, int index) => pumpUntilFound(
      tester,
      find.text('${index + 1} / ${JikanExercise.itemCount}'),
    );
