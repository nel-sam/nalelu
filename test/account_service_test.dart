import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/auth/account_service.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
  final stored = <String, String>{};

  setUp(() {
    stored.clear();
    messenger.setMockMethodCallHandler(_secureStorageChannel, (call) async {
      final arguments = call.arguments as Map;
      final key = arguments['key'] as String;
      return call.method == 'read' ? stored[key] : null;
    });
  });
  tearDown(
      () => messenger.setMockMethodCallHandler(_secureStorageChannel, null));

  final token = _token(const Duration(hours: 1));
  void logIn() => stored.addAll({
        'id_token': 'id',
        'access_token': token,
        'refresh_token': 'refresh',
      });

  AccountService service(http.Response Function(http.Request) answer) =>
      AccountService(
        client: MockClient((request) async => answer(request)),
        baseUrl: 'https://api.test',
      );

  test('reads the account with the access token', () async {
    logIn();
    late http.Request sent;
    final account = await service((request) {
      sent = request;
      return http.Response(
        jsonEncode({'displayName': 'Ana', 'email': 'a@b.c', 'isPro': true}),
        200,
      );
    }).getMe();

    expect(sent.url.toString(), 'https://api.test/api/me');
    expect(sent.headers['Authorization'], 'Bearer $token');
    expect(account?.displayName, 'Ana');
    expect(account?.isPro, isTrue);
  });

  test('logged out: no call, no account', () async {
    var calls = 0;
    final account = await service((_) {
      calls++;
      return http.Response('{}', 200);
    }).getMe();

    expect(account, isNull);
    expect(calls, 0);
  });

  test('a 401 says the API rejected the session', () async {
    logIn();
    await expectLater(
      service((_) => http.Response('', 401)).getMe(),
      throwsA(isA<AccountUnauthorizedException>()),
    );
  });

  test('accounts switched off on the API (503) is no account', () async {
    logIn();
    expect(await service((_) => http.Response('', 503)).getMe(), isNull);
  });
}

String _token(Duration expiresIn) {
  final expiry = DateTime.now().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  final payload = base64Url.encode(utf8.encode(jsonEncode({'exp': expiry})));
  return 'header.$payload.signature';
}
