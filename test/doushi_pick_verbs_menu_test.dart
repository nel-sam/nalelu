import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/menus/doushi_pick_verbs/doushi_pick_verbs_menu.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // LocalJsonLocalization only finishes loading for the first widget test in
  // a file; MapLocalization keeps every test synchronous.
  setUpAll(() {
    MapLocalization.delegate.translations = {
      const Locale('en', 'US'): jsonDecode(
        File('lib/i18n/en_US.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    };
  });

  final walk = _verb('歩く', 'あるく', 'ある', VerbEndingType.ku, 'To walk');
  final write = _verb('書く', 'かく', 'か', VerbEndingType.ku, 'To write');
  final swim = _verb('泳ぐ', 'およぐ', 'およ', VerbEndingType.gu, 'To swim');
  final drink = _verb('飲む', 'のむ', 'の', VerbEndingType.mu, 'To drink');
  final bank = [walk, write, swim, drink];

  late DoushiStudyStore store;

  setUp(() async {
    SharedPreferences.setMockInitialValues({});
    store = await DoushiStudyStore.load();
  });

  Future<void> pumpMenu(
    WidgetTester tester, {
    List<Doushi>? matchingVerbs,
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
        home: DoushiPickVerbsMenu(
          store: store,
          matchingVerbs: matchingVerbs ?? [swim, walk],
          bank: bank,
        ),
      ),
    );
    await tester.pumpAndSettle();
  }

  Finder row(Doushi verb) =>
      find.byKey(ValueKey('doushi-pick-${verb.infinitive}'));
  Finder group(VerbEndingType ending) =>
      find.byKey(ValueKey('doushi-pick-group-${ending.name}'));
  Finder startButton(int count) => find.text('Start with $count verbs');

  testWidgets('lists every verb grouped by ending, with the filter count',
      (tester) async {
    await pumpMenu(tester);

    // The filters' matches are only counted; the list has every verb.
    expect(find.text('2 verbs match your filters'), findsOneWidget);
    expect(find.text('Matching filters (2)'), findsNothing);
    expect(find.text('All verbs (4)'), findsNothing);
    expect(find.text('-ku'), findsOneWidget);
    expect(find.text('-gu'), findsOneWidget);
    expect(find.text('-mu'), findsOneWidget);
    // Groups follow the ending order.
    expect(
      tester.getTopLeft(group(VerbEndingType.ku)).dy,
      lessThan(tester.getTopLeft(group(VerbEndingType.gu)).dy),
    );

    for (final verb in bank) {
      expect(row(verb), findsOneWidget);
    }
    expect(
      find.descendant(
        of: group(VerbEndingType.ku),
        matching: find.text('2 verbs'),
      ),
      findsOneWidget,
    );
  });

  testWidgets('searches by meaning and by reading', (tester) async {
    await pumpMenu(tester);

    await tester.enterText(find.byType(TextField), 'WRITE');
    await tester.pumpAndSettle();
    expect(row(write), findsOneWidget);
    expect(row(walk), findsNothing);

    await tester.enterText(find.byType(TextField), 'およ');
    await tester.pumpAndSettle();
    expect(row(swim), findsOneWidget);
    expect(row(write), findsNothing);

    await tester.enterText(find.byType(TextField), 'zzz');
    await tester.pumpAndSettle();
    expect(find.text('No verbs match your search.'), findsOneWidget);
  });

  testWidgets('searches by kanji and by full hiragana', (tester) async {
    await pumpMenu(tester);

    Future<void> search(String query) async {
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
    }

    // Full kanji form, and a single kanji.
    await search('書く');
    expect(row(write), findsOneWidget);
    expect(row(walk), findsNothing);
    await search('泳');
    expect(row(swim), findsOneWidget);
    expect(row(write), findsNothing);

    // Full hiragana reading.
    await search('かく');
    expect(row(write), findsOneWidget);
    expect(row(walk), findsNothing);
    await search('のむ');
    expect(row(drink), findsOneWidget);
    expect(row(write), findsNothing);
  });

  testWidgets('selects verbs one by one or a whole group, and clears them',
      (tester) async {
    await pumpMenu(tester);

    final startWithNone = tester.widget<ButtonStyleButton>(
      find.ancestor(
        of: startButton(0),
        // FilledButton.icon is a private ButtonStyleButton subclass.
        matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
      ),
    );
    expect(startWithNone.onPressed, isNull);

    await tester.tap(row(walk));
    await tester.pumpAndSettle();
    expect(startButton(1), findsOneWidget);

    final kuCheckbox = find.descendant(
      of: group(VerbEndingType.ku),
      matching: find.byType(Checkbox),
    );
    // Header checkbox: one of two selected shows as partly selected.
    expect(tester.widget<Checkbox>(kuCheckbox.first).value, isNull);

    await tester.tap(kuCheckbox.first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(kuCheckbox.first).value, isTrue);
    expect(startButton(2), findsOneWidget);

    await tester.tap(kuCheckbox.first);
    await tester.pumpAndSettle();
    expect(tester.widget<Checkbox>(kuCheckbox.first).value, isFalse);
    expect(startButton(0), findsOneWidget);

    await tester.tap(row(swim));
    await tester.tap(row(drink));
    await tester.pumpAndSettle();
    expect(startButton(2), findsOneWidget);

    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(startButton(0), findsOneWidget);
  });

  testWidgets('keeps the selection while searching and starts with it',
      (tester) async {
    await pumpMenu(tester);

    await tester.tap(row(swim));
    await tester.enterText(find.byType(TextField), 'のむ');
    await tester.pumpAndSettle();
    await tester.tap(row(drink));
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    expect(startButton(2), findsOneWidget);

    await tester.tap(startButton(2));
    await tester.pumpAndSettle();

    final exercise = tester.widget<DoushiExercise>(find.byType(DoushiExercise));
    expect(
      exercise.selectedVerbs.map((verb) => verb.infinitive),
      unorderedEquals(['泳ぐ', '飲む']),
    );
  });

  testWidgets('Select all selects every listed verb', (tester) async {
    await pumpMenu(tester);
    final selectAll = find.widgetWithText(TextButton, 'Select all');

    // While searching it only selects the results.
    await tester.enterText(find.byType(TextField), 'く');
    await tester.pumpAndSettle();
    await tester.tap(selectAll);
    await tester.pumpAndSettle();
    expect(startButton(2), findsOneWidget);

    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    await tester.tap(selectAll);
    await tester.pumpAndSettle();
    expect(startButton(4), findsOneWidget);
    // Nothing left to select.
    expect(tester.widget<TextButton>(selectAll).onPressed, isNull);

    await tester.tap(find.text('Clear'));
    await tester.pumpAndSettle();
    expect(startButton(0), findsOneWidget);
  });

  testWidgets('collapses and expands a group', (tester) async {
    await pumpMenu(tester);
    await tester.tap(row(walk));
    await tester.pumpAndSettle();

    await tester.tap(find.text('-ku'));
    await tester.pumpAndSettle();
    expect(row(walk), findsNothing);
    expect(row(write), findsNothing);
    expect(row(swim), findsOneWidget);
    // Collapsing keeps the selection and the group's checkbox.
    expect(startButton(1), findsOneWidget);
    expect(
      find.descendant(
        of: group(VerbEndingType.ku),
        matching: find.byType(Checkbox),
      ),
      findsOneWidget,
    );

    // A search shows its results even in a collapsed group.
    await tester.enterText(find.byType(TextField), 'かく');
    await tester.pumpAndSettle();
    expect(row(write), findsOneWidget);
    await tester.enterText(find.byType(TextField), '');
    await tester.pumpAndSettle();
    expect(row(write), findsNothing);

    await tester.tap(find.text('-ku'));
    await tester.pumpAndSettle();
    expect(row(walk), findsOneWidget);
    expect(row(write), findsOneWidget);
  });

  testWidgets('shows each verb\'s mastery as dashes', (tester) async {
    await store.recordResult(walk.infinitive, StudyResult.perfect);
    await store.recordResult(walk.infinitive, StudyResult.perfect);
    await pumpMenu(tester);

    final dashes = tester.widget<NaMasteryDashes>(
      find.descendant(of: row(walk), matching: find.byType(NaMasteryDashes)),
    );
    expect(dashes.completedCount, 2);

    final colors = naleluLightTheme.colorScheme;
    final segments = tester
        .widgetList<Container>(
          find.descendant(
            of: find.descendant(
              of: row(walk),
              matching: find.byType(NaMasteryDashes),
            ),
            matching: find.byType(Container),
          ),
        )
        .map((segment) => (segment.decoration! as BoxDecoration).color)
        .toList();
    expect(segments, [colors.primary, colors.primary, colors.outlineVariant]);
  });
}

Doushi _verb(
  String infinitive,
  String reading,
  String kanjiReading,
  VerbEndingType ending,
  String meaning,
) =>
    Doushi(
      infinitive: infinitive,
      infinitiveFurigana: reading,
      root: infinitive.substring(0, 1),
      verbEndingType: ending,
      isIrregular: false,
      translation: meaning,
      casual: DoushiConj(
        present: JWord(kanaWord: reading, kanjiWord: infinitive),
        pastSimple: JWord(kanaWord: ''),
        negative: JWord(kanaWord: ''),
        negativePast: JWord(kanaWord: ''),
        presentProgressive: JWord(kanaWord: ''),
        negativePresentProgressive: JWord(kanaWord: ''),
        teForm: JWord(kanaWord: ''),
        negativeTeForm: JWord(kanaWord: ''),
      ),
    );
