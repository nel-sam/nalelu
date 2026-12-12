import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

/// Height of the iPhone Japanese romaji keyboard with its suggestion bar, in
/// logical pixels: on an iPhone SE ([useSmallPhone]) or on the larger
/// simulator. The simulator often has its hardware keyboard attached and never
/// shows the software one, so tests fake it with this inset.
double keyboardHeight(WidgetTester tester) {
  final view = tester.view;
  final screenHeight = view.physicalSize.height / view.devicePixelRatio;
  return screenHeight < 700 ? 260 : 346;
}

/// Shows a fake software keyboard, like the one iOS opens on a focused field.
Future<void> showKeyboard(WidgetTester tester) async {
  final view = tester.view;
  view.viewInsets =
      FakeViewPadding(bottom: keyboardHeight(tester) * view.devicePixelRatio);
  await settle(tester);
}

/// Hides the fake keyboard from [showKeyboard].
Future<void> hideKeyboard(WidgetTester tester) async {
  tester.view.viewInsets = FakeViewPadding.zero;
  await settle(tester);
}

/// Checks that [finder] is fully on screen with the keyboard open: below the
/// status bar, above the keyboard, and not scrolled out of its scroll view
/// (e.g. under a pinned action bar).
void expectAboveKeyboard(WidgetTester tester, Finder finder) {
  final view = tester.view;
  final screenHeight = view.physicalSize.height / view.devicePixelRatio;
  final keyboardTop =
      screenHeight - view.viewInsets.bottom / view.devicePixelRatio;
  final statusBarBottom = view.padding.top / view.devicePixelRatio;
  final rect = tester.getRect(finder);
  final reason = '$finder should be visible above the keyboard '
      '(at $rect, keyboard top $keyboardTop)';

  expect(rect.top, greaterThanOrEqualTo(statusBarBottom - 0.5), reason: reason);
  expect(rect.bottom, lessThanOrEqualTo(keyboardTop + 0.5), reason: reason);

  final scrollable =
      find.ancestor(of: finder, matching: find.byType(Scrollable));
  if (scrollable.evaluate().isNotEmpty) {
    final viewport = tester.getRect(scrollable.first);
    expect(rect.top, greaterThanOrEqualTo(viewport.top - 0.5), reason: reason);
    expect(rect.bottom, lessThanOrEqualTo(viewport.bottom + 0.5),
        reason: reason);
  }
}

/// Focuses the text field in [input] (or [input] itself, if it is one) and
/// opens the fake keyboard.
Future<void> openKeyboardOn(WidgetTester tester, Finder input) async {
  final field = find
      .descendant(of: input, matching: find.byType(TextField), matchRoot: true)
      .first;
  // Scroll it to the middle like a user would, not to the very top: what's
  // above an input (its sentence, the clock) is what it answers.
  await Scrollable.ensureVisible(tester.element(field), alignment: 0.5);
  await settle(tester);
  // Focus it first like a user would; enterText alone doesn't reliably
  // reattach the keyboard after the field lost focus. A focused field is left
  // alone: tapping it again opens and closes iOS's text menu.
  if (!(tester.widget<TextField>(field).focusNode?.hasFocus ?? false)) {
    await tester.tap(field);
    await settle(tester);
  }
  await showKeyboard(tester);
}
