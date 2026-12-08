import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/main.dart';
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
Future<void> startApp(WidgetTester tester) async {
  final preferences = await SharedPreferences.getInstance();
  await preferences.clear();
  await preferences.setBool('isFirstTime', false);

  await tester.pumpWidget(
    NaleluApp(showAds: false, configService: LocalConfigService()),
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
