import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nrs_flutter_lib/widgets/n_coach_tip_sheet.dart';

void main() {
  testWidgets('renders the tip, and the link closes it and opens the page',
      (tester) async {
    // Opened as a real sheet over a page, so the link has a sheet to close.
    await tester.pumpWidget(
      MaterialApp(
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showCoachTipSheet(
                context: context,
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
                linkDestination: (_) => const Text('Number chart page'),
                dismissText: 'Got it',
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();

    expect(find.text('Write the time in hiragana'), findsOneWidget);
    expect(find.text('Use Sino numbers for the time.'), findsOneWidget);
    expect(find.text('いち'), findsOneWidget);
    expect(find.text('に'), findsOneWidget);
    expect(find.text('さん'), findsOneWidget);

    await tester.tap(find.text('See the Number chart'));
    await tester.pumpAndSettle();
    expect(find.text('Number chart page'), findsOneWidget);
    expect(find.byType(NCoachTipSheet), findsNothing);

    // Back from the chart lands on the page that showed the tip.
    tester.state<NavigatorState>(find.byType(Navigator)).pop();
    await tester.pumpAndSettle();
    expect(find.text('open'), findsOneWidget);
  });

  testWidgets('without a link there is only the dismiss button',
      (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: NCoachTipSheet(
            coachLabel: 'Coach tip',
            avatar: '師',
            title: 'Write the time in hiragana',
            description: 'For the hours, use Sino numbers.',
            examplesTitle: '',
            examples: [],
            dismissText: 'Got it',
          ),
        ),
      ),
    );

    expect(find.byType(TextButton), findsNothing);
    expect(find.text('Got it'), findsOneWidget);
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
            linkDestination: (_) => const SizedBox(),
            dismissText: 'Got it',
          ),
        ),
      ),
    );

    final reading = tester.widget<Text>(find.text('いち'));
    expect(reading.style?.color, theme.colorScheme.onPrimaryContainer);
  });

  testWidgets('the sheet reaches the bottom edge, past the home indicator',
      (tester) async {
    await _openOnPhone(tester);

    // The safe area is inside the sheet, so the inset is painted in the
    // sheet's color instead of showing the page through a gap.
    expect(tester.getBottomLeft(find.byType(NCoachTipSheet)).dy, 844);
    expect(
      tester.getBottomLeft(find.text('Got it')).dy,
      lessThanOrEqualTo(844 - 34),
    );
  });

  testWidgets('long readings shrink to one line, short ones keep full size',
      (tester) async {
    await _openOnPhone(tester);

    for (final reading in ['ひとつ', 'ふたつ', 'みっつ']) {
      final text = tester.widget<Text>(find.text(reading));
      expect(text.maxLines, 1);
      // Painted height of one line, after any shrinking.
      final painted = tester.getRect(find.text(reading)).height;
      final fontSize = text.style!.fontSize!;
      expect(painted, lessThan(fontSize * 2), reason: '$reading wrapped');
    }
  });

  testWidgets('short Sino readings are not shrunk', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: SizedBox(
            width: 390,
            child: NCoachTipSheet(
              coachLabel: 'Coach tip',
              avatar: '師',
              title: 'Time',
              description: 'Use Sino numbers.',
              examplesTitle: 'Sino numbers',
              examples: const [
                NCoachTipExample(number: '1', reading: 'いち'),
                NCoachTipExample(number: '2', reading: 'に'),
                NCoachTipExample(number: '3', reading: 'さん'),
              ],
              linkText: 'See the Number chart',
              linkDestination: (_) => const SizedBox(),
              dismissText: 'Got it',
            ),
          ),
        ),
      ),
    );

    for (final reading in ['いち', 'に', 'さん']) {
      final box = find.ancestor(
        of: find.text(reading),
        matching: find.byType(FittedBox),
      );
      // FittedBox only scales down when the child is wider than the space.
      expect(
        tester.getSize(box).width,
        tester.renderObject<RenderBox>(find.text(reading)).size.width,
      );
    }
  });

  testWidgets('every example card is the same width', (tester) async {
    await _openOnPhone(tester);

    final widths = [
      for (final reading in ['ひとつ', 'ふたつ', 'みっつ'])
        tester
            .getSize(
              find
                  .ancestor(
                    of: find.text(reading),
                    matching: find.byType(Container),
                  )
                  .first,
            )
            .width,
    ];
    expect(widths.toSet(), hasLength(1), reason: 'Card widths: $widths');
  });
}

void _showTip(BuildContext context) => showCoachTipSheet(
      context: context,
      coachLabel: 'Coach tip',
      avatar: '師',
      title: 'General things',
      description: 'Use native numbers.',
      examplesTitle: 'Native numbers',
      examples: const [
        NCoachTipExample(number: '1', reading: 'ひとつ'),
        NCoachTipExample(number: '2', reading: 'ふたつ'),
        NCoachTipExample(number: '3', reading: 'みっつ'),
      ],
      linkText: 'See the Number chart',
      linkDestination: (_) => const SizedBox(),
      dismissText: 'Got it',
    );

Future<void> _openOnPhone(WidgetTester tester) async {
  // A phone with a home indicator, like the iPhone in the screenshots.
  tester.view.physicalSize = const Size(390, 844);
  tester.view.devicePixelRatio = 1;
  tester.view.padding = const FakeViewPadding(bottom: 34);
  addTearDown(tester.view.reset);

  await tester.pumpWidget(
    MaterialApp(
      home: Builder(
        builder: (context) => Scaffold(
          body: TextButton(
            onPressed: () => _showTip(context),
            child: const Text('open'),
          ),
        ),
      ),
    ),
  );
  await tester.tap(find.text('open'));
  await tester.pumpAndSettle();
}
