import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nalelu/constants.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';

class Config {
  const Config({
    this.enableAuth = true,
    this.enablePremiumLevels = false,
    this.studyMix,
    this.minSupportedVersion,
  });

  factory Config.fromJson(Map<String, dynamic> json) {
    final enableAuth = json['enableAuth'];
    if (enableAuth is! bool) {
      throw const FormatException('"enableAuth" must be a boolean');
    }

    return Config(
      enableAuth: enableAuth,
      // Off unless the API says so, including while it doesn't send it yet.
      enablePremiumLevels: json['enablePremiumLevels'] == true,
      studyMix: _studyMixFrom(json['studyMix']),
      minSupportedVersion: switch (json['minSupportedVersion']) {
        final String version => version,
        _ => null,
      },
    );
  }

  /// On unless the API turns accounts off: an API that is down or slow must
  /// not hide the login and Settings.
  final bool enableAuth;

  /// Whether this user can study the premium kanji levels.
  final bool enablePremiumLevels;

  /// This app's study tuning, or null to keep the local tuning file's.
  final StudyMix? studyMix;

  /// Older versions are asked to update. Null, or not a version: none are.
  final String? minSupportedVersion;
}

/// Bad tuning is dropped on its own, so it never costs the rest of the
/// config, such as enableAuth.
StudyMix? _studyMixFrom(Object? json) {
  if (json == null) return null;
  final mix = StudyMix.tryParse(json);
  if (mix == null) debugPrint('Ignoring invalid studyMix from config: $json');
  return mix;
}

class ConfigServiceException implements Exception {
  const ConfigServiceException(this.message);

  final String message;

  @override
  String toString() => message;
}

class ConfigService {
  ConfigService({http.Client? client, String? baseUrl})
      : _api = NApiClient(client: client, baseUrl: baseUrl);

  final NApiClient _api;

  void dispose() {
    _api.close();
  }

  /// Sends the access token when the user is logged in, so the API can return
  /// that user's config.
  Future<Config> getConfig() async {
    // The app's name gets its study tuning; without it the API sends the
    // config released apps know.
    const query = {'app': configAppId};
    final uri = _api.uri('api/config', query);

    final http.Response response;
    try {
      response = await _api.get('api/config', queryParameters: query);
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
