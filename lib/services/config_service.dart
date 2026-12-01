import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nalelu/constants.dart';

class Config {
  const Config({this.enableAuth = false});

  factory Config.fromJson(Map<String, dynamic> json) {
    final enableAuth = json['enableAuth'];
    if (enableAuth is! bool) {
      throw const FormatException('"enableAuth" must be a boolean');
    }

    return Config(enableAuth: enableAuth);
  }

  final bool enableAuth;
}

class ConfigServiceException implements Exception {
  const ConfigServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ConfigService {
  ConfigService({http.Client? client, String? baseUrl})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? langCoachApiHost;

  final http.Client _client;
  final String _baseUrl;

  void dispose() {
    _client.close();
  }

  Future<Config> getConfig() async {
    final baseUri = Uri.parse(_baseUrl.endsWith('/') ? _baseUrl : '$_baseUrl/');
    final uri = baseUri.resolve('api/config');

    final http.Response response;
    try {
      response = await _client.get(
        uri,
        headers: const {'Accept': 'application/json'},
      ).timeout(const Duration(seconds: 15));
    } on TimeoutException {
      throw ConfigServiceException('GET $uri timed out');
    } on Exception catch (error) {
      throw ConfigServiceException('GET $uri failed: $error');
    }

    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw ConfigServiceException(
        'GET $uri failed with status ${response.statusCode}',
      );
    }

    final dynamic decoded;
    try {
      decoded = jsonDecode(utf8.decode(response.bodyBytes));
    } on FormatException catch (error) {
      throw ConfigServiceException('GET $uri returned invalid JSON: $error');
    }

    if (decoded is! Map<String, dynamic>) {
      throw ConfigServiceException('GET $uri expected a JSON object');
    }

    return Config.fromJson(decoded);
  }
}
