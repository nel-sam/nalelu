import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/mastery_dashes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('perfect practice updates and persists displayed mastery',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final store = await DoushiStudyStore.load();
    final state = DoushiExerciseState(doushi: _testVerb());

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
            body: DoushiExerciseStateArea(
              state: state,
              masteryCount: store.completedPracticeCount('会う'),
              isLastVerb: true,
              onSeen: () async {},
              onCompleted: () => store.recordCompletedPractice('会う'),
              onPrevious: () {},
              onClear: state.clear,
              onNextVerb: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    // The dashes sit on the dark hero card.
    final colors = naleluLightTheme.colorScheme;
    final empty = colors.onInverseSurface.withValues(alpha: 0.25);
    expect(_masterySegmentColors(tester), [empty, empty, empty]);

    await tester.enterText(find.byType(TextField), 'え');
    await tester.pump();
    expect(state.attempt.hadIncorrectAnswer, isFalse);
    expect(state.attempt.usedHint, isFalse);

    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あわない');
    await tester.pumpAndSettle();

    expect(state.attempt.hadIncorrectAnswer, isFalse);
    expect(state.attempt.usedHint, isFalse);
    expect(_masterySegmentColors(tester), [
      colors.inversePrimary,
      empty,
      empty,
    ]);

    final reloadedStore = await DoushiStudyStore.load();
    expect(reloadedStore.completedPracticeCount('会う'), 1);

    await tester.tap(find.text('Finish session').last);
    await tester.pumpAndSettle();
  });
}

List<Color?> _masterySegmentColors(WidgetTester tester) {
  return tester
      .widgetList<Container>(
        find.descendant(
          of: find.byType(MasteryDashes),
          matching: find.byType(Container),
        ),
      )
      .map((segment) => (segment.decoration! as BoxDecoration).color)
      .toList();
}

Doushi _testVerb() => Doushi(
      infinitive: '会う',
      infinitiveFurigana: 'あ',
      root: '会い',
      verbEndingType: VerbEndingType.u,
      isIrregular: false,
      translation: 'meet',
      casual: DoushiConj(
        present: JWord(kanaWord: 'あう', kanjiWord: '会う'),
        pastSimple: JWord(kanaWord: ''),
        negative: JWord(kanaWord: 'あわない'),
        negativePast: JWord(kanaWord: ''),
        presentProgressive: JWord(kanaWord: ''),
        negativePresentProgressive: JWord(kanaWord: ''),
        teForm: JWord(kanaWord: ''),
        negativeTeForm: JWord(kanaWord: ''),
      ),
    );
