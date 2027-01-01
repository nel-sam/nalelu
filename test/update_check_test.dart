import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/main.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nrs_flutter_lib/update/n_app_version.dart';
import 'package:nrs_flutter_lib/update/n_update_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/fixed_config_service.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({'isFirstTime': false});
    NAppVersion.current = NAppVersion.tryParse('1.9.0');
  });
  tearDown(() => NAppVersion.current = null);

  /// Opens the app with [minimum] as the oldest supported version.
  Future<void> open(WidgetTester tester, String minimum) async {
    // The translations are big enough to be decoded in an isolate, which only
    // real time waits for.
    await tester.runAsync(() async {
      await tester.pumpWidget(NaleluApp(
        showAds: false,
        configService: FixedConfigService(
          Config(enableAuth: false, minSupportedVersion: minimum),
        ),
      ));
      for (var i = 0;
          i < 100 &&
              find.byType(MainMenu).evaluate().isEmpty &&
              find.byType(NUpdatePage).evaluate().isEmpty;
          i++) {
        await Future<void>.delayed(const Duration(milliseconds: 20));
        await tester.pump();
      }
    });
  }

  testWidgets('a version that is too old asks to update', (tester) async {
    await open(tester, '1.10.0');
    expect(find.byType(NUpdatePage), findsOneWidget);
    expect(find.byType(MainMenu), findsNothing);
    expect(find.text('Time to update'), findsOneWidget);
    await tester.pumpWidget(const SizedBox());
  });

  testWidgets('a supported version opens the menu', (tester) async {
    await open(tester, '1.9.0');
    expect(find.byType(MainMenu), findsOneWidget);
    expect(find.byType(NUpdatePage), findsNothing);
    await tester.pumpWidget(const SizedBox());
  });

  group('the config', () {
    late List<http.Response> responses;

    ConfigNotifier notifier() {
      final notifier = ConfigNotifier(
        configService: ConfigService(
          client: MockClient((_) async => responses.removeAt(0)),
          baseUrl: 'https://api.test',
        ),
      );
      addTearDown(notifier.dispose);
      return notifier;
    }

    http.Response config(Object? minimum) => http.Response(
          jsonEncode({'enableAuth': true, 'minSupportedVersion': minimum}),
          200,
        );

    test('a value that is not text is left out', () async {
      responses = [config(2)];
      final state = notifier();
      await state.load();
      expect(state.state.loadError, isNull);
      expect(state.state.config.minSupportedVersion, isNull);
    });

    test('a refresh takes a new minimum, and a failed one changes nothing',
        () async {
      responses = [config('1.0.0'), config('2.0.0'), http.Response('', 503)];
      final state = notifier();
      await state.refresh();
      expect(responses, hasLength(3), reason: 'nothing to refresh yet');

      await state.load();
      await state.refresh();
      expect(state.state.config.minSupportedVersion, '2.0.0');
      await state.refresh();
      expect(responses, isEmpty);
      expect(state.state.config.minSupportedVersion, '2.0.0');
    });

    test('a refresh that a load overtook is dropped', () async {
      responses = [config('1.0.0'), config('2.0.0'), config('3.0.0')];
      final state = notifier();
      await state.load();
      final refresh = state.refresh();
      await state.load();
      await refresh;
      expect(state.state.config.minSupportedVersion, '3.0.0');
    });
  });
}
