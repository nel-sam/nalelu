import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nrs_flutter_lib/widgets/n_mastery_dashes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('leaving a wrong answer marks the run imperfect', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = DoushiExerciseState(doushi: _testVerb());
    final results = <StudyResult>[];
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
            body: DoushiExerciseStateArea(
              state: state,
              masteryCount: 0,
              isLastVerb: true,
              onResult: (result) async => ItemProgress(
                perfectCount:
                    (results..add(result)).where((r) => r.isPerfect).length,
              ),
              onPrevious: () {},
              onNextVerb: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'え');
    await tester.pump();
    expect(state.attempt.hadIncorrectAnswer, isFalse);

    await tester
        .tap(find.byKey(const ValueKey('doushi-cell-present_negative')));
    await tester.pump();
    expect(state.attempt.hadIncorrectAnswer, isTrue);

    await tester
        .tap(find.byKey(const ValueKey('doushi-cell-present_positive')));
    await tester.pump();

    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あわない');
    await tester.pumpAndSettle();

    expect(results, [StudyResult.corrected]);
    expect(
      tester
          .widgetList<Container>(
            find.descendant(
              of: find.byType(NMasteryDashes),
              matching: find.byType(Container),
            ),
          )
          .map((segment) => (segment.decoration! as BoxDecoration).color)
          .toList(),
      // Empty dashes on the dark hero card.
      List.filled(
        3,
        naleluLightTheme.colorScheme.onInverseSurface.withValues(alpha: 0.25),
      ),
    );
    expect(
      find.text(
        'You completed all conjugations, but some answers needed correction. '
        'Mastery is unchanged.',
      ),
      findsOneWidget,
    );
  });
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
