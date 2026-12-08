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
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('the last selected verb type cannot be turned off',
      (tester) async {
    final store = await DoushiStudyStore.load();

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiChooseMenu(store: store),
      ),
    );
    await tester.pumpAndSettle();

    final visibleMatchingVerbs = doushiBank
        .where((verb) => find.text(verb.infinitive).evaluate().isNotEmpty)
        .toList();
    expect(find.text('${doushiBank.length} verbs match'), findsOneWidget);
    expect(visibleMatchingVerbs, hasLength(20));
    expect(find.text('+${doushiBank.length - 20}'), findsOneWidget);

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
}
