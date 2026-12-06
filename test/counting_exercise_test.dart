import 'dart:convert';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/count/count_exercise_session.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/state/suuji/count/count_generator.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_answer_entry.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('restores the current question, answer, and hint state', () async {
    SharedPreferences.setMockInitialValues({
      'counting_exercise_session': jsonEncode({
        'itemCount': 3,
        'currentIndex': 0,
        'states': [
          {
            'categoryKey': 'small_animals',
            'label': 'Small animals',
            'examples': null,
            'count': 13,
            'correctAnswers': ['じゅうさんびき'],
            'counter': '匹',
            'isSino': true,
            'userInput': 'じゅう',
            'usedHint': true,
          },
        ],
      }),
    });

    final session = CountExerciseSession(itemCount: 3);
    await session.initialize();

    expect(session.activeState.count, 13);
    expect(session.activeState.counter, '匹');
    expect(session.activeState.userInput, 'じゅう');
    expect(session.activeState.usedHint, isTrue);

    session.updateAnswer('じゅうさんびき');
    expect(session.activeState.isCorrect, isFalse);
    session.markCompleted();
    await session.save();

    final restored = CountExerciseSession(itemCount: 3);
    await restored.initialize();
    expect(restored.activeState.userInput, 'じゅうさんびき');
    expect(restored.activeState.usedHint, isTrue);
    expect(restored.activeState.isCorrect, isFalse);
    expect(restored.activeState.completionHandled, isTrue);
  });

  test('uses the correct kana reading for thirteen books', () {
    expect(CountGenerator.getNumberOfBooksAnswerList(13).first, 'じゅうさんさつ');
  });

  testWidgets('shows one dot per kana and gold feedback for a correct prefix',
      (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: CountingAnswerEntry(
              answer: 'あいう',
              correctAnswers: const ['あいう'],
              value: 'あ',
              hintLabel: 'Hint',
              usedHint: false,
              onChanged: (_) {},
              onHintUsed: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const ValueKey('counting-answer-dot-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('counting-answer-dot-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('counting-answer-dot-2')), findsOneWidget);
    expect(_entryBorderColor(tester),
        theme.extension<NaleluThemeColors>()!.hintedCorrect);
    expect(_dotColor(tester, 0),
        theme.extension<NaleluThemeColors>()!.hintedCorrect);
    expect(_dotColor(tester, 1), theme.colorScheme.outlineVariant);
  });

  testWidgets('matches Kanji empty answer field colors', (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CountingAnswerEntry(
            answer: 'あいう',
            correctAnswers: const ['あいう'],
            value: '',
            hintLabel: 'Hint',
            usedHint: false,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    final entry = tester.widget<Container>(
      find.byKey(const ValueKey('counting-answer-entry')),
    );
    expect(
      (entry.decoration! as BoxDecoration).color,
      theme.colorScheme.surface,
    );
    expect(_entryBorderColor(tester), theme.colorScheme.primary);
  });

  testWidgets('matches Kanji incorrect answer border and text colors',
      (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CountingAnswerEntry(
            answer: 'あいう',
            correctAnswers: const ['あいう'],
            value: 'お',
            hintLabel: 'Hint',
            usedHint: false,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    expect(_entryBorderColor(tester), theme.colorScheme.primary);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      theme.colorScheme.onSurface,
    );
    expect(_dotColor(tester, 0), theme.colorScheme.primary);
  });

  testWidgets('uses green only for correct answers without a hint',
      (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CountingAnswerEntry(
            answer: 'あいう',
            correctAnswers: const ['あいう'],
            value: 'あいう',
            hintLabel: 'Hint',
            usedHint: false,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsOneWidget);
    expect(_entryBorderColor(tester), theme.colorScheme.tertiary);
    expect(_dotColor(tester, 2), theme.colorScheme.tertiary);
  });

  testWidgets('keeps an incorrect hinted answer neutral and gold',
      (tester) async {
    final theme = naleluLightTheme;
    final hintedColor = theme.extension<NaleluThemeColors>()!.hintedCorrect;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CountingAnswerEntry(
            answer: 'あいう',
            correctAnswers: const ['あいう'],
            value: 'お',
            hintLabel: 'Hint',
            usedHint: true,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsNothing);
    expect(_entryBorderColor(tester), hintedColor);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      hintedColor,
    );
    expect(_dotColor(tester, 0), hintedColor);
  });

  testWidgets('keeps hinted answers gold and without a check badge',
      (tester) async {
    final theme = naleluLightTheme;
    final hintedColor = theme.extension<NaleluThemeColors>()!.hintedCorrect;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: CountingAnswerEntry(
            answer: 'あいう',
            correctAnswers: const ['あいう'],
            value: 'あいう',
            hintLabel: 'Hint',
            usedHint: true,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsNothing);
    expect(_entryBorderColor(tester), hintedColor);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      hintedColor,
    );
    expect(_dotColor(tester, 2), hintedColor);
  });

  testWidgets('uses a static caret when reduce motion is enabled',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: CountingAnswerEntry(
              answer: 'あ',
              correctAnswers: const ['あ'],
              value: '',
              hintLabel: 'Hint',
              usedHint: false,
              onChanged: (_) {},
              onHintUsed: () {},
            ),
          ),
        ),
      ),
    );

    final tickerModes = tester.widgetList<TickerMode>(
      find.ancestor(
        of: find.byKey(const ValueKey('counting-answer-entry')),
        matching: find.byType(TickerMode),
      ),
    );
    expect(tickerModes.any((tickerMode) => !tickerMode.enabled), isTrue);
  });

  testWidgets('keeps instruction visible and long category name away from info',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = CountExerciseState(
      icon: Icons.edit,
      categoryKey: 'long_things',
      label: 'Long objects',
      examples: 'bottles, pens, trees',
      count: 13,
      correctAnswers: const ['じゅうさんぼん'],
      counter: '本',
      isSino: true,
    );
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: MediaQuery(
          data: MediaQueryData.fromView(tester.view)
              .copyWith(disableAnimations: true),
          child: Scaffold(
            body: Padding(
              padding: const EdgeInsets.all(24),
              child: CountingExerciseStateArea(
                state: state,
                canGoPrevious: false,
                onPrevious: () {},
                onClear: () {},
                onNext: () {},
                onAnswerChanged: (_) {},
                onHintUsed: () {},
              ),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Write the reading in hiragana'), findsOneWidget);
    expect(find.text('Long objects'), findsOneWidget);
    expect(find.text('bottles, pens, trees'), findsOneWidget);
    expect(
      tester.getRect(find.text('Long objects')).right,
      lessThan(tester.getRect(find.byTooltip('Information')).left),
    );
    expect(
      find.byKey(
        ValueKey(
            'counting-answer-dot-${state.expectedAnswer.runes.length - 1}'),
      ),
      findsOneWidget,
    );
  });
}

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(
    find.byKey(ValueKey('counting-answer-dot-$index')),
  );
  return (dot.decoration! as BoxDecoration).color;
}

Color _entryBorderColor(WidgetTester tester) {
  final entry = tester.widget<Container>(
    find.byKey(const ValueKey('counting-answer-entry')),
  );
  return (entry.decoration! as BoxDecoration).border!.top.color;
}
