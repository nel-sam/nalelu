import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/age/age_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Every exercise screen shows its own name in the header, so a copied
/// screen can't keep the title of the one it was copied from.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late Map<String, dynamic> en;

  // LocalJsonLocalization only finishes loading for the first widget test in
  // a file; MapLocalization keeps every test synchronous.
  setUpAll(() {
    en = jsonDecode(File('lib/i18n/en_US.json').readAsStringSync())
        as Map<String, dynamic>;
    MapLocalization.delegate.translations = {const Locale('en', 'US'): en};
  });

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpExercise(
    WidgetTester tester,
    Widget exercise, {
    bool settles = true,
  }) async {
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
        home: exercise,
      ),
    );
    if (settles) {
      await tester.pumpAndSettle();
    } else {
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 500));
    }
  }

  /// The title sits in the AppBar on older screens and in the custom header
  /// row (next to the back arrow) on the redesigned ones.
  void expectTitle(WidgetTester tester, String key) {
    final title = en[key] as String;
    final inAppBar = find.descendant(
      of: find.byType(AppBar),
      matching: find.text(title),
    );
    final inHeader = find.descendant(
      of: find.ancestor(
        of: find.byIcon(Icons.arrow_back),
        matching: find.byType(Row),
      ),
      matching: find.text(title),
    );
    expect(
      inAppBar.evaluate().isNotEmpty || inHeader.evaluate().isNotEmpty,
      isTrue,
      reason: 'Expected the title "$title" in the app bar or header.',
    );
  }

  testWidgets('Verbs', (tester) async {
    await pumpExercise(
      tester,
      DoushiExercise(verbShuffle: false, selectedVerbs: [_testVerb()]),
    );
    expectTitle(tester, 'verbs');
  });

  testWidgets('Kanji', (tester) async {
    final store = await KanjiStudyStore.load();
    await pumpExercise(
      tester,
      KanjiExercise(
        studyItems: [
          KanjiStudyItem(
            level: KanjiLevel.n5,
            kanji: KanjiLevel.n5.bank.first,
          ),
        ],
        store: store,
      ),
    );
    expectTitle(tester, 'kanji');
  });

  testWidgets('Counting', (tester) async {
    final store = await CountStudyStore.load();
    await pumpExercise(
      tester,
      CountingExercise(store: store, categories: CountCategory.values),
    );
    expectTitle(tester, 'counting');
  });

  testWidgets('Time', (tester) async {
    // Time's clock keeps animating, so it never settles.
    await pumpExercise(tester, const JikanExercise(), settles: false);
    expectTitle(tester, 'time');
  });

  testWidgets('Age', (tester) async {
    // The balloons keep floating, so it never settles.
    await pumpExercise(
      tester,
      const AgeExercise(numberOfAgeExercises: 10),
      settles: false,
    );
    expectTitle(tester, 'age');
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
