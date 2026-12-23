import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint, visibleForTesting;
import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:http/http.dart' as http;
import 'package:nalelu/services/auth/token_collection.dart';
import 'package:nalelu/services/auth/token_storage.dart';

class AuthService {
  final FlutterAppAuth appAuth = FlutterAppAuth();
  final clientId = '972db35b-f6ce-464c-a10d-ee59196f29f2';
  final redirectUrl = 'nalelu://auth/';
  final discoveryUrl =
      'https://nrsdevlangapp.ciamlogin.com/e338544a-d3eb-47c5-a834-6c82364c3822/v2.0/.well-known/openid-configuration';

  static const _scopes = [
    'openid',
    'profile',
    'email',
    'api://cb0e6c89-9f41-4246-961c-e3dc7e2a1580/access_as_user',
    'offline_access',
  ];

  /// Signs the user in through the browser. Null when the user cancels.
  ///
  /// Throws when Entra sends no access or refresh token: without a refresh
  /// token the session would end as soon as the access token expires.
  Future<TokenCollection?> performOAuthLogin() async {
    final configuration = await _serviceConfiguration();
    final AuthorizationTokenResponse result;
    try {
      result = await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          clientId,
          redirectUrl,
          serviceConfiguration: configuration,
          scopes: _scopes,
          // Logout only forgets the tokens on the phone: Entra won't send the
          // browser back to a nalelu:// address after its own logout. So on
          // Android, where Chrome keeps Entra's session, it would sign the last
          // user in again. The account picker lets the user choose, or use
          // another account. iOS keeps no session, so the picker never shows.
          promptValues: const ['select_account'],
          externalUserAgent:
              ExternalUserAgent.ephemeralAsWebAuthenticationSession,
        ),
      );
    } on FlutterAppAuthUserCancelledException {
      return null;
    }

    final accessToken = result.accessToken;
    final refreshToken = result.refreshToken;
    if (accessToken == null || refreshToken == null) {
      throw StateError('Entra sent no access or refresh token.');
    }

    return TokenCollection(
      idToken: result.idToken ?? '',
      accessToken: accessToken,
      refreshToken: refreshToken,
    );
  }

  /// Whether there is a session. A refresh token is enough: an expired access
  /// token is renewed when it's needed, see [getAccessToken].
  Future<bool> verifyAuth() async {
    try {
      final tokens = await TokenStorage().getStoredTokens();
      return tokens != null && tokens.refreshToken.isNotEmpty;
    } catch (e) {
      return false;
    }
  }

  /// An access token that is still valid, refreshed if the stored one expired.
  /// Null when logged out, or when the refresh fails.
  Future<String?> getAccessToken() async {
    try {
      final tokens = await TokenStorage().getStoredTokens();

      // Can't stay logged in without a refresh token
      if (tokens == null || tokens.refreshToken.isEmpty) return null;
      if (_isTokenValid(tokens.accessToken)) return tokens.accessToken;

      // Callers share one refresh: the plugin can't run two at once.
      final refresh = _refresh ??=
          _refreshTokens(tokens).whenComplete(() => _refresh = null);
      return await refresh.timeout(const Duration(seconds: 15));
    } catch (e) {
      debugPrint('Could not get an access token: ${e.runtimeType}');
      return null;
    }
  }

  static Future<String?>? _refresh;

  /// Entra's endpoints, read from [discoveryUrl] once per app run.
  static Future<AuthorizationServiceConfiguration>? _configuration;

  /// Lets tests skip the real discovery document.
  @visibleForTesting
  static set debugConfiguration(AuthorizationServiceConfiguration? value) =>
      _configuration = value == null ? null : Future.value(value);

  /// Makes the HTTP client that fetches the discovery document.
  @visibleForTesting
  static http.Client Function() debugHttpClient = http.Client.new;

  /// Read here, not by the plugin, so a network that hangs (like broken DNS)
  /// fails after 15 seconds. The plugin's own fetch can wait forever, and the
  /// login spinner with it.
  Future<AuthorizationServiceConfiguration> _serviceConfiguration() async {
    final cached = _configuration;
    if (cached != null) return cached;

    final fetch = _fetchConfiguration();
    _configuration = fetch; // Callers at the same time share one fetch.
    try {
      return await fetch;
    } catch (_) {
      _configuration = null; // Try again next time.
      rethrow;
    }
  }

  Future<AuthorizationServiceConfiguration> _fetchConfiguration() async {
    final client = debugHttpClient();
    try {
      final response = await client
          .get(Uri.parse(discoveryUrl))
          .timeout(const Duration(seconds: 15));
      if (response.statusCode != 200) {
        throw http.ClientException(
            'Discovery failed with ${response.statusCode}');
      }
      final json = jsonDecode(response.body) as Map<String, dynamic>;
      return AuthorizationServiceConfiguration(
        authorizationEndpoint: json['authorization_endpoint'] as String,
        tokenEndpoint: json['token_endpoint'] as String,
        endSessionEndpoint: json['end_session_endpoint'] as String?,
      );
    } finally {
      client.close();
    }
  }

  static final _sessionEnded = StreamController<void>.broadcast();

  /// Fires when the stored session is cleared from outside a logout: the
  /// server rejected the refresh token, or the API rejected the account.
  static Stream<void> get sessionEnded => _sessionEnded.stream;

  /// Clears the stored tokens and tells [sessionEnded] listeners.
  Future<void> forgetSession() async {
    await TokenStorage().clearTokens();
    _sessionEnded.add(null);
  }

  Future<String?> _refreshTokens(TokenCollection tokens) async {
    try {
      final result = await appAuth.token(TokenRequest(
        clientId,
        redirectUrl,
        serviceConfiguration: await _serviceConfiguration(),
        refreshToken: tokens.refreshToken,
        scopes: _scopes,
      ));
      final accessToken = result.accessToken;
      if (accessToken == null || !await _isStillCurrent(tokens)) return null;

      await TokenStorage().saveTokens(TokenCollection(
        idToken: result.idToken ?? tokens.idToken,
        accessToken: accessToken,
        refreshToken: result.refreshToken ?? tokens.refreshToken,
      ));
      return accessToken;
    } on FlutterAppAuthPlatformException catch (e) {
      // Only a refresh token the server rejects ends the session. Anything
      // else, like being offline, can work next time.
      if (e.platformErrorDetails.error ==
              FlutterAppAuthOAuthError.invalidGrant &&
          await _isStillCurrent(tokens)) {
        await forgetSession();
      }
      rethrow;
    }
  }

  /// False when the user logged out or in again during a refresh.
  Future<bool> _isStillCurrent(TokenCollection tokens) async {
    final stored = await TokenStorage().getStoredTokens();
    return stored?.refreshToken == tokens.refreshToken;
  }

  Map<String, dynamic> _decodeToken(String token) {
    final parts = token.split('.');
    if (parts.length != 3) return <String, dynamic>{};

    // Decode the payload (second part of JWT)
    final String payload = parts[1];

    // Add padding if needed
    final String normalized = payload.replaceAll('-', '+').replaceAll('_', '/');

    final int paddingNeeded = normalized.length % 4;
    final String padded = paddingNeeded == 0
        ? normalized
        : normalized + ('=' * (4 - paddingNeeded));

    final decoded = utf8.decode(base64.decode(padded));
    final Map<String, dynamic> json = jsonDecode(decoded);
    return json;
  }

  /// Decodes JWT and checks if it's expired
  /// Returns true if token is valid (not expired), false if expired or invalid
  bool _isTokenValid(String token) {
    try {
      final json = _decodeToken(token);

      // Get exp claim (expiration time in seconds since epoch)
      final int? exp = json['exp'] as int?;
      if (exp == null) return false;

      // Compare with current time
      final now = DateTime.now().toUtc().millisecondsSinceEpoch ~/ 1000;
      final isTokenValid = now < exp;
      return isTokenValid;
    } catch (e) {
      return false;
    }
  }
}
