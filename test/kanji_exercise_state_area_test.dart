import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise_state_area.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_detail_dialog.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_check_badge.dart';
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
    final results = <StudyResult>[];
    var nextKanjiSelected = false;

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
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
              onResult: (result) async => ItemProgress(
                perfectCount:
                    (results..add(result)).where((r) => r.isPerfect).length,
              ),
              onPrevious: () {},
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
    final fields = find.byType(TextField);
    expect(fields, findsNWidgets(2));

    expect(_button(tester, 'Hint').onPressed, isNotNull);
    expect(_button(tester, 'Finish').onPressed, isNotNull);

    await tester.enterText(fields.at(0), 'いち');
    await tester.pump();

    expect(results, isEmpty);
    expect(find.byType(NExerciseRewardSheet), findsNothing);

    await tester.enterText(fields.at(1), 'に');
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 450));

    expect(results, [StudyResult.perfect]);
    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    expect(find.text('Nice!'), findsOneWidget);
    for (final answer in ['いち', 'に']) {
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('reward-answers')),
          matching: find.text(answer),
        ),
        findsOneWidget,
      );
    }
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
    final results = <StudyResult>[];

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        localizationsDelegates: [
          MapLocalization.delegate,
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
              onResult: (result) async {
                results.add(result);
                return ItemProgress.none;
              },
              onPrevious: () {},
              onNext: () {},
              onNextKanji: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
    await tester.tap(find.text('Hint'));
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

    // Saved, but it doesn't count towards mastery.
    expect(results, [StudyResult.hinted]);
    expect(state.attempt.usedHint, isTrue);
    expect(state.attempt.completionHandled, isTrue);
    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    expect(
      find.text('You used a hint, so your mastery score is unchanged.'),
      findsOneWidget,
    );
    final rewardSheetFinder = find.byType(NExerciseRewardSheet);
    expect(
      tester.widget<NExerciseRewardSheet>(rewardSheetFinder).backgroundColor,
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
      matching: find.byType(NRewardCheckBadge),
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

  testWidgets('tapping the readings shows them in full, without the examples',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    const kunYomi = 'した, しも, もと, さが.る, さ.げる, くだ.る, くだ.す, お.ろす';
    final state = KanjiExerciseState(
      level: KanjiLevel.n5,
      kanji: Kanji(
        translation: 'below',
        kanji: '下',
        onYomi: 'カ, ゲ',
        kunYomi: kunYomi,
        phraseAnswers: [
          PhraseAnswer(
            phraseParts: [FuriText(text: '下', furigana: '？', emphasize: true)],
            answer: 'した',
            translation: 'Below',
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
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
              onResult: (_) async => const ItemProgress(perfectCount: 1),
              onPrevious: () {},
              onNext: () {},
              onNextKanji: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // On the exercise the long kun reading is cut to one line.
    final inline = tester.widget<Text>(find.text(kunYomi));
    expect(inline.maxLines, 1);
    expect(inline.overflow, TextOverflow.ellipsis);

    await tester.tap(find.byKey(const ValueKey('kanji-summary-readings')));
    await tester.pumpAndSettle();

    expect(find.byType(KanjiDetailDialog), findsOneWidget);
    final full = tester.widget<Text>(
      find.descendant(
        of: find.byType(KanjiDetailDialog),
        matching: find.text(kunYomi),
      ),
    );
    expect(full.maxLines, isNull);
    expect(full.overflow, isNull);
    // The examples would give the exercise's answers away.
    expect(
      find.descendant(
        of: find.byType(KanjiDetailDialog),
        matching: find.byType(KanjiPhraseCard),
      ),
      findsNothing,
    );
    expect(tester.takeException(), isNull);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.byType(KanjiDetailDialog), findsNothing);
  });

  testWidgets('the readings toggle hides the kun and on readings',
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
            phraseParts: [FuriText(text: '女', furigana: '？', emphasize: true)],
            answer: 'おんな',
            translation: 'Woman',
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: KanjiExerciseStateArea(
            state: state,
            currentIndex: 0,
            itemCount: 1,
            masteryCount: 0,
            isLastKanji: true,
            onResult: (_) async => const ItemProgress(perfectCount: 1),
            onPrevious: () {},
            onNext: () {},
            onNextKanji: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ジョ'), findsOneWidget);
    expect(
        find.byKey(const ValueKey('kanji-summary-readings')), findsOneWidget);

    await tester.tap(find.text('読'));
    await tester.pumpAndSettle();

    expect(find.text('ジョ'), findsNothing);
    expect(find.text('KUN'), findsNothing);
    expect(find.byKey(const ValueKey('kanji-summary-readings')), findsNothing);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getBool('showKanjiReadings'), isFalse);
  });

  testWidgets('Next without an answer saves the kanji as corrected',
      (tester) async {
    final results = <StudyResult>[];
    var movedOn = false;
    final state = KanjiExerciseState(
      level: KanjiLevel.n5,
      kanji: Kanji(
        translation: 'woman',
        kanji: '女',
        onYomi: 'ジョ',
        kunYomi: 'おんな',
        phraseAnswers: [
          PhraseAnswer(
            phraseParts: [FuriText(text: '女', furigana: '？', emphasize: true)],
            answer: 'おんな',
            translation: 'Woman',
          ),
        ],
      ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Scaffold(
          body: KanjiExerciseStateArea(
            state: state,
            currentIndex: 0,
            itemCount: 2,
            masteryCount: 0,
            isLastKanji: false,
            onResult: (result) async {
              results.add(result);
              return ItemProgress.none;
            },
            onPrevious: () {},
            onNext: () => movedOn = true,
            onNextKanji: () {},
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Next'));
    await tester.pumpAndSettle();

    expect(movedOn, isTrue);
    expect(results, [StudyResult.corrected]);
  });
}

FilledButton _button(WidgetTester tester, String label) =>
    tester.widget<FilledButton>(
      find.ancestor(
        of: find.text(label),
        matching: find.bySubtype<FilledButton>(),
      ),
    );

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(
    find.byKey(ValueKey('universal-text-input-dot-$index')),
  );
  return (dot.decoration! as BoxDecoration).color;
}
