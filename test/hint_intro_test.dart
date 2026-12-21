import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/state/guidance_flags.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  tearDown(GuidanceFlags.reset);

  Future<void> pumpActions(WidgetTester tester, VoidCallback onHint) =>
      tester.pumpWidget(
        MaterialApp(
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: Scaffold(
            body: ExerciseActions(
              onPrevious: null,
              onHint: onHint,
              onNext: () {},
              nextLabel: 'Next',
            ),
          ),
        ),
      );

  testWidgets('the first Hint tap explains hints and can be backed out of',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await GuidanceFlags.load();
    var hints = 0;
    await pumpActions(tester, () => hints++);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();
    expect(find.text('How hints work'), findsOneWidget);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(hints, 0);

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();
    expect(find.text('How hints work'), findsNothing);
    expect(hints, 1);
  });

  testWidgets('Use hint in the explanation gives the hint', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await GuidanceFlags.load();
    var hints = 0;
    await pumpActions(tester, () => hints++);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use hint'));
    await tester.pumpAndSettle();
    expect(hints, 1);
  });

  testWidgets('a returning learner gets the hint right away', (tester) async {
    SharedPreferences.setMockInitialValues({'hintIntroSeen': true});
    await GuidanceFlags.load();
    var hints = 0;
    await pumpActions(tester, () => hints++);
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.lightbulb_outline));
    await tester.pump();
    expect(find.text('How hints work'), findsNothing);
    expect(hints, 1);
  });
}
