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
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('the form grid keeps its gap below the input while scrolling',
      (tester) async {
    // Short enough that the grid has to scroll, like with the keyboard open.
    tester.view.physicalSize = const Size(390, 560);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = DoushiExerciseState(doushi: _testVerb());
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
              isLastVerb: false,
              onResult: (_) async => const ItemProgress(perfectCount: 1),
              onPrevious: () {},
              onNextVerb: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    final input = find.byType(NaUniversalTextInputWrapper);
    final grid = find.byType(SingleChildScrollView);
    final firstCell =
        find.byKey(const ValueKey('doushi-cell-present_positive'));

    double gridGap() =>
        tester.getTopLeft(grid).dy - tester.getBottomLeft(input).dy;

    expect(gridGap(), 12);
    // At rest the scroll padding leaves room for the cells' check badges.
    expect(
      tester.getTopLeft(firstCell).dy - tester.getTopLeft(grid).dy,
      greaterThanOrEqualTo(8),
    );

    await tester.drag(grid, const Offset(0, -40));
    await tester.pumpAndSettle();
    final scrollable = tester.state<ScrollableState>(
      find.descendant(of: grid, matching: find.byType(Scrollable)),
    );
    expect(scrollable.position.pixels, greaterThan(0));
    expect(gridGap(), 12);
  });
}

Doushi _testVerb() => Doushi(
      infinitive: '言う',
      infinitiveFurigana: 'い',
      root: '言い',
      verbEndingType: VerbEndingType.u,
      isIrregular: false,
      translation: 'To say',
      casual: DoushiConj(
        present: JWord(kanaWord: 'いう', kanjiWord: '言う'),
        pastSimple: JWord(kanaWord: 'いった', kanjiWord: '言った'),
        negative: JWord(kanaWord: 'いわない', kanjiWord: '言わない'),
        negativePast: JWord(kanaWord: 'いわなかった', kanjiWord: '言わなかった'),
        presentProgressive: JWord(kanaWord: 'いっている', kanjiWord: '言っている'),
        negativePresentProgressive:
            JWord(kanaWord: 'いっていない', kanjiWord: '言っていない'),
        teForm: JWord(kanaWord: 'いって', kanjiWord: '言って'),
        negativeTeForm: JWord(kanaWord: 'いわなくて', kanjiWord: '言わなくて'),
      ),
    );
