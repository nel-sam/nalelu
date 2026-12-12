import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise_state_area.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';

import 'support/answer_input.dart';
import 'support/app.dart';

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('a perfect kanji raises mastery and moves on', (tester) async {
    await _openTodaysSession(tester);
    final kanji = _activeKanji(tester);
    final answers = kanji.kanji.phraseAnswers;

    for (final (index, answer) in answers.indexed) {
      expectAnswerFeedback(tester, answerInput(index), AnswerFeedback.empty);
      await typeSlowly(
        tester,
        answerInput(index),
        answer.answer,
        feedbackWhileTyping: AnswerFeedback.onTrack,
      );
      expectAnswerFeedback(tester, answerInput(index), AnswerFeedback.correct);
    }

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('kanji_mastery_message', inserts: ['1']),
    );
    expect(await _masteryOf(kanji), 1);

    await continueFromRewardSheet(tester, NA.t('next'));
    await _waitForIndex(tester, 1);
  });

  testWidgets('a wrong answer gets no reward and Next skips the kanji',
      (tester) async {
    await _openTodaysSession(tester);
    final kanji = _activeKanji(tester);

    // No kanji reading starts with ん.
    await typeSlowly(tester, answerInput(), 'んん');
    expectAnswerFeedback(tester, answerInput(), AnswerFeedback.incorrect);
    expect(find.byType(ExerciseRewardSheet), findsNothing);

    await tapAndSettle(tester, find.text(NA.t('next')));
    await _waitForIndex(tester, 1);
    expect(await _masteryOf(kanji), 0);
  });

  testWidgets('leaving a wrong answer behind keeps mastery unchanged',
      (tester) async {
    await _openTodaysSession(tester);
    final kanji = _activeKanji(tester);

    await typeSlowly(tester, answerInput(), 'ん');
    await leaveAnswerInput(tester);
    expect(kanji.attempt.hadIncorrectAnswer, isTrue);

    for (final (index, answer) in kanji.kanji.phraseAnswers.indexed) {
      await typeSlowly(tester, answerInput(index), answer.answer);
    }

    expectRewardSheet(
      tester,
      hinted: false,
      message: NA.t('corrected_mastery_unchanged'),
    );
    expect(await _masteryOf(kanji), 0);
  });

  testWidgets('a hint stays counted after deleting the text and keeps mastery unchanged',
      (tester) async {
    await _openTodaysSession(tester);
    final kanji = _activeKanji(tester);
    final answers = kanji.kanji.phraseAnswers;

    await tapHint(tester);
    // One hint gives one character, which can be the whole answer. A finished
    // answer is locked, so there is nothing to delete or retype then.
    final completedByHint = answers.first.answer.length == 1;
    expectAnswerFeedback(
      tester,
      answerInput(),
      completedByHint
          ? AnswerFeedback.hintedCorrect
          : AnswerFeedback.hintedOnTrack,
    );

    if (!completedByHint) {
      await deleteText(tester, answerInput());
      expect(kanji.getUserInput(_inputKey(answers.first)), isEmpty);
      expectAnswerFeedback(tester, answerInput(), AnswerFeedback.empty);
    }
    expect(kanji.attempt.usedHint, isTrue);

    // The hinted answer keeps the hint palette, the others stay green.
    for (final (index, answer) in answers.indexed) {
      final hinted = index == 0;
      if (hinted && completedByHint) continue;
      await typeSlowly(
        tester,
        answerInput(index),
        answer.answer,
        feedbackWhileTyping:
            hinted ? AnswerFeedback.hintedOnTrack : AnswerFeedback.onTrack,
      );
      expectAnswerFeedback(
        tester,
        answerInput(index),
        hinted ? AnswerFeedback.hintedCorrect : AnswerFeedback.correct,
      );
    }

    expectRewardSheet(
      tester,
      hinted: true,
      message: NA.t('hint_used_mastery_unchanged'),
    );
    expect(await _masteryOf(kanji), 0);
  });
}

Future<void> _openTodaysSession(WidgetTester tester) async {
  await startApp(tester);
  await tapAndSettle(
    tester,
    find.widgetWithText(WideMenuCard, NA.t('kanji')),
  );
  await tapAndSettle(tester, find.text(NA.t('start')));
}

KanjiExerciseStateArea _area(WidgetTester tester) =>
    tester.widget<KanjiExerciseStateArea>(find.byType(KanjiExerciseStateArea));

KanjiExerciseState _activeKanji(WidgetTester tester) => _area(tester).state;

/// Matches the key KanjiExerciseStateArea stores each answer under.
String _inputKey(PhraseAnswer answer) =>
    answer.phraseParts.map((part) => part.text).join();

Future<int> _masteryOf(KanjiExerciseState kanji) async {
  final store = await KanjiStudyStore.load();
  return store.completedPracticeCount(kanji.level, kanji.kanji.kanji);
}

/// Next rebuilds the screen after ExerciseNavNotifier's debounce.
Future<void> _waitForIndex(WidgetTester tester, int index) => pumpUntil(
      tester,
      () => _area(tester).currentIndex == index,
      description: 'kanji ${index + 1}',
    );
