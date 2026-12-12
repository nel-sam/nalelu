import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/auth/login_button.dart';
import 'package:provider/provider.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
const _appAuthChannel =
    MethodChannel('crossingthestreams.io/flutter_appauth');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('login and logout load the config again for that user',
      (tester) async {
    final payload = base64Url.encode(utf8.encode(jsonEncode({
      'exp': DateTime.now()
              .add(const Duration(hours: 1))
              .millisecondsSinceEpoch ~/
          1000,
    })));
    final accessToken = 'header.$payload.signature';

    final stored = <String, String>{};
    final messenger = tester.binding.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(_secureStorageChannel, (call) async {
      final arguments = call.arguments as Map;
      final key = arguments['key'] as String;
      switch (call.method) {
        case 'write':
          stored[key] = arguments['value'] as String;
        case 'delete':
          stored.remove(key);
        case 'read':
          return stored[key];
      }
      return null;
    });
    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => {
        'idToken': 'id',
        'accessToken': accessToken,
        'refreshToken': 'refresh',
      },
    );
    addTearDown(() {
      messenger.setMockMethodCallHandler(_secureStorageChannel, null);
      messenger.setMockMethodCallHandler(_appAuthChannel, null);
    });

    // Premium for this user only, like the API.
    final config = ConfigNotifier(
      configService: ConfigService(
        client: MockClient(
          (request) async => http.Response(
            jsonEncode({
              'enableAuth': true,
              'enablePremiumLevels':
                  request.headers['Authorization'] == 'Bearer $accessToken',
            }),
            200,
          ),
        ),
        baseUrl: 'https://api.test',
      ),
    );
    addTearDown(config.dispose);
    await config.load();
    expect(config.state.config.enablePremiumLevels, isFalse);

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: config,
        child: MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          home: const Scaffold(body: LoginButton()),
        ),
      ),
    );
    await _pump(tester);

    await tester.tap(find.text(NA.t('login')));
    await _pump(tester);
    expect(config.state.config.enablePremiumLevels, isTrue);

    await tester.tap(find.text(NA.t('logout')));
    await _pump(tester);
    expect(config.state.config.enablePremiumLevels, isFalse);
    expect(find.text(NA.t('login')), findsOneWidget);
  });
}

/// The spinners never settle, so pump a fixed time.
Future<void> _pump(WidgetTester tester) async {
  for (var frame = 0; frame < 20; frame++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}
