import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/coach/coach_question_page.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/menus/kanji_premium_levels_card.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/shared/kanji_tile.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/clock.dart';

import 'support/answer_input.dart';
import 'support/app.dart';
import 'support/keyboard.dart';

/// Every screen on the smallest supported iPhone (SE), scrolled to the end:
/// Flutter fails the test on any overflow. Screens with inputs also check
/// that the keyboard doesn't cover the input being typed in, or the buttons
/// needed next.
///
/// The simulator can't display this layout, so these runs can't be watched.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('main menu and coach intro', (tester) async {
    await startApp(tester, smallPhone: true);
    await scrollToEnd(tester);

    await tapAndSettle(tester, find.text(NA.t('coach')).first);
    await scrollToEnd(tester);
  });

  testWidgets('coach question', (tester) async {
    await startApp(tester, smallPhone: true);
    await tapAndSettle(tester, find.text(NA.t('coach')).first);
    await tapAndSettle(tester, find.text(NA.t('next')));
    await pumpUntilFound(tester, find.byType(CoachQuestionPage));

    final selected = find.byIcon(Icons.radio_button_checked);
    final next = find.text(NA.t('next'));
    final previous = find.byTooltip(NA.t('previous'));

    await tapAndSettle(tester, find.byType(ListTile).first);
    expect(selected, findsOneWidget);

    // The last choice can be scrolled clear of the buttons under the list.
    // There is no keyboard here, so this checks against the whole screen.
    await scrollToEnd(tester);
    expectAboveKeyboard(
      tester,
      find.widgetWithText(ListTile, NA.t('i_dont_know')),
    );
    expectAboveKeyboard(tester, next);
    expectAboveKeyboard(tester, previous);

    await tapAndSettle(tester, next);
    expect(selected, findsNothing);
    await tapAndSettle(tester, previous);
    expect(selected, findsOneWidget);
  });

  testWidgets('kanji levels without premium', (tester) async {
    await _openKanjiMenu(tester);
    await tapAndSettle(tester, find.text(NA.t('kanji_add_level')));
    await scrollToEnd(tester);
    expect(find.byType(KanjiPremiumLevelsCard), findsOneWidget);
    for (final level in KanjiLevel.values) {
      expect(
        find.text('JLPT ${level.label}'),
        level.isPremium ? findsNothing : findsOneWidget,
      );
    }
  });

  testWidgets('kanji menus, progress and detail dialog', (tester) async {
    await _openKanjiMenu(
      tester,
      config: const Config(enablePremiumLevels: true),
    );
    await scrollToEnd(tester);

    // N5 is already on. Turn on the rest, so every level is listed.
    await tapAndSettle(tester, find.text(NA.t('kanji_add_level')));
    expect(find.byType(KanjiPremiumLevelsCard), findsNothing);
    for (final level in KanjiLevel.values.skip(1)) {
      final tile = find.text('JLPT ${level.label}');
      await tester.ensureVisible(tile);
      await tapAndSettle(tester, tile);
    }
    await tapAndSettle(tester, find.text(NA.t('kanji_done')));
    for (final level in KanjiLevel.values) {
      expect(
        find.byKey(ValueKey('kanji-level-progress-${level.name}')),
        findsOneWidget,
      );
    }
    await scrollToEnd(tester);

    final chooseKanji = find.text(NA.t('kanji_choose'));
    await tester.ensureVisible(chooseKanji);
    await tapAndSettle(tester, chooseKanji);
    await scrollToEnd(tester);
    await _back(tester);

    await tester.ensureVisible(
      find.byKey(const ValueKey('kanji-level-progress-n5')),
    );

    await tapAndSettle(
      tester,
      find.byKey(const ValueKey('kanji-level-progress-n5')),
    );
    await scrollToEnd(tester);
    await tapAndSettle(tester, find.byType(KanjiTile).last);
    await scrollToEnd(tester);
    await tapAndSettle(tester, find.text(NA.t('kanji_done')));
  });

  testWidgets('kanji exercise with the keyboard open', (tester) async {
    await _openKanjiMenu(tester);
    await tapAndSettle(tester, find.text(NA.t('start')));
    await scrollToEnd(tester);

    await _expectEachInputAboveKeyboard(
      tester,
      button: NA.t('next'),
      question: (input) =>
          find.ancestor(of: input, matching: find.byType(KanjiPhraseCard)),
    );
  });

  testWidgets('verb menus and pick verbs with the keyboard open',
      (tester) async {
    await _openVerbsMenu(tester);
    await scrollToEnd(tester);

    await tapAndSettle(tester, find.text(NA.t('doushi_choose_verbs')));
    await scrollToEnd(tester);

    await tapAndSettle(tester, find.text(NA.t('doushi_pick_individual')));
    await scrollToEnd(tester);
    final start = find.textContaining(NA.t('doushi_start_with'));
    expect(start, findsOneWidget);

    // Searching needs the room, so Start waits for the keyboard to close.
    await openKeyboardOn(tester, find.byType(TextField));
    expectAboveKeyboard(tester, find.byType(TextField));
    expect(start, findsNothing);
    await hideKeyboard(tester);
    expect(start, findsOneWidget);
  });

  testWidgets('verb exercise with the keyboard open, and the verb chart',
      (tester) async {
    await _openVerbsMenu(tester);
    await tapAndSettle(tester, find.text(NA.t('start')));
    await scrollToEnd(tester);

    await openKeyboardOn(tester, answerInput());
    expectAboveKeyboard(tester, answerInput());
    expectAboveKeyboard(tester, find.text(NA.t('next_verb')));
    _expectChartHiddenWhileTyping(NA.t('verbChart'));
    await hideKeyboard(tester);

    await tapAndSettle(tester, find.text(NA.t('verbChart')));
    await scrollToEnd(tester);
  });

  testWidgets('numbers menu, time with the keyboard open and number chart',
      (tester) async {
    await _openNumbersMenu(tester);
    await scrollToEnd(tester);

    await tapAndSettle(
      tester,
      find.widgetWithText(SquareMenuCard, NA.t('time')),
    );
    await scrollToEnd(tester);
    // Three fields stack up here: each has to be visible when focused, and
    // the clock with it.
    await _expectEachInputAboveKeyboard(
      tester,
      question: (_) => find.byType(Clock),
    );
    _expectChartHiddenWhileTyping(NA.t('numberChart'));
    await hideKeyboard(tester);

    await tapAndSettle(tester, find.text(NA.t('numberChart')));
    await scrollToEnd(tester);
  });

  testWidgets('age with the keyboard open', (tester) async {
    await _openNumbersMenu(tester);
    await tapAndSettle(
      tester,
      find.widgetWithText(SquareMenuCard, NA.t('age')),
    );
    await scrollToEnd(tester);

    await _expectEachInputAboveKeyboard(tester, button: NA.t('next'));
    _expectChartHiddenWhileTyping(NA.t('numberChart'));
  });

  testWidgets('counting categories and counting with the keyboard open',
      (tester) async {
    await _openNumbersMenu(tester);
    await tapAndSettle(tester, find.text(NA.t('counting')));
    await scrollToEnd(tester);

    await tapAndSettle(tester, find.text(NA.t('start')));
    await scrollToEnd(tester);
    await _expectEachInputAboveKeyboard(tester, button: NA.t('next'));
    _expectChartHiddenWhileTyping(NA.t('numberChart'));
  });
}

