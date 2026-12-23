import 'dart:async';
import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/auth/auth_service.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
const _appAuthChannel = MethodChannel('crossingthestreams.io/flutter_appauth');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  final stored = <String, String>{};
  final refreshTokensSent = <String?>[];

  /// Answers every refresh with [answer].
  void onRefresh(Future<Map<String, Object?>> Function() answer) =>
      messenger.setMockMethodCallHandler(_appAuthChannel, (call) {
        expect(call.method, 'token');
        refreshTokensSent.add((call.arguments as Map)['refreshToken']);
        return answer();
      });

  setUp(() {
    stored.clear();
    refreshTokensSent.clear();
    messenger.setMockMethodCallHandler(_secureStorageChannel, (call) async {
      final arguments = call.arguments as Map;
      final key = arguments['key'] as String;
      if (call.method == 'write') stored[key] = arguments['value'] as String;
      if (call.method == 'delete') stored.remove(key);
      return call.method == 'read' ? stored[key] : null;
    });
  });

  tearDown(() {
    messenger.setMockMethodCallHandler(_secureStorageChannel, null);
    messenger.setMockMethodCallHandler(_appAuthChannel, null);
  });

  final expired = _token(const Duration(hours: -1));
  final valid = _token(const Duration(hours: 1));

  void storeSession(String accessToken) => stored.addAll({
        'id_token': 'id',
        'access_token': accessToken,
        'refresh_token': 'refresh-1',
      });

  test('a valid access token is used as is', () async {
    storeSession(valid);

    expect(await AuthService().getAccessToken(), valid);
    expect(refreshTokensSent, isEmpty);
  });

  test('an expired access token is refreshed once for all callers', () async {
    storeSession(expired);
    onRefresh(() async => {'accessToken': valid, 'refreshToken': 'refresh-2'});

    expect(await AuthService().verifyAuth(), isTrue);
    expect(
      await Future.wait([
        AuthService().getAccessToken(),
        AuthService().getAccessToken(),
      ]),
      [valid, valid],
    );
    expect(refreshTokensSent, ['refresh-1']);
    expect(stored, {
      // Not part of this answer, so the old one stays.
      'id_token': 'id',
      'access_token': valid,
      'refresh_token': 'refresh-2',
    });
  });

  test('a refresh that fails, like offline, keeps the session', () async {
    storeSession(expired);
    onRefresh(() async => throw _refreshError('network'));

    expect(await AuthService().getAccessToken(), isNull);
    expect(await AuthService().verifyAuth(), isTrue);

    onRefresh(() async => {'accessToken': valid});
    expect(await AuthService().getAccessToken(), valid);
    expect(stored['refresh_token'], 'refresh-1');
  });

  test('a refresh token the server rejects ends the session', () async {
    storeSession(expired);
    onRefresh(() async => throw _refreshError('invalid_grant'));

    expect(await AuthService().getAccessToken(), isNull);
    expect(await AuthService().verifyAuth(), isFalse);
    expect(stored, isEmpty);
  });

  test('logging out during a refresh stays logged out', () async {
    storeSession(expired);
    onRefresh(() async {
      stored.clear();
      return {'accessToken': valid, 'refreshToken': 'refresh-2'};
    });

    expect(await AuthService().getAccessToken(), isNull);
    expect(stored, isEmpty);
  });

  test('a cancelled login returns null and stores nothing', () async {
    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => throw PlatformException(
        code: 'authorize_and_exchange_code_failed',
        details: {'user_did_cancel': 'true'},
      ),
    );

    expect(await AuthService().performOAuthLogin(), isNull);
    expect(stored, isEmpty);
  });

  test('a login without a refresh token fails', () async {
    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => {'idToken': 'id', 'accessToken': valid},
    );

    await expectLater(AuthService().performOAuthLogin(), throwsStateError);
  });

  group('discovery', () {
    const discovery = {
      'authorization_endpoint': 'https://entra.test/authorize',
      'token_endpoint': 'https://entra.test/token',
      'end_session_endpoint': 'https://entra.test/logout',
    };
    final signIns = <Map>[];

    setUp(() {
      signIns.clear();
      AuthService.debugConfiguration = null;
      messenger.setMockMethodCallHandler(_appAuthChannel, (call) async {
        signIns.add(call.arguments as Map);
        return {
          'accessToken': valid,
          'refreshToken': 'refresh',
          'idToken': 'id',
        };
      });
    });
    tearDown(() {
      AuthService.debugHttpClient = http.Client.new;
      AuthService.debugConfiguration = const AuthorizationServiceConfiguration(
        authorizationEndpoint: 'https://login.test/authorize',
        tokenEndpoint: 'https://login.test/token',
        endSessionEndpoint: 'https://login.test/logout',
      );
    });

    testWidgets('a network that hangs fails the login after 15 seconds',
        (tester) async {
      AuthService.debugHttpClient =
          () => MockClient((_) => Completer<http.Response>().future);

      Object? failure;
      AuthService().performOAuthLogin().catchError((Object error) {
        failure = error;
        return null;
      });
      await tester.pump(const Duration(seconds: 14));
      expect(failure, isNull);

      await tester.pump(const Duration(seconds: 2));
      expect(failure, isA<TimeoutException>());
      expect(signIns, isEmpty);
    });

    test('the endpoints are read once and given to the sign-in', () async {
      var fetches = 0;
      AuthService.debugHttpClient = () => MockClient((_) async {
            fetches++;
            return http.Response(jsonEncode(discovery), 200);
          });

      await AuthService().performOAuthLogin();
      await AuthService().performOAuthLogin();

      expect(fetches, 1);
      // After a logout Entra may still know the user: let them choose.
      expect(signIns.first['promptValues'], ['select_account']);
      expect(signIns.first['serviceConfiguration'], {
        'authorizationEndpoint': 'https://entra.test/authorize',
        'tokenEndpoint': 'https://entra.test/token',
        'endSessionEndpoint': 'https://entra.test/logout',
      });
    });

    test('a failed read is tried again next time', () async {
      var fetches = 0;
      AuthService.debugHttpClient = () => MockClient((_) async {
            fetches++;
            return fetches == 1
                ? http.Response('', 503)
                : http.Response(jsonEncode(discovery), 200);
          });

      await expectLater(
        AuthService().performOAuthLogin(),
        throwsA(isA<http.ClientException>()),
      );
      expect(await AuthService().performOAuthLogin(), isNotNull);
      expect(fetches, 2);
    });
  });

  test('there is no session without a refresh token', () async {
    stored['access_token'] = valid;

    expect(await AuthService().verifyAuth(), isFalse);
    expect(await AuthService().getAccessToken(), isNull);
  });
}

String _token(Duration expiresIn) {
  final expiry = DateTime.now().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  final payload = base64Url.encode(utf8.encode(jsonEncode({'exp': expiry})));
  return 'header.$payload.signature';
}

PlatformException _refreshError(String error) => PlatformException(
      code: 'token_failed',
      details: {'error': error},
    );
