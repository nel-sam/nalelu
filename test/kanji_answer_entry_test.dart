import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';

const _inputKey = ValueKey('test-universal-text-input');

void main() {
  testWidgets('shows progress dots and shared hint styling', (tester) async {
    var value = '';
    final theme = naleluLightTheme;

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: StatefulBuilder(
              builder: (context, setState) => _input(
                value: value,
                onChanged: (nextValue) => setState(() => value = nextValue),
              ),
            ),
          ),
        ),
      ),
    );

    expect(_dotFinder(0), findsOneWidget);
    expect(_dotFinder(1), findsOneWidget);
    expect(_dotFinder(2), findsOneWidget);
    expect(_dotColor(tester, 0), theme.colorScheme.outlineVariant);

    await tester.enterText(find.byType(TextField), 'あ');
    await tester.pump();

    expect(_dotColor(tester, 0), theme.colorScheme.primary);
    expect(_dotColor(tester, 1), theme.colorScheme.outlineVariant);
    expect(_entryBorderColor(tester), theme.colorScheme.tertiary);
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      theme.colorScheme.tertiary,
    );
    expect(
      tester.getSize(find.byKey(const ValueKey(
        'universal-text-input-hint-button-circle',
      ))),
      const Size(32, 32),
    );

    await tester.enterText(find.byType(TextField), 'あいう');
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.byType(RewardCheckBadge), findsOneWidget);
    expect(_dotColor(tester, 0), theme.colorScheme.tertiary);
    expect(_dotColor(tester, 1), theme.colorScheme.tertiary);
    expect(_dotColor(tester, 2), theme.colorScheme.tertiary);
  });

  testWidgets('shows the completed check immediately with reduce motion',
      (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        home: MediaQuery(
          data: const MediaQueryData(disableAnimations: true),
          child: Scaffold(
            body: _input(value: 'あいう', onChanged: (_) {}),
          ),
        ),
      ),
    );

    expect(find.byType(RewardCheckBadge), findsOneWidget);
    final scaleTransition = tester.widget<ScaleTransition>(
      find.descendant(
        of: find.byType(RewardCheckBadge),
        matching: find.byType(ScaleTransition),
      ),
    );
    expect(scaleTransition.scale.value, 1);
  });

  testWidgets('uses the hinted-answer theme color in dark mode',
      (tester) async {
    final themeColors = naleluDarkTheme.extension<NaleluThemeColors>()!;

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluDarkTheme,
        home: Scaffold(
          body: _input(value: 'あ', usedHint: true, onChanged: (_) {}),
        ),
      ),
    );

    // Dark mode uses a brighter gold than light mode, as in the dark mock.
    expect(
      themeColors.hintedCorrect,
      isNot(naleluLightTheme.extension<NaleluThemeColors>()!.hintedCorrect),
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      themeColors.hintedCorrect,
    );
    expect(_entryBorderColor(tester), themeColors.hintedCorrect);
  });
}

Widget _input({
  required String value,
  required ValueChanged<String> onChanged,
  bool usedHint = false,
}) {
  final attempt = AnswerAttempt();
  if (usedHint) attempt.useHint('answer');
  return NaUniversalTextInputWrapper(
    key: _inputKey,
    attempt: attempt,
    fieldKey: 'answer',
    value: value,
    correctValues: const ['あいう'],
    onChanged: onChanged,
  );
}

Finder _dotFinder(int index) =>
    find.byKey(ValueKey('universal-text-input-dot-$index'));

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(_dotFinder(index));
  return (dot.decoration! as BoxDecoration).color;
}

Color _entryBorderColor(WidgetTester tester) {
  final entry = tester.widget<Container>(
    find
        .descendant(
          of: find.byKey(_inputKey),
          matching: find.byType(Container),
        )
        .first,
  );
  return (entry.decoration! as BoxDecoration).border!.top.color;
}
