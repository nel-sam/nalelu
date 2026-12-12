import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('hinted completion shows feedback without advancing mastery',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final state = DoushiExerciseState(doushi: _testVerb());
    var completedCount = 0;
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
              onSeen: () async {},
              onCompleted: () async => ++completedCount,
              onPrevious: () {},
              onNextVerb: () {},
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hint'));
    await tester.pump();
    expect(state.attempt.usedHint, isTrue);

    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あわない');
    await tester.pumpAndSettle();

    expect(completedCount, 0);
    expect(
      find.text('You used a hint, so your mastery score is unchanged.'),
      findsOneWidget,
    );
  });

  testWidgets('finishing a form with hints keeps a closed keyboard closed',
      (tester) async {
    final state = await _pumpArea(tester);

    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();

    expect(state.getUserInput('present_positive'), 'あう');
    expect(state.activeFormKey, 'present_negative');
    expect(_fieldHasFocus(tester), isFalse);
  });

  testWidgets('finishing a form with hints keeps an open keyboard open',
      (tester) async {
    final state = await _pumpArea(tester);
    await tester.tap(find.byType(TextField));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();
    expect(_fieldHasFocus(tester), isTrue);
    await tester.tap(find.text('Hint'));
    await tester.pumpAndSettle();

    expect(state.activeFormKey, 'present_negative');
    expect(_fieldHasFocus(tester), isTrue);
  });

  testWidgets('Hint is off while a solved form is selected', (tester) async {
    await _pumpArea(tester);
    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pumpAndSettle();
    await tester
        .tap(find.byKey(const ValueKey('doushi-cell-present_positive')));
    await tester.pumpAndSettle();

    final hint = find.ancestor(
      of: find.text('Hint'),
      matching: find.bySubtype<FilledButton>(),
    );
    expect(tester.widget<FilledButton>(hint).onPressed, isNull);
  });
}

bool _fieldHasFocus(WidgetTester tester) => tester
    .state<UniversalTextInputState>(find.byType(UniversalTextInput))
    .hasFocus;

Future<DoushiExerciseState> _pumpArea(WidgetTester tester) async {
  tester.view.physicalSize = const Size(390, 844);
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
            isLastVerb: true,
            onSeen: () async {},
            onCompleted: () async => 1,
            onPrevious: () {},
            onNextVerb: () {},
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
  return state;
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
