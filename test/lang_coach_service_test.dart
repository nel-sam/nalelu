import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:nalelu/services/coach_result.dart';
import 'package:nalelu/services/lang_coach_service.dart';

// TODO: update to reflect new API changes

const _secureStorageChannel =
    MethodChannel('plugins.it_nomads.com/flutter_secure_storage');

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_secureStorageChannel, (_) async => null);
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_secureStorageChannel, null);
  });

  group('LangCoachService', () {
    test('postResults sends the expected body and parses feedback', () async {
      late Map<String, dynamic> sentBody;
      final client = MockClient((request) async {
        expect(request.method, 'POST');
        expect(request.url.path, '/api/coach/analyze');
        expect(request.headers['content-type'], startsWith('application/json'));
        sentBody = jsonDecode(request.body) as Map<String, dynamic>;
        return http.Response(
          jsonEncode({'feedback': 'Focus on は.'}),
          200,
          headers: {'content-type': 'application/json; charset=utf-8'},
        );
      });

      final service = LangCoachService(client: client, baseUrl: 'http://x');
      final feedback = await service.postResults(
        [
          const CoachAnswer(
            question: "What is 'hello' in Japanese?",
            correctAnswer: 'こんにちは',
            givenAnswer: 'こんにちわ',
          ),
        ],
        nativeLanguage: 'ES',
      );

      expect(
        feedback.feedback.map((part) => part.text),
        ['Focus ', 'on ', 'は.'],
      );
      expect(sentBody, {
        'App': 'nalelu',
        'TargetLanguage': 'JP',
        'NativeLanguage': 'ES',
        'Results': [
          {
            'Question': "What is 'hello' in Japanese?",
            'CorrectAnswer': 'こんにちは',
            'GivenAnswer': 'こんにちわ',
          }
        ]
      });
    });

    test('non-2xx status throws LangCoachException with status code', () async {
      final client = MockClient((_) async => http.Response('nope', 500));
      final service = LangCoachService(client: client, baseUrl: 'http://x');

      await expectLater(
        service.postResults(const [], nativeLanguage: 'ES'),
        throwsA(isA<LangCoachException>()
            .having((e) => e.statusCode, 'statusCode', 500)),
      );
    });
  });
}
