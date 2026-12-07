import 'dart:convert';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('persists progress when all available verb forms are solved',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiExercise(
          verbShuffle: false,
          selectedVerbs: [_testVerb()],
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.byType(DoushiExerciseStateArea), findsOneWidget);
    await tester.enterText(find.byType(TextField), 'あう');
    await tester.pump();
    await tester.enterText(find.byType(TextField), 'あわない');
    await tester.pumpAndSettle();

    final preferences = await SharedPreferences.getInstance();
    final storedCountsJson = preferences.getString('doushiCompletionCounts');
    if (storedCountsJson == null) fail('No Doushi progress was saved.');
    final savedCounts = jsonDecode(storedCountsJson);
    expect(savedCounts, {'会う': 1});
    expect(preferences.getStringList('doushiSeenVerbs'), ['会う']);
    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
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
