import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise_state_area.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('records once and shows the reward only after every sentence',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = KanjiExerciseState(
      level: KanjiLevel.n5,
      kanji: Kanji(
        translation: 'woman',
        kanji: '女',
        onYomi: 'ジョ',
        kunYomi: 'おんな',
        phraseAnswers: [
          PhraseAnswer(
            phraseParts: [FuriText(text: '一', furigana: '？', emphasize: true)],
            answer: 'いち',
            translation: 'One',
          ),
          PhraseAnswer(
            phraseParts: [FuriText(text: '二', furigana: '？', emphasize: true)],
            answer: 'に',
            translation: 'Two',
          ),
        ],
      ),
    );
    var completedCount = 0;
    var nextKanjiSelected = false;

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
            body: KanjiExerciseStateArea(
              state: state,
              currentIndex: 0,
              itemCount: 1,
              masteryCount: 0,
              isLastKanji: true,
              onCompleted: () async => ++completedCount,
              onPrevious: () {},
              onClear: state.clear,
              onNext: () {},
              onNextKanji: () => nextKanjiSelected = true,
            ),
          ),
        ),
      ),
    );

    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
    expect(find.byType(NaUniversalTextInputWrapper), findsNWidgets(2));
    expect(find.text('Clear'), findsNothing);
    expect(find.byTooltip('Clear'), findsOneWidget);
    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    void expectActionButtonsEnabled(bool enabled) {
      final buttonFinder = find.byType(FilledButton);
      final buttons = tester.widgetList<FilledButton>(buttonFinder);
      expect(buttons, hasLength(2));
      expect(buttons.every((button) => button.onPressed != null), enabled);
      for (var index = 0; index < buttons.length; index++) {
        final opacity = tester
            .element(buttonFinder.at(index))
            .findAncestorWidgetOfExactType<Opacity>();
        expect(opacity?.opacity, enabled ? 1 : 0.45);
      }
    }

    expectActionButtonsEnabled(false);
    await tester.enterText(fields.at(0), 'い');
    await tester.pump();
    expectActionButtonsEnabled(true);

    await tester.tap(find.byTooltip('Clear'));
    await tester.pump();
    expect(tester.widget<TextField>(fields.at(0)).controller!.text, isEmpty);
    expectActionButtonsEnabled(false);

    await tester.enterText(fields.at(0), 'いち');
    await tester.pump();

    expect(completedCount, 0);
    expect(find.byType(ExerciseRewardSheet), findsNothing);

    await tester.enterText(fields.at(1), 'に');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    expect(completedCount, 1);
    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(find.text('Nice!'), findsOneWidget);
    expect(find.text('Finish session'), findsOneWidget);

    await tester.tap(find.text('Finish session'));
    await tester.pump();

    expect(nextKanjiSelected, isTrue);
  });

  testWidgets('hinted correct answers do not earn mastery credit',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final theme = naleluLightTheme;
    final state = KanjiExerciseState(
      level: KanjiLevel.n5,
      kanji: Kanji(
        translation: 'one',
        kanji: '一',
        onYomi: 'イチ',
        kunYomi: 'ひと',
        phraseAnswers: [
          PhraseAnswer(
            phraseParts: [FuriText(text: '一', furigana: '？', emphasize: true)],
            answer: 'いち',
            translation: 'One',
          ),
        ],
      ),
    );
    var completionCalls = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: MediaQuery(
          data: MediaQueryData.fromView(tester.view)
              .copyWith(disableAnimations: true),
          child: Scaffold(
            body: KanjiExerciseStateArea(
              state: state,
              currentIndex: 0,
              itemCount: 1,
              masteryCount: 0,
              isLastKanji: true,
              onCompleted: () async {
                completionCalls++;
                return completionCalls;
              },
              onPrevious: () {},
              onClear: () {},
              onNext: () {},
              onNextKanji: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.tap(
      find
          .byKey(
            const ValueKey('universal-text-input-hint-button-circle'),
          )
          .first,
    );
    await tester.pump();
    expect(
        tester.widget<TextField>(find.byType(TextField)).controller!.text, 'い');
    final hintedCorrectColor =
        theme.extension<NaleluThemeColors>()!.hintedCorrect;
    expect(tester.widget<TextField>(find.byType(TextField)).style!.color,
        hintedCorrectColor);
    expect(tester.widget<TextField>(find.byType(TextField)).cursorColor,
        hintedCorrectColor);
    expect(_dotColor(tester, 0), hintedCorrectColor);

    await tester.enterText(find.byType(TextField), 'いち');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    expect(completionCalls, 0);
    expect(state.attempt.usedHint, isTrue);
    expect(state.attempt.completionHandled, isTrue);
    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(
      find.text('You used a hint, so your mastery score is unchanged.'),
      findsOneWidget,
    );
    final rewardSheetFinder = find.byType(ExerciseRewardSheet);
    expect(
      tester.widget<ExerciseRewardSheet>(rewardSheetFinder).backgroundColor,
      Theme.of(tester.element(rewardSheetFinder))
          .colorScheme
          .secondaryContainer,
    );
    expect(find.byIcon(Icons.star), findsNothing);

    final entryFinder = find.byType(NaUniversalTextInputWrapper);
    final entry = tester.widget<NaUniversalTextInputWrapper>(entryFinder);
    expect(entry.attempt.isHinted(entry.fieldKey), isTrue);
    final badgeFinder = find.descendant(
      of: entryFinder,
      matching: find.byType(RewardCheckBadge),
    );
    expect(badgeFinder, findsNothing);
    expect(
      tester.widget<FuriganaText>(find.byType(FuriganaText)).correctColor,
      hintedCorrectColor,
    );
    expect(_dotColor(tester, 0), hintedCorrectColor);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      hintedCorrectColor,
    );
  });
}

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(
    find.byKey(ValueKey('universal-text-input-dot-$index')),
  );
  return (dot.decoration! as BoxDecoration).color;
}
