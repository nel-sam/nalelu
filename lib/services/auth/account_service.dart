import 'dart:async';
import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:nalelu/constants.dart';
import 'package:nalelu/services/auth/auth_service.dart';

/// The logged-in user as the API knows them.
class Account {
  const Account({this.displayName, this.email, this.isPro = false});

  final String? displayName;
  final String? email;

  /// Set by the API from RevenueCat. The API checks it again on every call,
  /// so this is only for showing the right buttons.
  final bool isPro;

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        displayName: json['displayName'] as String?,
        email: json['email'] as String?,
        isPro: json['isPro'] == true,
      );
}

/// The API rejected the access token (401): the session is no good there.
class AccountUnauthorizedException implements Exception {
  const AccountUnauthorizedException();
}

/// GET /api/me. The first call also creates the user row on the API.
class AccountService {
  AccountService(
      {http.Client? client, String? baseUrl, AuthService? authService})
      : _client = client ?? http.Client(),
        _baseUrl = baseUrl ?? langCoachApiHost,
        _authService = authService ?? AuthService();

  final http.Client _client;
  final String _baseUrl;
  final AuthService _authService;

  /// Null when there is no access token, or when accounts are switched off on
  /// the API (503). Throws [AccountUnauthorizedException] on 401, and other
  /// exceptions when the API can't be reached.
  Future<Account?> getMe() async {
    final accessToken = await _authService.getAccessToken();
    if (accessToken == null) return null;

    final baseUri = Uri.parse(_baseUrl.endsWith('/') ? _baseUrl : '$_baseUrl/');
    final response = await _client.get(
      baseUri.resolve('api/me'),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $accessToken',
      },
    ).timeout(const Duration(seconds: 15));

    switch (response.statusCode) {
      case 200:
        final json = jsonDecode(utf8.decode(response.bodyBytes));
        if (json is! Map<String, dynamic>) {
          throw const FormatException('/api/me did not return an object');
        }
        return Account.fromJson(json);
      case 401:
        throw const AccountUnauthorizedException();
      case 503:
        return null;
      default:
        throw http.ClientException(
            '/api/me failed with ${response.statusCode}');
    }
  }
}
