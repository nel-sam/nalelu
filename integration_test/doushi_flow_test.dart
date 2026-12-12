import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_answer_cell.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a perfect run records progress and moves to the next verb',
      (tester) async {
    await _openTodaysSession(tester);
    final verb = _activeVerb(tester);
    final forms = verb.forms;

    for (final (index, form) in forms.indexed) {
      await typeSlowly(
        tester,
        answerInput(),
        form.answer.kanaWord,
        feedbackWhileTyping: AnswerFeedback.onTrack,
      );
      _expectCell(tester, form, solved: true, hinted: false);
      final isLastForm = index == forms.length - 1;
      // Solving a form moves to the next one, which starts empty; the last
      // one stays on screen as solved.
      expectAnswerFeedback(
        tester,
        answerInput(),
        isLastForm ? AnswerFeedback.correct : AnswerFeedback.empty,
      );
    }

    expect(verb.attempt.usedHint, isFalse);
    expect(verb.attempt.hadIncorrectAnswer, isFalse);
    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t(
        'doushi_complete_message',
        inserts: [forms.length.toString(), verb.doushi.infinitive],
      ),
    );
    final store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount(verb.doushi.infinitive), 1);

    await continueFromRewardSheet(tester, NA.t('next_verb'));
    await pumpUntil(
      tester,
      () => _activeVerb(tester).doushi.infinitive != verb.doushi.infinitive,
      description: 'the next verb',
    );
  });

  testWidgets(
      'a wrong answer shows as incorrect while typing and blocks mastery',
      (tester) async {
    await _openTodaysSession(tester);
    final verb = _activeVerb(tester);
    final forms = verb.forms;
    final first = forms[0];
    final second = forms[1];

    // Same as Kanji and Counting: red as soon as it can't be right.
    await typeSlowly(tester, answerInput(), 'ん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);

    // Leaving the form with a wrong answer is what costs the mastery.
    await _selectForm(tester, second);
    expect(verb.attempt.hadIncorrectAnswer, isTrue);
    await _selectForm(tester, first);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);

    for (final form in forms) {
      if (verb.activeFormKey != form.key) await _selectForm(tester, form);
      await typeSlowly(tester, answerInput(), form.answer.kanaWord);
    }

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('doushi_imperfect_message'),
    );
    final store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount(verb.doushi.infinitive), 0);
  });

  testWidgets('a hint stays counted after deleting the text', (tester) async {
    await _openTodaysSession(tester);
    final verb = _activeVerb(tester);
    final forms = verb.forms;
    final first = forms.first;

    await tapHint(tester);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.hintedOnTrack);

    await deleteText(tester, answerInput());
    expect(verb.getUserInput(first.key), isEmpty);
    expect(verb.attempt.usedHint, isTrue);
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);

    // Typing the hinted form again still shows the hint palette.
    await typeSlowly(
      tester,
      answerInput(),
      first.answer.kanaWord,
      feedbackWhileTyping: AnswerFeedback.hintedOnTrack,
    );
    _expectCell(tester, first, solved: true, hinted: true);

    for (final form in forms.skip(1)) {
      await typeSlowly(
        tester,
        answerInput(),
        form.answer.kanaWord,
        feedbackWhileTyping: AnswerFeedback.onTrack,
      );
      _expectCell(tester, form, solved: true, hinted: false);
    }

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('hint_used_mastery_unchanged'),
    );
    final store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount(verb.doushi.infinitive), 0);
  });
}

Future<void> _openTodaysSession(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('verbs')),
  );
  await tapAndSettle(tester, find.text(NA.t('start')));
}

DoushiExerciseState _activeVerb(WidgetTester tester) => tester
    .widget<DoushiExerciseStateArea>(find.byType(DoushiExerciseStateArea))
    .state;

Finder _cell(DoushiPracticeForm form) =>
    find.byKey(ValueKey('doushi-cell-${form.key}'));

Future<void> _selectForm(WidgetTester tester, DoushiPracticeForm form) async {
  await tapAndSettle(tester, _cell(form));
  await pause(tester);
}

/// Checks a conjugation cell's fill: green when solved on its own, gold when
/// solved with a hint.
void _expectCell(
  WidgetTester tester,
  DoushiPracticeForm form, {
  required bool solved,
  required bool hinted,
}) {
  final cell = _cell(form);
  final colors = Theme.of(tester.element(cell)).colorScheme;
  final fill = tester
      .widget<Material>(
        find.descendant(of: cell, matching: find.byType(Material)).first,
      )
      .color;
  final expected = !solved
      ? colors.surfaceContainerLow
      : hinted
          ? colors.secondaryContainer
          : colors.tertiaryContainer;
  expect(fill, expected, reason: '${form.key} cell');
  expect(tester.widget<DoushiAnswerCell>(cell).isHinted, hinted);
}
