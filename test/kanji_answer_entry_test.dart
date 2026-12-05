import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_answer_entry.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_check_badge.dart';

void main() {
  testWidgets('shows one progress dot per kana and fills them as typed',
      (tester) async {
    var value = '';
    final theme = naleluLightTheme;

    await tester.pumpWidget(
      MaterialApp(
        theme: theme,
        home: Scaffold(
          body: Center(
            child: StatefulBuilder(
              builder: (context, setState) => KanjiAnswerEntry(
                answer: 'あいう',
                value: value,
                hintLabel: 'Hint',
                onChanged: (nextValue) => setState(() => value = nextValue),
                onHintUsed: () {},
              ),
            ),
          ),
        ),
      ),
    );

    expect(find.byKey(const ValueKey('kanji-answer-dot-0')), findsOneWidget);
    expect(find.byKey(const ValueKey('kanji-answer-dot-1')), findsOneWidget);
    expect(find.byKey(const ValueKey('kanji-answer-dot-2')), findsOneWidget);
    expect(
      _dotColor(tester, 0),
      theme.colorScheme.outlineVariant,
    );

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
      tester.getSize(find.byKey(const ValueKey('kanji-hint-button-circle'))),
      const Size(32, 32),
    );

    await tester.enterText(find.byType(TextField), 'あいう');
    await tester.pump(const Duration(milliseconds: 700));

    expect(find.byType(KanjiCheckBadge), findsOneWidget);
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
            body: KanjiAnswerEntry(
              answer: 'あ',
              value: 'あ',
              hintLabel: 'Hint',
              onChanged: (_) {},
              onHintUsed: () {},
            ),
          ),
        ),
      ),
    );

    expect(find.byType(KanjiCheckBadge), findsOneWidget);
    final scaleTransition = tester.widget<ScaleTransition>(
      find.descendant(
        of: find.byType(KanjiCheckBadge),
        matching: find.byType(ScaleTransition),
      ),
    );
    expect(scaleTransition.scale.value, 1);
  });

  testWidgets('uses the light theme hinted-answer gold in dark mode',
      (tester) async {
    final themeColors = naleluDarkTheme.extension<NaleluThemeColors>()!;

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluDarkTheme,
        home: Scaffold(
          body: KanjiAnswerEntry(
            answer: 'あい',
            value: 'あ',
            hintLabel: 'Hint',
            usedHint: true,
            hintedCorrectColor: themeColors.hintedCorrect,
            onHintedCorrectColor: themeColors.onHintedCorrect,
            onChanged: (_) {},
            onHintUsed: () {},
          ),
        ),
      ),
    );

    expect(
      themeColors.hintedCorrect,
      naleluLightTheme.extension<NaleluThemeColors>()!.hintedCorrect,
    );
    expect(
      tester.widget<TextField>(find.byType(TextField)).style!.color,
      themeColors.hintedCorrect,
    );
    expect(_entryBorderColor(tester), themeColors.hintedCorrect);
  });
}

Color? _dotColor(WidgetTester tester, int index) {
  final dot = tester.widget<Container>(
    find.byKey(ValueKey('kanji-answer-dot-$index')),
  );
  return (dot.decoration! as BoxDecoration).color;
}

Color _entryBorderColor(WidgetTester tester) {
  final entry = tester.widget<Container>(
    find.byKey(const ValueKey('kanji-answer-entry')),
  );
  return (entry.decoration! as BoxDecoration).border!.top.color;
}
