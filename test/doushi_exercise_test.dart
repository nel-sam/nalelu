import 'dart:convert';

import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/doushi_exercise/verb_chart.dart';
import 'package:nalelu/widgets/shared/na_chart_button.dart';
import 'package:nrs_flutter_lib/widgets/n_exercise_reward_sheet.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/recording_sync.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('persists progress when all available verb forms are solved',
      (tester) async {
    final sync = RecordingSync.install();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiExercise(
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

    expect(sync.events.single.abilities, {
      'verb_casual_present': StudyResult.perfect,
      'verb_casual_negative': StudyResult.perfect,
    });
    final preferences = await SharedPreferences.getInstance();
    final storedCountsJson = preferences.getString('doushiCompletionCounts');
    if (storedCountsJson == null) fail('No Doushi progress was saved.');
    final savedCounts = jsonDecode(storedCountsJson);
    expect(savedCounts, {'会う': 1});
    expect(preferences.getString('doushiHistory'), contains('"r":"p"'));
    expect(find.byType(NExerciseRewardSheet), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('the info button opens the verb chart', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiExercise(selectedVerbs: [_testVerb()]),
      ),
    );
    await tester.pumpAndSettle();

    // About this verb only, so it isn't in the button row.
    expect(find.byType(NaChartButton), findsNothing);
    await tester.tap(find.byTooltip('Verb chart'));
    await tester.pumpAndSettle();
    expect(find.byType(VerbChart), findsOneWidget);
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
