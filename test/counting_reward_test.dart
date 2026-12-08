import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // LocalJsonLocalization loads its JSON through rootBundle with real async
  // I/O, which only completes for the first testWidgets in a file. Loading
  // the same JSON into MapLocalization keeps every test synchronous.
  setUpAll(() {
    MapLocalization.delegate.translations = {
      const Locale('en', 'US'): jsonDecode(
        File('lib/i18n/en_US.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    };
  });

  /// Opens CountingExercise on top of a placeholder route so that finishing
  /// the session has somewhere to pop back to.
  Future<CountStudyStore> pumpCountingExercise(
    WidgetTester tester, {
    Iterable<CountCategory> categories = CountCategory.values,
  }) async {
    SharedPreferences.setMockInitialValues({});
    final store = await CountStudyStore.load();

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => CountingExercise(
                    store: store,
                    categories: categories,
                  ),
                ),
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
    return store;
  }

  Future<void> skipQuestions(WidgetTester tester, int count) async {
    for (var i = 0; i < count; i++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
  }

  testWidgets('counts a perfect answer as correct and a skipped one as wrong',
      (tester) async {
    final store = await pumpCountingExercise(
      tester,
      categories: {CountCategory.books},
    );

    final first = tester.widget<CountingExerciseStateArea>(
      find.byType(CountingExerciseStateArea),
    );
    await tester.enterText(find.byType(TextField), first.state.expectedAnswer);
    await tester.pumpAndSettle();
    expect(store.answerCount(CountCategory.books), 1);
    await tester.tap(
      find.descendant(
        of: find.byType(ExerciseRewardSheet),
        matching: find.text('Next'),
      ),
    );
    await tester.pumpAndSettle();

    await skipQuestions(tester, 1);
    expect(store.answerCount(CountCategory.books), 2);

    // Going back with Previous is free: the third question isn't counted...
    await tester.tap(find.byTooltip('Previous'));
    await tester.pumpAndSettle();
    expect(store.answerCount(CountCategory.books), 2);
    // ...and skipping the second again never counts it twice.
    await skipQuestions(tester, 1);
    expect(store.answerCount(CountCategory.books), 2);

    // Questions 3 to 10 make 10 answers, 1 of them correct.
    await skipQuestions(tester, 8);
    expect(store.answerCount(CountCategory.books), 10);
    expect(store.percentCorrect(CountCategory.books), 10);
  });

  testWidgets('going back with Previous never counts against a question',
      (tester) async {
    final store = await pumpCountingExercise(
      tester,
      categories: {CountCategory.people},
    );

    // Look at the second question, go back, then return and answer it.
    await skipQuestions(tester, 1);
    await tester.tap(find.byTooltip('Previous'));
    await tester.pumpAndSettle();
    await skipQuestions(tester, 1);
    expect(store.answerCount(CountCategory.people), 1);

    final second = tester.widget<CountingExerciseStateArea>(
      find.byType(CountingExerciseStateArea),
    );
    await tester.enterText(find.byType(TextField), second.state.expectedAnswer);
    await tester.pumpAndSettle();
    expect(second.state.attempt.outcome, AttemptOutcome.perfect);
    await tester.tap(
      find.descendant(
        of: find.byType(ExerciseRewardSheet),
        matching: find.text('Next'),
      ),
    );
    await tester.pumpAndSettle();

    await skipQuestions(tester, 8);
    expect(store.answerCount(CountCategory.people), 10);
    expect(store.percentCorrect(CountCategory.people), 10);
  });

  testWidgets('counts a hinted answer as wrong', (tester) async {
    final store = await pumpCountingExercise(
      tester,
      categories: {CountCategory.slices},
    );

    final hintButton = find.byKey(
      const ValueKey('universal-text-input-hint-button-circle'),
    );
    while (find.byType(ExerciseRewardSheet).evaluate().isEmpty) {
      await tester.tap(hintButton);
      await tester.pumpAndSettle();
    }
    await tester.tap(
      find.descendant(
        of: find.byType(ExerciseRewardSheet),
        matching: find.text('Next'),
      ),
    );
    await tester.pumpAndSettle();
    await skipQuestions(tester, 9);

    expect(store.answerCount(CountCategory.slices), 10);
    expect(store.percentCorrect(CountCategory.slices), 0);
  });

  testWidgets('shows the shared Nice reward after an unhinted correct answer',
      (tester) async {
    await pumpCountingExercise(tester);

    final answer = tester.widget<CountingExerciseStateArea>(
      find.byType(CountingExerciseStateArea),
    );
    await tester.enterText(
      find.byType(TextField),
      answer.state.expectedAnswer,
    );
    await tester.pumpAndSettle();

    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(find.text('Nice!'), findsOneWidget);
    expect(find.text('You got it right. Keep counting!'), findsOneWidget);

    await tester.tap(
      find.descendant(
        of: find.byType(ExerciseRewardSheet),
        matching: find.text('Next'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('2 / 12'), findsOneWidget);
  });

  testWidgets('shows the hinted reward when the hint completes the answer',
      (tester) async {
    await pumpCountingExercise(tester);

    final hintButton = find.byKey(
      const ValueKey('universal-text-input-hint-button-circle'),
    );
    for (var i = 0;
        i < 20 && find.byType(ExerciseRewardSheet).evaluate().isEmpty;
        i++) {
      await tester.tap(hintButton);
      await tester.pumpAndSettle();
    }

    final sheet = tester.widget<ExerciseRewardSheet>(
      find.byType(ExerciseRewardSheet),
    );
    expect(
      sheet.backgroundColor,
      Theme.of(tester.element(find.byType(ExerciseRewardSheet)))
          .colorScheme
          .secondaryContainer,
    );
    expect(
      find.text('You used a hint. Try the next one on your own!'),
      findsOneWidget,
    );
  });

  testWidgets('finishes the session after the last question', (tester) async {
    await pumpCountingExercise(tester);

    for (var index = 1; index < CountingExercise.itemCount; index++) {
      await tester.tap(find.text('Next'));
      await tester.pumpAndSettle();
    }
    expect(find.text('12 / 12'), findsOneWidget);

    final answer = tester.widget<CountingExerciseStateArea>(
      find.byType(CountingExerciseStateArea),
    );
    await tester.enterText(
      find.byType(TextField),
      answer.state.expectedAnswer,
    );
    await tester.pumpAndSettle();

    final finishButton = find.descendant(
      of: find.byType(ExerciseRewardSheet),
      matching: find.text('Finish session'),
    );
    expect(finishButton, findsOneWidget);
    await tester.tap(finishButton);
    await tester.pumpAndSettle();

    expect(find.byType(CountingExercise), findsNothing);
  });
}
