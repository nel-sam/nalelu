import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';

void main() {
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
