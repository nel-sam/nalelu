import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

/// Puts an access token in storage that expires after [expiresIn], along with
/// the refresh token needed to count as logged in.
String _storeTokens(Duration expiresIn) {
  final expiry = DateTime.now().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  final payload = base64Url.encode(utf8.encode(jsonEncode({'exp': expiry})));
  final accessToken = 'header.$payload.signature';
  final stored = {'access_token': accessToken, 'refresh_token': 'refresh'};
  _mockStorage((call) async {
    final key = (call.arguments as Map)['key'];
    if (call.method == 'delete') stored.remove(key);
    return call.method == 'read' ? stored[key] : null;
  });
  return accessToken;
}

void _mockStorage(Future<Object?>? Function(MethodCall call)? handler) =>
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_secureStorageChannel, handler);

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() => _mockStorage((_) async => null));
  tearDown(() => _mockStorage(null));

  group('ConfigService', () {
    test('returns typed config values from the endpoint', () async {
      final client = MockClient((request) async {
        expect(request.method, 'GET');
        expect(request.url.path, '/api/config');
        return http.Response(
          jsonEncode({
            'enableAuth': true,
            'anotherSetting': 'value',
          }),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });
      final notifier = ConfigNotifier(
        configService:
            ConfigService(client: client, baseUrl: 'https://api.test'),
      );
      addTearDown(notifier.dispose);

      await notifier.load();

      expect(notifier.state.config.enableAuth, isTrue);
      // Not sent by the API: premium stays off.
      expect(notifier.state.config.enablePremiumLevels, isFalse);
    });

    test('sends the stored access token only while it is valid', () async {
      final sent = <String?>[];
      final service = ConfigService(
        client: MockClient((request) async {
          sent.add(request.headers['Authorization']);
          return http.Response(jsonEncode({'enableAuth': true}), 200);
        }),
        baseUrl: 'https://api.test',
      );
      addTearDown(service.dispose);

      await service.getConfig();
      final accessToken = _storeTokens(const Duration(hours: 1));
      await service.getConfig();
      // Expired, and nothing here answers the refresh.
      _storeTokens(const Duration(hours: -1));
      await service.getConfig();

      expect(sent, [null, 'Bearer $accessToken', null]);
    });

    test('a reload picks up premium, and a failed one only drops premium',
        () async {
      final responses = [
        http.Response(jsonEncode({'enableAuth': true}), 200),
        http.Response(
          jsonEncode({'enableAuth': true, 'enablePremiumLevels': true}),
          200,
        ),
        http.Response('', 503),
      ];
      final notifier = ConfigNotifier(
        configService: ConfigService(
          client: MockClient((_) async => responses.removeAt(0)),
          baseUrl: 'https://api.test',
        ),
      );
      addTearDown(notifier.dispose);

      await notifier.load();
      expect(notifier.state.config.enablePremiumLevels, isFalse);

      await notifier.load();
      expect(notifier.state.config.enablePremiumLevels, isTrue);

      await notifier.load();
      expect(notifier.state.config.enablePremiumLevels, isFalse);
      expect(notifier.state.config.enableAuth, isTrue);
    });

    test('falls back when enableAuth has an invalid value', () async {
      final client = MockClient(
        (_) async => http.Response(jsonEncode({'enableAuth': 'true'}), 200),
      );
      final notifier = ConfigNotifier(
        configService:
            ConfigService(client: client, baseUrl: 'https://api.test'),
      );
      addTearDown(notifier.dispose);

      await notifier.load();

      expect(notifier.state.isLoaded, isTrue);
      expect(notifier.state.config.enableAuth, isFalse);
      expect(notifier.state.loadError, isNotNull);
    });

    test('falls back to disabled auth when the endpoint fails', () async {
      final client = MockClient((_) async => http.Response('', 503));
      final notifier = ConfigNotifier(
        configService:
            ConfigService(client: client, baseUrl: 'https://api.test'),
      );
      addTearDown(notifier.dispose);

      await notifier.load();

      expect(notifier.state.isLoaded, isTrue);
      expect(notifier.state.config.enableAuth, isFalse);
      expect(notifier.state.loadError, isNotNull);
    });
  });
}
