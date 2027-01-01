import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Size;
import 'package:nalelu/main.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'local_config_service.dart';

/// Pause used between typed characters and hint taps so the color changes are
/// visible on the simulator. Pass `--dart-define=TYPING_DELAY_MS=0` for fast
/// runs (e.g. CI).
const stepDelay = Duration(
  milliseconds: int.fromEnvironment('TYPING_DELAY_MS', defaultValue: 100),
);

/// Starts the app at the main menu with empty storage and ads turned off.
///
/// This runs against the app's real storage on the device, which is why the
/// launch configs pin these tests to a simulator.
///
/// With [smallPhone] the app is laid out as on the smallest supported iPhone
/// (see [useSmallPhone]). The simulator can't display that layout, so those
/// runs can't be watched.
Future<void> startApp(
  WidgetTester tester, {
  bool smallPhone = false,
  // No accounts, so the app opens on the menu and not on the login page.
  Config config = const Config(enableAuth: false),
}) async {
  if (smallPhone) useSmallPhone(tester);
  // The simulator opens its own keyboard when a field gets focus. Keep it out
  // of the layout; tests that need a keyboard open one with showKeyboard.
  tester.view.viewInsets = FakeViewPadding.zero;
  addTearDown(tester.view.resetViewInsets);
  final preferences = await SharedPreferences.getInstance();
  await preferences.clear();
  await preferences.setBool('isFirstTime', false);

  await tester.pumpWidget(
    NaleluApp(showAds: false, configService: LocalConfigService(config)),
  );
  await tester.pumpAndSettle();
}

/// Taps [finder] and waits for the resulting navigation or animation.
Future<void> tapAndSettle(WidgetTester tester, Finder finder) async {
  await tester.ensureVisible(finder);
  await settle(tester);
  await tester.tap(finder);
  await settle(tester);
}

/// Lets navigation and animations finish. Unlike pumpAndSettle this also
/// returns on screens with a never-ending animation (Jikan's blinking clock
/// colon): it stops once no frame is scheduled or after [maxWait].
Future<void> settle(
  WidgetTester tester, {
  Duration maxWait = const Duration(milliseconds: 800),
}) async {
  final end = DateTime.now().add(maxWait);
  do {
    await Future<void>.delayed(const Duration(milliseconds: 16));
    await tester.pump();
  } while (tester.binding.hasScheduledFrame && DateTime.now().isBefore(end));
}

/// Waits [stepDelay] in real time, then renders a frame.
Future<void> pause(WidgetTester tester) async {
  await Future<void>.delayed(stepDelay);
  await tester.pump();
}

/// Pumps until [condition] holds, for screens that rebuild on a timer (e.g.
/// ExerciseNavNotifier's debounced notifications) that [settle] doesn't wait
/// for.
Future<void> pumpUntil(
  WidgetTester tester,
  bool Function() condition, {
  String description = 'condition',
  Duration timeout = const Duration(seconds: 5),
}) async {
  final end = DateTime.now().add(timeout);
  while (!condition()) {
    if (DateTime.now().isAfter(end)) fail('Timed out waiting for $description');
    await Future<void>.delayed(const Duration(milliseconds: 50));
    await tester.pump();
  }
  await settle(tester);
}

/// Pumps until [finder] matches. See [pumpUntil].
Future<void> pumpUntilFound(WidgetTester tester, Finder finder) => pumpUntil(
      tester,
      () => finder.evaluate().isNotEmpty,
      description: '$finder',
    );

/// Lays the app out as on an iPhone SE (375x667, 20pt status bar, no home
/// indicator), where tight layouts and the keyboard covering inputs show up
/// first. Only changes what Flutter is told about the screen.
void useSmallPhone(WidgetTester tester) {
  final view = tester.view;
  const ratio = 2.0;
  view.devicePixelRatio = ratio;
  view.physicalSize = const Size(375 * ratio, 667 * ratio);
  view.padding = const FakeViewPadding(top: 20 * ratio);
  view.viewPadding = const FakeViewPadding(top: 20 * ratio);
  addTearDown(view.reset);
}