/// Scrolls every scroll view on screen to its end, a few times over for lists
/// that build more rows as they go.
Future<void> scrollToEnd(WidgetTester tester) async {
  for (var pass = 0; pass < 5; pass++) {
    var moved = false;
    for (final state in tester.stateList<ScrollableState>(
      find.byType(Scrollable),
    )) {
      final position = state.position;
      if (position.pixels >= position.maxScrollExtent) continue;
      position.jumpTo(position.maxScrollExtent);
      moved = true;
    }
    await settle(tester);
    if (!moved) return;
  }
}

/// Focuses each answer input in turn with the keyboard open, checking that it,
/// the [question] it answers and the [button] the learner needs next are all
/// above the keyboard and not scrolled away under the top of the screen.
Future<void> _expectEachInputAboveKeyboard(
  WidgetTester tester, {
  String? button,
  Finder Function(Finder input)? question,
}) async {
  final inputs = answerInputCount(tester);
  expect(inputs, greaterThan(0));
  for (var index = 0; index < inputs; index++) {
    final input = answerInput(index);
    await openKeyboardOn(tester, input);
    expectAboveKeyboard(tester, input);
    if (question != null) expectAboveKeyboard(tester, question(input));
    if (button != null) expectAboveKeyboard(tester, find.text(button));
  }
}

/// The chart button gives the input room while the keyboard is open.
void _expectChartHiddenWhileTyping(String chart) =>
    expect(find.text(chart), findsNothing);

Future<void> _back(WidgetTester tester) =>
    tapAndSettle(tester, find.byIcon(Icons.arrow_back).last);

Future<void> _openKanjiMenu(
  WidgetTester tester, {
  Config config = const Config(),
}) async {
  await startApp(tester, smallPhone: true, config: config);
  await tapAndSettle(tester, find.widgetWithText(WideMenuCard, NA.t('kanji')));
}

Future<void> _openVerbsMenu(WidgetTester tester) async {
  await startApp(tester, smallPhone: true);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('verbs')),
  );
}

Future<void> _openNumbersMenu(WidgetTester tester) async {
  await startApp(tester, smallPhone: true);
  await tapAndSettle(
    tester,
    find.widgetWithText(SquareMenuCard, NA.t('numbersExercise')),
  );
}
