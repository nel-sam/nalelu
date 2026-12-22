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
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('auto-advances and celebrates after every form is solved',
      (tester) async {
    final state = DoushiExerciseState(doushi: _testVerb());
    final results = <StudyResult>[];
    var movedToNextVerb = false;

    await _pumpExercise(
      tester,
      state,
      onResult: (result) async => ItemProgress(
                perfectCount: (results..add(result)).where((r) => r.isPerfect).length,
              ),
      onNextVerb: () => movedToNextVerb = true,
    );

    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('0 / 2'), findsOneWidget);

    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pump();

    expect(state.activeFormKey, 'present_negative');
    expect(find.text('1 / 2'), findsOneWidget);
    expect(find.byType(NExerciseRewardSheet), findsNothing);

    await tester
        .tap(find.byKey(const ValueKey('doushi-cell-present_positive')));
    await tester.pump();
    expect(state.activeFormKey, 'present_positive');
    expect(tester.widget<TextField>(find.byType(TextField)).readOnly, isTrue);

    await tester
        .tap(find.byKey(const ValueKey('doushi-cell-present_negative')));
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あわない');
    await tester.pumpAndSettle();

    expect(results, [StudyResult.perfect]);
    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    // Both forms stay readable on the sheet, with kanji when there is one.
    for (final answer in ['会う (あう)', 'あわない']) {
      expect(
        find.descendant(
          of: find.byKey(const ValueKey('reward-answers')),
          matching: find.text(answer),
        ),
        findsOneWidget,
      );
    }

    await tester.tap(find.text('Finish session').last);
    await tester.pumpAndSettle();
    expect(movedToNextVerb, isTrue);
  });
}

Future<void> _pumpExercise(
  WidgetTester tester,
  DoushiExerciseState state, {
  Future<ItemProgress> Function(StudyResult result)? onResult,
  VoidCallback onNextVerb = _noOp,
}) async {
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(const SizedBox.shrink());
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
            onResult: onResult ??
                (_) async => const ItemProgress(perfectCount: 1),
            onPrevious: () {},
            onNextVerb: onNextVerb,
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void _noOp() {}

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
