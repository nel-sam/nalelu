import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/doushi_exercise/verb_chart.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/reference_guides/verb_reference_page.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nrs_flutter_lib/spotlight/n_spotlight_patterns_page.dart';
import 'package:nrs_flutter_lib/widgets/n_reference_row_card.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/load_roboto.dart';

void main() {
  setUpAll(loadRoboto);
  setUp(() => SharedPreferences.setMockInitialValues({}));

  testWidgets('the main menu opens the particle patterns', (tester) async {
    await _open(tester, const MainMenu());
    // The cards beside each other line up, whatever their labels.
    expect(
      tester.getSize(find.byType(WideMenuCard).first),
      tester.getSize(find.byType(WideMenuCard).last),
    );
    await tester.ensureVisible(find.text('Particles'));
    await tester.tap(find.text('Particles'));
    await tester.pumpAndSettle();
    expect(find.byType(NSpotlightPatternsPage), findsOneWidget);
  });

  testWidgets('the main menu opens them, and every row its guide',
      (tester) async {
    await _open(tester, const MainMenu());
    await tester.ensureVisible(find.text('Reference guides'));
    await tester.tap(find.text('Reference guides'));
    await tester.pumpAndSettle();
    for (final (title, page) in [
      ('Verb charts', VerbReferencePage),
      ('Number chart', NumberChart),
    ]) {
      await tester.tap(find.text(title));
      await tester.pumpAndSettle();
      expect(find.byType(page), findsOneWidget);
      expect(tester.takeException(), isNull);
      Navigator.of(tester.element(find.byType(page))).pop();
      await tester.pumpAndSettle();
    }
  });

  testWidgets('a verb is found by itself or its meaning, and opens its chart',
      (tester) async {
    await _open(tester, const VerbReferencePage());
    for (final query in ['食べる', 'たべる', 'eat']) {
      await tester.enterText(find.byType(TextField), query);
      await tester.pumpAndSettle();
      expect(
        find.widgetWithText(NReferenceRowCard, '食べる'),
        findsOneWidget,
        reason: query,
      );
    }

    await tester.tap(find.widgetWithText(NReferenceRowCard, '食べる'));
    await tester.pumpAndSettle();
    expect(find.byType(VerbChart), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

/// On the smallest phone, where text is most likely not to fit.
Future<void> _open(WidgetTester tester, Widget page) async {
  tester.view.physicalSize = const Size(320, 568);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  // The menu reads the config, which stays at its defaults.
  await tester.pumpWidget(
    ChangeNotifierProvider(
        create: (_) => ConfigNotifier(),
        child: MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: page,
        )),
  );
  await tester.pumpAndSettle();
}
