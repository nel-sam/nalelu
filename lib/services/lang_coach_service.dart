import 'dart:convert';

import 'package:http/http.dart' as Http;
import 'package:nalelu/constants.dart';
import 'package:nalelu/services/auth/token_storage.dart';
import 'package:nalelu/services/coach_result.dart';

class LangCoachException implements Exception {
  final String message;
  final int? statusCode;
  LangCoachException(this.message, {this.statusCode});

  @override
  String toString() => statusCode == null ? message : '$message ($statusCode)';
}

class LangCoachService {
  final Http.Client client;
  final String baseUrl;

  LangCoachService({Http.Client? client, String? baseUrl})
      : client = client ?? Http.Client(),
        baseUrl = baseUrl ?? langCoachApiHost;

  void dispose() {
    client.close();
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
    final uri = Uri.parse('$baseUrl/api/results');
    final body = jsonEncode({
      'TargetLanguage': targetLanguage,
      'NativeLanguage': nativeLanguage,
      'Results': answers.map((a) => a.toJson()).toList(),
    });

    final decoded = await _send(
      () async => client.post(uri, headers: await _getHeaders(), body: body),
      timeout: const Duration(seconds: 60),
    );

    if (decoded is! Map<String, dynamic>) {
      throw LangCoachException('POST $uri: expected a JSON object');
    }

    return CoachFeedback.fromJson(decoded);
  }

  static Future<Map<String, String>> _getHeaders() async {
    final tokenStorage = TokenStorage();
    final tokens = await tokenStorage.getStoredTokens();

    final headers = {
      'Accept': 'application/json',
      'Content-Type': 'application/json',
    };

    if (tokens != null && tokens.accessToken.isNotEmpty) {
      headers['Authorization'] = 'Bearer ${tokens.accessToken}';
    }

    return headers;
  }

  /// Runs [request], enforces a timeout, checks for a 2xx status and decodes
  /// the UTF-8 JSON body. Every endpoint goes through here so connection
  /// errors and bad statuses surface as a single [LangCoachException].
  Future<dynamic> _send(
    Future<Http.Response> Function() request, {
    Duration timeout = const Duration(seconds: 60),
  }) async {
    final Http.Response response;
    try {
      response = await request().timeout(timeout);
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
