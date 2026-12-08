import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/na_chart_button.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_chart_button.dart';

void main() {
  ButtonStyle buttonStyle(WidgetTester tester) => tester
      .widget<ButtonStyleButton>(
        find.byWidgetPredicate((widget) => widget is ButtonStyleButton),
      )
      .style!;

  Color? ringColor(WidgetTester tester) => (tester
          .widget<DecoratedBox>(
            find
                .descendant(
                  of: find.byType(NChartButton),
                  matching: find.byType(DecoratedBox),
                )
                .first,
          )
          .decoration as BoxDecoration)
      .color;

  testWidgets('shows the text and icon and calls onPressed', (tester) async {
    var presses = 0;
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        home: Scaffold(
          body: NChartButton(text: 'Number chart', onPressed: () => presses++),
        ),
      ),
    );

    expect(find.text('Number chart'), findsOneWidget);
    expect(find.byIcon(Icons.list), findsOneWidget);
    await tester.tap(find.text('Number chart'));
    expect(presses, 1);

    // Theme defaults: secondary container pill in a surfaceContainerLow ring.
    final colors = naleluLightTheme.colorScheme;
    final style = buttonStyle(tester);
    expect(style.backgroundColor?.resolve({}), colors.secondaryContainer);
    expect(style.foregroundColor?.resolve({}), colors.onSecondaryContainer);
    expect(ringColor(tester), colors.surfaceContainerLow);
  });

  testWidgets('uses the given colors', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NChartButton(
            text: 'Chart',
            onPressed: () {},
            backgroundColor: const Color(0xFF000001),
            foregroundColor: const Color(0xFF000002),
            ringColor: const Color(0xFF000003),
          ),
        ),
      ),
    );

    final style = buttonStyle(tester);
    expect(style.backgroundColor?.resolve({}), const Color(0xFF000001));
    expect(style.foregroundColor?.resolve({}), const Color(0xFF000002));
    expect(ringColor(tester), const Color(0xFF000003));
  });

  testWidgets('NaChartButton opens the chart', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        home: Scaffold(
          body: NaChartButton(
            text: 'Number chart',
            chart: (_) => const Scaffold(body: Text('The chart')),
          ),
        ),
      ),
    );

    await tester.tap(find.text('Number chart'));
    await tester.pumpAndSettle();
    expect(find.text('The chart'), findsOneWidget);
  });
}
