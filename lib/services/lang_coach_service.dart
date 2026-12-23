import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nalelu/services/coach_result.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';

class LangCoachException implements Exception {
  final String message;
  final int? statusCode;
  LangCoachException(this.message, {this.statusCode});

  @override
  String toString() => statusCode == null ? message : '$message ($statusCode)';
}

class LangCoachService {
  LangCoachService({http.Client? client, String? baseUrl})
      : _api = NApiClient(client: client, baseUrl: baseUrl);

  final NApiClient _api;

  void dispose() {
    _api.close();
  }

  // TODO: change this to just get a list of tested-abilities to include
  // in the questions
  Future getQuestions({String lang = 'jp'}) async {
    // final uri = Uri.parse('$baseUrl/api/questions/$lang');
    // final decoded =
    //     await _send(() async => client.get(uri, headers: await _getHeaders()));

    // if (decoded is! List) {
    //   throw LangCoachException('GET $uri: expected a JSON array');
    // }

    // return decoded
    //     .map((item) => CoachQuestion.fromJson(item as Map<String, dynamic>))
    //     .toList();
  }

  /// Sends the user's answers and returns the coach's written feedback.
  /// [nativeLanguage] is the language the feedback should be written in,
  /// e.g. 'EN' or 'ES'. Results generation can take a while, so this uses a
  /// longer timeout.
  Future<CoachFeedback> postResults(
    List<CoachAnswer> answers, {
    required String nativeLanguage,
    String targetLanguage = 'JP',
  }) async {
    const path = 'api/coach/analyze';
    final body = {
      'App': 'nalelu',
      'TargetLanguage': targetLanguage,
      'NativeLanguage': nativeLanguage,
      'Results': answers.map((a) => a.toJson()).toList(),
    };

    final decoded = await _send(
      () => _api.post(path, body: body, timeout: const Duration(seconds: 60)),
    );

    if (decoded is! Map<String, dynamic>) {
      throw LangCoachException('POST $path: expected a JSON object');
    }

    return CoachFeedback.fromJson(decoded);
  }

  /// Runs [request] (which has its own timeout), checks for a 2xx status and
  /// decodes the UTF-8 JSON body. Every endpoint goes through here so
  /// connection errors and bad statuses surface as a single
  /// [LangCoachException].
  Future<dynamic> _send(Future<http.Response> Function() request) async {
    final http.Response response;
    try {
      response = await request();
    } catch (e) {
      // TODO: do not let this result in showing the user "LangCoachException: Could not ..."
      throw LangCoachException('Could not reach the server');
    }

    if (response.statusCode == 429) {
      throw LangCoachException('Rate limited', statusCode: response.statusCode);
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw LangCoachException('Request failed',
          statusCode: response.statusCode);
    }

    return jsonDecode(utf8.decode(response.bodyBytes));
  }
}
