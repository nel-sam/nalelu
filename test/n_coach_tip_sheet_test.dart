import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';

void main() {
  testWidgets('renders the tip and invokes its chart action', (tester) async {
    var chartPressed = false;

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: NCoachTipSheet(
            coachLabel: 'Coach tip',
            avatar: '師',
            title: 'Write the time in hiragana',
            description: 'Use Sino numbers for the time.',
            examplesTitle: 'Sino numbers',
            examples: const [
              NCoachTipExample(number: '1', reading: 'いち'),
              NCoachTipExample(number: '2', reading: 'に'),
              NCoachTipExample(number: '3', reading: 'さん'),
            ],
            linkText: 'See the Number chart',
            onLinkPressed: () => chartPressed = true,
            dismissText: 'Got it',
          ),
        ),
      ),
    );

    expect(find.text('Write the time in hiragana'), findsOneWidget);
    expect(find.text('Use Sino numbers for the time.'), findsOneWidget);
    expect(find.text('いち'), findsOneWidget);
    expect(find.text('に'), findsOneWidget);
    expect(find.text('さん'), findsOneWidget);

    await tester.tap(find.text('See the Number chart'));
    expect(chartPressed, isTrue);
  });

  testWidgets('uses a readable text color for example readings in dark mode',
      (tester) async {
    final theme = ThemeData.dark().copyWith(
      colorScheme: ThemeData.dark().colorScheme.copyWith(
            primaryContainer: Colors.orange.shade100,
            onPrimaryContainer: Colors.brown.shade900,
          ),
    );

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: NCoachTipSheet(
            coachLabel: 'Coach tip',
            avatar: '師',
            title: 'Write the time in hiragana',
            description: 'For the hours, use Sino numbers.',
            examplesTitle: 'Sino numbers',
            examples: const [
              NCoachTipExample(number: '1', reading: 'いち'),
            ],
            linkText: 'See the Number chart',
            onLinkPressed: () {},
            dismissText: 'Got it',
          ),
        ),
      ),
    );

    final reading = tester.widget<Text>(find.text('いち'));
    expect(reading.style?.color, theme.colorScheme.onPrimaryContainer);
  });
}
