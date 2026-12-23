import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/services/auth/token_collection.dart';
import 'package:nalelu/services/auth/token_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  final messenger =
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;

  // The keychain: on iOS it outlives the app.
  final keychain = <String, String>{};

  setUp(() {
    keychain
      ..clear()
      ..addAll({
        'id_token': 'old-id',
        'access_token': 'old-access',
        'refresh_token': 'old-refresh',
      });
    messenger.setMockMethodCallHandler(_secureStorageChannel, (call) async {
      final arguments = call.arguments as Map;
      final key = arguments['key'] as String;
      if (call.method == 'write') keychain[key] = arguments['value'] as String;
      if (call.method == 'delete') keychain.remove(key);
      return call.method == 'read' ? keychain[key] : null;
    });
  });

  tearDown(
      () => messenger.setMockMethodCallHandler(_secureStorageChannel, null));

  test('a fresh install drops the tokens of an earlier install', () async {
    // Deleting the app wiped SharedPreferences, so the flag is gone.
    SharedPreferences.setMockInitialValues({});

    await TokenStorage().clearIfReinstalled();

    expect(keychain, isEmpty);
    final preferences = await SharedPreferences.getInstance();
    expect(preferences.getBool(TokenStorage.installCheckedKey), isTrue);
  });

  test('later launches keep the session', () async {
    SharedPreferences.setMockInitialValues(
        {TokenStorage.installCheckedKey: true});

    await TokenStorage().clearIfReinstalled();

    expect(keychain['refresh_token'], 'old-refresh');
  });

  test('a login after the check survives the next launch', () async {
    SharedPreferences.setMockInitialValues({});
    final storage = TokenStorage();

    await storage.clearIfReinstalled();
    await storage.saveTokens(TokenCollection(
      idToken: 'id',
      accessToken: 'access',
      refreshToken: 'refresh',
    ));
    await storage.clearIfReinstalled();

    expect((await storage.getStoredTokens())?.refreshToken, 'refresh');
  });
}
