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
import 'package:nalelu/widgets/coach/coach_intro.dart';
import 'package:nrs_flutter_lib/auth/n_account_service.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:provider/provider.dart';

import 'support/fixed_config_service.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
const _appAuthChannel = MethodChannel('crossingthestreams.io/flutter_appauth');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('hides the login suggestion when auth is disabled',
      (tester) async {
    final config = ConfigNotifier(configService: FixedConfigService());
    addTearDown(config.dispose);
    await config.load();
    var nextTapped = false;

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: config,
        child: MaterialApp(
          locale: const Locale('en', 'US'),
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          theme: naleluLightTheme,
          home: Scaffold(
            body: CoachIntro(onNext: () => nextTapped = true),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(config.state.config.enableAuth, isFalse);
    expect(find.text(NA.t('coach_intro_title')), findsOneWidget);
    expect(find.text(NA.t('coach_login_suggestion')), findsNothing);
    expect(find.byType(LoginButton), findsNothing);

    await tester.tap(find.text(NA.t('next')));
    expect(nextTapped, isTrue);
  });

  testWidgets('logging in from the button hides the login suggestion',
      (tester) async {
    // Tall: the test font draws every letter as a full square, so the intro
    // and the login suggestion wrap to far more lines than on a phone.
    tester.view.physicalSize = const Size(390, 2000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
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

    final config = ConfigNotifier(
      configService: ConfigService(
        client: MockClient(
          (_) async => http.Response(jsonEncode({'enableAuth': true}), 200),
        ),
        baseUrl: 'https://api.test',
      ),
    );
    addTearDown(config.dispose);
    await config.load();

    await tester.pumpWidget(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: config),
          ChangeNotifierProvider(
              create: (_) =>
                  NAuthNotifier(accountService: _noAccounts())..load()),
        ],
        child: MaterialApp(
          locale: const Locale('en', 'US'),
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          theme: naleluLightTheme,
          home: Scaffold(body: CoachIntro(onNext: () {})),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text(NA.t('coach_login_suggestion')), findsOneWidget);

    await tester.tap(find.text(NA.t('login')));
    await tester.pumpAndSettle();

    // CoachIntro hears the login that LoginButton made.
    expect(find.text(NA.t('coach_login_suggestion')), findsNothing);
  });
}

/// An API with accounts switched off, so /api/me is never really called.
NAccountService _noAccounts() => NAccountService(
      api: NApiClient(
        client: MockClient((_) async => http.Response('', 503)),
        baseUrl: 'https://api.test',
      ),
    );
