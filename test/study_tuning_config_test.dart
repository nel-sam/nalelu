import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/config_service.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';

Map<String, dynamic> _mixJson({int size = 12}) => {
      'size': size,
      'learningShare': 0.5,
      'newShare': 0.3,
      'masteredShare': 0.2,
      'weights': {
        'base': 1,
        'perMiss': 2,
        'perDay': 0.25,
        'maxDays': 10,
        'neutralMisses': 1,
        'neutralDays': 4,
      },
      'order': {'bookends': true, 'newSpan': 0.5},
      'rustiness': {'imperfectInARow': 2, 'dropTo': 2},
    };

http.Response _ok(Map<String, dynamic> body) => http.Response(
      jsonEncode(body),
      200,
      headers: {'content-type': 'application/json; charset=utf-8'},
    );

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  // No one is logged in: secure storage holds no tokens.
  const storage = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  setUp(() => TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
      .setMockMethodCallHandler(storage, (_) async => null));
  tearDown(() => TestDefaultBinaryMessengerBinding
      .instance.defaultBinaryMessenger
      .setMockMethodCallHandler(storage, null));

  // The tuning is app-wide; every test starts from the local file.
  setUp(() => useStudyMix(null));
  tearDown(() => useStudyMix(null));

  Future<ConfigNotifier> load(MockClient client) async {
    final notifier = ConfigNotifier(
      configService: ConfigService(client: client, baseUrl: 'https://api.test'),
    );
    addTearDown(notifier.dispose);
    await notifier.load();
    return notifier;
  }

  StudyMix current() => studyMixFor(StudyExercise.doushi);

  test('sends the app identifier', () async {
    Uri? requested;
    await load(MockClient((request) async {
      requested = request.url;
      return _ok({'enableAuth': false});
    }));

    expect(requested?.path, '/api/config');
    expect(requested?.queryParameters, {'app': 'nalelu'});
  });

  test('uses valid tuning from the API for the next session', () async {
    final notifier = await load(MockClient(
      (_) async => _ok({'enableAuth': true, 'studyMix': _mixJson()}),
    ));

    expect(notifier.state.config.enableAuth, isTrue);
    expect(notifier.state.config.studyMix?.size, 12);
    expect(current().size, 12);
    expect(current().weights.perMiss, 2);
  });

  test('keeps the local tuning when the API sends none', () async {
    final notifier = await load(MockClient(
      (_) async => _ok({'enableAuth': true}),
    ));

    expect(notifier.state.config.enableAuth, isTrue);
    expect(notifier.state.config.studyMix, isNull);
    expect(current(), same(naleluStudyMix));
  });

  test('ignores invalid tuning without losing the rest of the config',
      () async {
    for (final studyMix in <Object>[
      _mixJson(size: 0),
      {..._mixJson()}..remove('weights'),
      'fast',
    ]) {
      final notifier = await load(MockClient(
        (_) async => _ok({'enableAuth': true, 'studyMix': studyMix}),
      ));

      expect(notifier.state.loadError, isNull, reason: '$studyMix');
      expect(notifier.state.config.enableAuth, isTrue, reason: '$studyMix');
      expect(current(), same(naleluStudyMix), reason: '$studyMix');
    }
  });

  test('goes back to the local tuning when the API is unreachable', () async {
    final responses = <Future<http.Response> Function()>[
      () async => _ok({'enableAuth': false, 'studyMix': _mixJson()}),
      () async => throw http.ClientException('offline'),
    ];
    final notifier = await load(MockClient((_) => responses.removeAt(0)()));
    expect(current().size, 12);

    await notifier.load();

    expect(notifier.state.isLoaded, isTrue);
    expect(notifier.state.loadError, contains('offline'));
    expect(current(), same(naleluStudyMix));
  });

  test('defaults while the request is still running', () {
    final notifier = ConfigNotifier(
      configService: ConfigService(
        client: MockClient((_) => Future.delayed(
              const Duration(days: 1),
              () => _ok({'enableAuth': true, 'studyMix': _mixJson()}),
            )),
        baseUrl: 'https://api.test',
      ),
    );
    addTearDown(notifier.dispose);
    // Not awaited: the app never waits for it either.
    notifier.load().ignore();

    expect(notifier.state.isLoaded, isFalse);
    expect(notifier.state.config.enableAuth, isFalse);
    expect(current(), same(naleluStudyMix));
  });
}
