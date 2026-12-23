import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/main.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/login_page.dart';
import 'package:nalelu/widgets/menu/main_menu.dart';
import 'package:nrs_flutter_lib/auth/n_account_service.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
const _appAuthChannel = MethodChannel('crossingthestreams.io/flutter_appauth');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('logging in on the first-launch login page opens the menu',
      (tester) async {
    // Tall: the test font wraps text to far more lines than on a phone.
    tester.view.physicalSize = const Size(390, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    // A fresh install: the keyboard message comes first.
    SharedPreferences.setMockInitialValues({});
    final stored = <String, String>{};
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_secureStorageChannel, (call) async {
      final arguments = call.arguments as Map;
      final key = arguments['key'] as String;
      if (call.method == 'write') stored[key] = arguments['value'] as String;
      if (call.method == 'delete') stored.remove(key);
      return call.method == 'read' ? stored[key] : null;
    });
    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => {
        'idToken': 'id',
        'accessToken': 'access',
        'refreshToken': 'refresh',
      },
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(_secureStorageChannel, null);
      messenger.setMockMethodCallHandler(_appAuthChannel, null);
    });

    final api = MockClient(
      (_) async => http.Response(jsonEncode({'enableAuth': true}), 200),
    );
    final config = ConfigNotifier(
      configService: ConfigService(client: api, baseUrl: 'https://api.test'),
    );
    addTearDown(config.dispose);
    await config.load();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: config),
          ChangeNotifierProvider(
            create: (_) => NAuthNotifier(
              accountService: NAccountService(
                api: NApiClient(
                  client: MockClient((_) async => http.Response('', 503)),
                  baseUrl: 'https://api.test',
                ),
              ),
            )..load(),
          ),
        ],
        child: MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: const NaleluHomePage(),
        ),
      ),
    );
    await _pump(tester);

    await tester.tap(find.text(NA.t('continue')));
    await _pump(tester);
    expect(find.byType(LoginPage), findsOneWidget);

    await tester.tap(find.text(NA.t('login')));
    await _pump(tester);

    expect(find.byType(LoginPage), findsNothing);
    expect(find.byType(MainMenu), findsOneWidget);
  });
}

/// The spinners never settle, so pump a fixed time.
Future<void> _pump(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
