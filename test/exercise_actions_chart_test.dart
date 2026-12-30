import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nalelu/widgets/shared/na_chart_button.dart';

import 'support/load_roboto.dart';

Future<void> _pumpRow(
  WidgetTester tester, {
  required double width,
  double textScale = 1,
  String? chart,
  Locale locale = const Locale('en', 'US'),
  VoidCallback? onNext,
}) async {
  tester.view.physicalSize = Size(width, 600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(
    MaterialApp(
      key: UniqueKey(),
      theme: naleluLightTheme,
      localizationsDelegates: [
        MapLocalization.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      locale: locale,
      supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
      home: MediaQuery(
        data: MediaQueryData(textScaler: TextScaler.linear(textScale)),
        child: Scaffold(
          body: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: ExerciseActions(
              onPrevious: () {},
              onHint: () {},
              onNext: onNext ?? () {},
              nextLabel: 'Next',
              chart: chart == null
                  ? null
                  : NaChartButton(
                      tooltip: chart,
                      chart: (_) => const Scaffold(body: Text('The chart')),
                    ),
            ),
          ),
        ),
      ),
    ),
  );
  await tester.pumpAndSettle();
}

void main() {
  setUpAll(loadRoboto);

  testWidgets('a chart sits between a Hint word and a round Next',
      (tester) async {
    var nexts = 0;
    await _pumpRow(tester,
        width: 402, chart: 'Number chart', onNext: () => nexts++);

    expect(find.byIcon(Icons.lightbulb_outline), findsNothing);
    expect(find.text('Next'), findsNothing);
    expect(find.text('Guide'), findsOneWidget);
    expect(find.byTooltip('Number chart'), findsOneWidget);
    final chart = tester.getRect(find.byType(NaChartButton));
    final hint = tester.getRect(find.widgetWithText(FilledButton, 'Hint'));
    final next = tester.getRect(find.byTooltip('Next'));
    expect(hint.right, lessThan(chart.left));
    expect(next.left, greaterThan(chart.right));
    expect(next.size, const Size(52, 52));
    expect(next.size, tester.getSize(find.byTooltip('Previous')));
    expect(chart.height, 52);
    expect(chart.center.dy, next.center.dy);

    await tester.tap(find.byIcon(Icons.skip_next));
    expect(nexts, 1);
    await tester.tap(find.byType(NaChartButton));
    await tester.pumpAndSettle();
    expect(find.text('The chart'), findsOneWidget);
  });

  testWidgets('without a chart Hint and Next show their labels',
      (tester) async {
    await _pumpRow(tester, width: 402);
    expect(find.text('Hint'), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
    expect(find.byIcon(Icons.arrow_forward), findsOneWidget);
  });

  for (final (locale, hint, guide) in const [
    (Locale('en', 'US'), 'Hint', 'Guide'),
    (Locale('es', 'MX'), 'Pista', 'Guía'),
  ]) {
    testWidgets('"$hint" and "$guide" always show whole', (tester) async {
      for (final width in [320.0, 360.0, 402.0, 1032.0]) {
        for (final textScale in [1.0, 1.3, 2.0]) {
          await _pumpRow(
            tester,
            width: width,
            textScale: textScale,
            chart: 'Number chart',
            locale: locale,
          );
          final reason = '$width wide, text x$textScale';
          expect(tester.takeException(), isNull, reason: reason);
          for (final word in [hint, guide]) {
            final button =
                tester.getRect(find.widgetWithText(FilledButton, word));
            final shown = tester.getRect(find.text(word));
            expect(shown.left, greaterThan(button.left), reason: reason);
            expect(shown.right, lessThan(button.right), reason: reason);
            expect(shown.height, lessThanOrEqualTo(button.height),
                reason: reason);
            // Still readable after any shrinking.
            expect(shown.height, greaterThan(12), reason: reason);
          }
          expect(
            tester.getSize(find.byType(NaChartButton)).width,
            greaterThan(48),
            reason: reason,
          );
        }
      }
    });
  }
}
