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
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('a blank active answer is marked incorrect when pressing Next',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = DoushiExerciseState(doushi: _testVerb());
    var movedToNextVerb = false;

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
              onResult: (_) async => const ItemProgress(perfectCount: 1),
              onPrevious: () {},
              onNextVerb: () => movedToNextVerb = true,
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Finish session'));
    await tester.pumpAndSettle();

    expect(state.attempt.hadIncorrectAnswer, isTrue);
    expect(state.attempt.usedHint, isFalse);
    expect(movedToNextVerb, isTrue);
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
