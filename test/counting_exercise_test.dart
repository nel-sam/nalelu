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
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('starts a fresh session instead of restoring saved progress', () async {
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

    final session = CountExerciseSession(
      itemCount: 3,
      categories: CountCategory.values,
    );
    await session.initialize();

    expect(session.currentIndex, 0);
    expect(session.activeState.userInput, isEmpty);
    expect(session.activeState.attempt.usedHint, isFalse);
    expect(session.activeState.attempt.completionHandled, isFalse);
  });

  test('clearing keeps the hint so the answer stays hinted', () async {
    final session = CountExerciseSession(
      itemCount: 3,
      categories: CountCategory.values,
    );
    await session.initialize();

    session.activeState.attempt.useHint(CountExerciseState.answerKey);
    session.updateAnswer(session.activeState.expectedAnswer);
    session.markCompleted();
    session.clearInput();

    expect(session.activeState.userInput, isEmpty);
    expect(session.activeState.attempt.usedHint, isTrue);
    expect(session.activeState.attempt.completionHandled, isTrue);
  });

  test('stops at the last question instead of wrapping around', () async {
    final session = CountExerciseSession(
      itemCount: 3,
      categories: CountCategory.values,
    );
    await session.initialize();

    session.setNext();
    session.setNext();
    expect(session.currentIndex, 2);
    expect(session.isLast, isTrue);

    session.setNext();
    expect(session.currentIndex, 2);
  });

  test('saves the session for later analysis', () async {
    final session = CountExerciseSession(
      itemCount: 3,
      categories: CountCategory.values,
    );
    await session.initialize();

    session.updateAnswer('じゅう');
    session.activeState.attempt.useHint(CountExerciseState.answerKey);
    await session.save();

    final preferences = await SharedPreferences.getInstance();
    final saved = jsonDecode(
      preferences.getString('counting_exercise_session') ?? '{}',
    ) as Map<String, dynamic>;
    expect(saved['itemCount'], 3);
    expect(saved['currentIndex'], 0);
    final states = saved['states'] as List<dynamic>;
    expect(states, hasLength(1));
    final state = states.first as Map<String, dynamic>;
    expect(state['userInput'], 'じゅう');
    expect(
      (state['attempt'] as Map<String, dynamic>)['hintedKeys'],
      [CountExerciseState.answerKey],
    );
  });

  test('uses the correct kana reading for thirteen books', () {
    expect(CountGenerator.getNumberOfBooksAnswerList(13).first, 'じゅうさんさつ');
  });

  testWidgets('matches Kanji green feedback for a correct prefix',
      (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: _answerEntry(value: 'あ'),
          ),
        ),
      ),
    );

    expect(find.byKey(const ValueKey('universal-text-input-dot-0')),
        findsOneWidget);
    expect(find.byKey(const ValueKey('universal-text-input-dot-1')),
        findsOneWidget);
    expect(find.byKey(const ValueKey('universal-text-input-dot-2')),
        findsOneWidget);
    expect(_entryBorderColor(tester), theme.colorScheme.tertiary);
    expect(_dotColor(tester, 0), theme.colorScheme.primary);
    expect(find.byType(NaUniversalTextInputWrapper), findsOneWidget);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      theme.colorScheme.tertiary,
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).cursorColor,
      theme.colorScheme.primary,
    );
    expect(_dotColor(tester, 1), theme.colorScheme.outlineVariant);
  });

  testWidgets('matches Kanji empty answer field colors', (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: _answerEntry(value: ''),
        ),
      ),
    );

    final entry = _entryContainer(tester);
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
          body: _answerEntry(value: 'お'),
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
          body: _answerEntry(value: 'あいう'),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsOneWidget);
    expect(_entryBorderColor(tester), theme.colorScheme.tertiary);
    expect(_dotColor(tester, 2), theme.colorScheme.tertiary);
  });

  testWidgets('shows a wrong answer as incorrect even after a hint',
      (tester) async {
    final theme = naleluLightTheme;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: _answerEntry(value: 'お', usedHint: true),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsNothing);
    expect(_entryBorderColor(tester), theme.colorScheme.primary);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      theme.colorScheme.onSurface,
    );
    expect(_dotColor(tester, 0), theme.colorScheme.primary);
  });

  testWidgets('keeps hinted answers gold and without a check badge',
      (tester) async {
    final theme = naleluLightTheme;
    final hintedColor = theme.extension<NaleluThemeColors>()!.hintedCorrect;
    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: _answerEntry(value: 'あいう', usedHint: true),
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
            body: _answerEntry(value: '', answer: 'あ'),
          ),
        ),
      ),
    );

    final tickerModes = tester.widgetList<TickerMode>(
      find.descendant(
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
                isLast: false,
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
          'universal-text-input-dot-${state.expectedAnswer.runes.length - 1}',
        ),
      ),
      findsOneWidget,
    );
  });
}

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(
    find.byKey(ValueKey('universal-text-input-dot-$index')),
  );
  return (dot.decoration! as BoxDecoration).color;
}

Color _entryBorderColor(WidgetTester tester) {
  final entry = _entryContainer(tester);
  return (entry.decoration! as BoxDecoration).border!.top.color;
}

Container _entryContainer(WidgetTester tester) {
  return tester.widget<Container>(
    find
        .descendant(
          of: find.byKey(const ValueKey('counting-answer-entry')),
          matching: find.byType(Container),
        )
        .first,
  );
}

Widget _answerEntry({
  required String value,
  String answer = 'あいう',
  bool usedHint = false,
}) {
  final state = CountExerciseState(
    icon: Icons.pets,
    categoryKey: 'small_animals',
    label: 'Small animals',
    count: 1,
    correctAnswers: [answer],
    counter: '匹',
    isSino: true,
  )..userInput = value;
  if (usedHint) state.attempt.useHint(CountExerciseState.answerKey);

  return CountingExerciseStateArea(
    state: state,
    canGoPrevious: false,
    isLast: false,
    onPrevious: () {},
    onClear: () {},
    onNext: () {},
    onAnswerChanged: (_) {},
    onHintUsed: () {},
  );
}
