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
  await tester.pumpAndSettle();
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

/// Waits [stepDelay] in real time, then renders a frame.
Future<void> pause(WidgetTester tester) async {
  await Future<void>.delayed(stepDelay);
  await tester.pump();
}
