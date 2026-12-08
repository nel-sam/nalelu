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
import 'package:nalelu/widgets/menus/doushi_choose_menu.dart';
import 'package:nalelu/widgets/menus/doushi_pick_verbs/doushi_pick_verbs_menu.dart';
import 'package:nalelu/widgets/menus/verb_ending_label.dart';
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

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  Future<void> pumpMenu(WidgetTester tester) async {
    final store = await DoushiStudyStore.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiChooseMenu(store: store),
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('the last selected verb type cannot be turned off',
      (tester) async {
    await pumpMenu(tester);

    final visibleMatchingVerbs = doushiBank
        .where((verb) => find.text(verb.infinitive).evaluate().isNotEmpty)
        .toList();
    expect(find.text('${doushiBank.length} verbs match'), findsOneWidget);
    expect(visibleMatchingVerbs, hasLength(14));
    expect(find.text('+${doushiBank.length - 14}'), findsOneWidget);

    final overflowButton = find.byKey(
      const ValueKey('doushi-overflow-button'),
    );
    await tester.ensureVisible(overflowButton);
    await tester.tap(overflowButton);
    await tester.pumpAndSettle();
    expect(find.text('All verbs'), findsOneWidget);
    for (final verb in doushiBank) {
      expect(find.text(verb.infinitive), findsWidgets);
    }
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.text('-ru'), findsOneWidget);

    await tester.ensureVisible(find.text('Regular').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Regular').first);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ChoiceChip>(
            find.widgetWithText(ChoiceChip, 'Regular'),
          )
          .selected,
      isFalse,
    );

    await tester.tap(find.text('Irregular').first);
    await tester.pumpAndSettle();
    expect(
      tester
          .widget<ChoiceChip>(
            find.widgetWithText(ChoiceChip, 'Regular'),
          )
          .selected,
      isFalse,
    );
    expect(
      tester
          .widget<ChoiceChip>(
            find.widgetWithText(ChoiceChip, 'Irregular'),
          )
          .selected,
      isTrue,
    );
    expect(tester.takeException(), isNull);

    // Pick individual verbs opens with the verbs matching these filters.
    final pickButton = find.text('Pick individual verbs');
    await tester.ensureVisible(pickButton);
    await tester.pumpAndSettle();
    await tester.tap(pickButton);
    await tester.pumpAndSettle();

    expect(find.text('Pick verbs'), findsOneWidget);
    final pickMenu = tester.widget<DoushiPickVerbsMenu>(
      find.byType(DoushiPickVerbsMenu),
    );
    expect(pickMenu.matchingVerbs, isNotEmpty);
    expect(pickMenu.matchingVerbs.every((verb) => verb.isIrregular), isTrue);
  });

  testWidgets('Clear all deselects every ending', (tester) async {
    await pumpMenu(tester);

    bool endingSelected(VerbEndingType ending) => tester
        .widget<ChoiceChip>(
          find.widgetWithText(ChoiceChip, verbEndingLabel(ending)),
        )
        .selected;
    final clearAll = find.byKey(const ValueKey('doushi-endings-clear-all'));

    expect(VerbEndingType.values.every(endingSelected), isTrue);

    await tester.ensureVisible(clearAll);
    await tester.tap(clearAll);
    await tester.pumpAndSettle();

    expect(VerbEndingType.values.any(endingSelected), isFalse);
    // No endings means every ending, so all verbs still match.
    expect(find.text('${doushiBank.length} verbs match'), findsOneWidget);
    // Nothing left to clear.
    expect(tester.widget<TextButton>(clearAll).onPressed, isNull);

    await tester.tap(find.widgetWithText(ChoiceChip, '-ku'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextButton>(clearAll).onPressed, isNotNull);
  });
}
