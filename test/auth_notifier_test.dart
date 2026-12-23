import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/services/auth/account_service.dart';
import 'package:nalelu/services/auth/auth_service.dart';
import 'package:nalelu/state/auth/auth_notifier.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
const _appAuthChannel = MethodChannel('crossingthestreams.io/flutter_appauth');

/// Answers getMe with [answer] instead of calling the API.
class _FakeAccountService extends AccountService {
  _FakeAccountService(this.answer);

  Future<Account?> Function() answer;

  @override
  Future<Account?> getMe() => answer();
}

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
      if (call.method == 'write') stored[key] = arguments['value'] as String;
      if (call.method == 'delete') stored.remove(key);
      return call.method == 'read' ? stored[key] : null;
    });
  });
  tearDown(() {
    messenger.setMockMethodCallHandler(_secureStorageChannel, null);
    messenger.setMockMethodCallHandler(_appAuthChannel, null);
  });

  void storeSession(String accessToken) => stored.addAll({
        'id_token': 'id',
        'access_token': accessToken,
        'refresh_token': 'refresh',
      });

  test('a stored session loads the account', () async {
    storeSession(_token(const Duration(hours: 1)));
    final auth = AuthNotifier(
      accountService: _FakeAccountService(
        () async => const Account(displayName: 'Ana', isPro: true),
      ),
    );
    addTearDown(auth.dispose);

    await auth.load();

    expect(auth.isLoggedIn, isTrue);
    expect(auth.account?.displayName, 'Ana');
    expect(auth.isPro, isTrue);
  });

  test('logging in loads the account', () async {
    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => {
        'idToken': 'id',
        'accessToken': _token(const Duration(hours: 1)),
        'refreshToken': 'refresh',
      },
    );
    final auth = AuthNotifier(
      accountService: _FakeAccountService(
        () async => const Account(displayName: 'Ana'),
      ),
    );
    addTearDown(auth.dispose);
    await auth.load();

    expect(await auth.login(), isTrue);

    expect(auth.isLoggedIn, isTrue);
    expect(auth.account?.displayName, 'Ana');
  });

  test('the API rejecting the session logs out', () async {
    storeSession(_token(const Duration(hours: 1)));
    final auth = AuthNotifier(
      accountService: _FakeAccountService(
        () async => throw const AccountUnauthorizedException(),
      ),
    );
    addTearDown(auth.dispose);

    await auth.load();
    await pumpEventQueue();

    expect(auth.isLoggedIn, isFalse);
    expect(stored, isEmpty);
  });

  test('being offline keeps the session', () async {
    storeSession(_token(const Duration(hours: 1)));
    final auth = AuthNotifier(
      accountService: _FakeAccountService(
        () async => throw Exception('offline'),
      ),
    );
    addTearDown(auth.dispose);

    await auth.load();

    expect(auth.isLoggedIn, isTrue);
    expect(auth.account, isNull);
  });

  test('logging out forgets the session without opening a browser', () async {
    storeSession(_token(const Duration(hours: 1)));
    final calls = <String>[];
    messenger.setMockMethodCallHandler(_appAuthChannel, (call) async {
      calls.add(call.method);
      return null;
    });
    final auth = AuthNotifier(
      accountService: _FakeAccountService(() async => null),
    );
    addTearDown(auth.dispose);
    await auth.load();

    await auth.logout();

    expect(calls, isEmpty);
    expect(auth.isLoggedIn, isFalse);
    expect(stored, isEmpty);
  });

  test('a refresh token the server rejects logs out everywhere', () async {
    storeSession(_token(const Duration(hours: -1)));
    final auth = AuthNotifier(
      accountService: _FakeAccountService(() async => null),
    );
    addTearDown(auth.dispose);
    await auth.load();
    expect(auth.isLoggedIn, isTrue);

    messenger.setMockMethodCallHandler(
      _appAuthChannel,
      (_) async => throw PlatformException(
        code: 'token_failed',
        details: {'error': 'invalid_grant'},
      ),
    );
    // Any caller, like the coach, asks for a token.
    expect(await AuthService().getAccessToken(), isNull);
    await pumpEventQueue();

    expect(auth.isLoggedIn, isFalse);
  });
}

String _token(Duration expiresIn) {
  final expiry = DateTime.now().add(expiresIn).millisecondsSinceEpoch ~/ 1000;
  final payload = base64Url.encode(utf8.encode(jsonEncode({'exp': expiry})));
  return 'header.$payload.signature';
}
