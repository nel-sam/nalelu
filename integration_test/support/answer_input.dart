import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/reward_check_badge.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';

import 'app.dart';
import 'keyboard.dart';

/// What an answer input should look like, as the learner sees it.
enum AnswerFeedback {
  /// Nothing typed: neutral border, no badge.
  empty,

  /// Text that can't lead to the answer: neutral border and text.
  incorrect,

  /// A correct beginning of the answer: green border and text.
  onTrack,

  /// The full answer without hints: green fill and a check badge.
  correct,

  /// A correct beginning after a hint: gold border and text.
  hintedOnTrack,

  /// The full answer after a hint: gold fill, no check badge.
  hintedCorrect,
}

/// Opens the keyboard on [input], checks the input stays visible above it,
/// then types [text] one character at a time, pausing between characters. When [feedbackWhileTyping] is given, checks every partial
/// value against it; the final value is not checked.
Future<void> typeSlowly(
  WidgetTester tester,
  Finder input,
  String text, {
  AnswerFeedback? feedbackWhileTyping,
}) async {
  final textField = find.descendant(
      of: input, matching: find.byType(TextField), matchRoot: true);
  // The software keyboard opens on focus; the whole input has to stay visible
  // above it.
  await openKeyboardOn(tester, input);
  expectAboveKeyboard(tester, input);
  final characters = text.runes.toList();
  for (var length = 1; length <= characters.length; length++) {
    await tester.enterText(
      textField,
      String.fromCharCodes(characters.take(length)),
    );
    await pause(tester);
    if (feedbackWhileTyping != null && length < characters.length) {
      expectAnswerFeedback(tester, input, feedbackWhileTyping);
    }
  }
  await settle(tester);
}

/// Moves focus off the answer input, like dismissing the keyboard.
Future<void> leaveAnswerInput(WidgetTester tester) async {
  FocusManager.instance.primaryFocus?.unfocus();
  await hideKeyboard(tester);
  await pause(tester);
  await settle(tester);
}

/// Taps the hint button of [input] once.
Future<void> tapHint(WidgetTester tester, Finder input) async {
  final hintButton = find.descendant(
    of: input,
    matching: find.byTooltip(NA.t('hint')),
  );
  await tester.ensureVisible(hintButton);
  await tester.tap(hintButton);
  await pause(tester);
  await settle(tester);
}

void expectAnswerFeedback(
  WidgetTester tester,
  Finder input,
  AnswerFeedback feedback,
) {
  final theme = Theme.of(tester.element(input));
  final colors = theme.colorScheme;
  final hinted =
      theme.extension<NaleluThemeColors>()?.hintedCorrect ?? colors.secondary;

  final (border, fill, text, badge) = switch (feedback) {
    AnswerFeedback.empty => (colors.primary, colors.surface, null, false),
    AnswerFeedback.incorrect => (
        colors.primary,
        colors.surface,
        colors.onSurface,
        false
      ),
    AnswerFeedback.onTrack => (
        colors.tertiary,
        colors.surface,
        colors.tertiary,
        false
      ),
    AnswerFeedback.correct => (
        colors.tertiary,
        colors.tertiaryContainer,
        colors.tertiary,
        true
      ),
    AnswerFeedback.hintedOnTrack => (hinted, colors.surface, hinted, false),
    AnswerFeedback.hintedCorrect => (
        hinted,
        colors.secondaryContainer,
        hinted,
        false
      ),
  };

  final decoration = tester
      .widget<Container>(
        find.descendant(of: input, matching: find.byType(Container)).first,
      )
      .decoration! as BoxDecoration;
  final textField = tester.widget<TextField>(
    find.descendant(of: input, matching: find.byType(TextField)),
  );

  final reason = 'answer input should look $feedback';
  expect((decoration.border! as Border).top.color, border, reason: reason);
  expect(decoration.color, fill, reason: reason);
  if (text != null) expect(textField.style?.color, text, reason: reason);
  expect(
    find.descendant(of: input, matching: find.byType(RewardCheckBadge)),
    badge ? findsOneWidget : findsNothing,
    reason: reason,
  );
}

/// How many answer inputs are on screen.
int answerInputCount(WidgetTester tester) =>
    find.byType(UniversalTextInput).evaluate().length;

/// The [index]th answer input on screen.
Finder answerInput([int index = 0]) =>
    find.byType(UniversalTextInput).at(index);

/// The Clear button. Kanji and Doushi show it as an icon with a tooltip when
/// space is tight, so match either form.
Finder clearButton() {
  final labelled = find.text(NA.t('clear'));
  return labelled.evaluate().isNotEmpty
      ? labelled
      : find.byTooltip(NA.t('clear'));
}

/// Checks that the reward sheet is open, its palette, and its message.
void expectRewardSheet(
  WidgetTester tester, {
  required bool hinted,
  required String message,
}) {
  final sheetFinder = find.byType(ExerciseRewardSheet);
  expect(sheetFinder, findsOneWidget);
  final colors = Theme.of(tester.element(sheetFinder)).colorScheme;
  expect(
    tester.widget<ExerciseRewardSheet>(sheetFinder).backgroundColor,
    hinted ? colors.secondaryContainer : colors.tertiaryContainer,
  );
  expect(
    find.descendant(of: sheetFinder, matching: find.text(message)),
    findsOneWidget,
  );
}

/// Taps the reward sheet's continue button, labelled [label].
Future<void> continueFromRewardSheet(WidgetTester tester, String label) async {
  await tester.tap(
    find.descendant(
      of: find.byType(ExerciseRewardSheet),
      matching: find.text(label),
    ),
  );
  await settle(tester);
}
