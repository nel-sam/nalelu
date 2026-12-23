import 'dart:convert';

import 'package:flutter/foundation.dart' show debugPrint;
import 'package:flutter_appauth/flutter_appauth.dart';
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
    final AuthorizationTokenResponse result;
    try {
      result = await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          clientId,
          redirectUrl,
          discoveryUrl: discoveryUrl,
          scopes: _scopes,
          promptValues: [
            'login'
          ], // Breaks SSO. Entra ID defaults to proper SSO otherwise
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

  Future<EndSessionResponse> performLogout(String currentIdToken) async {
    try {
      final loginHint = _readStringClaim(currentIdToken, 'login_hint');

      final response = await appAuth.endSession(EndSessionRequest(
        idTokenHint: currentIdToken,
        discoveryUrl: discoveryUrl,
        postLogoutRedirectUrl: redirectUrl,
        additionalParameters:
            loginHint.isEmpty ? null : {'logout_hint': loginHint},
      ));

      await TokenStorage().clearTokens();
      return response;
    } on FlutterAppAuthUserCancelledException {
      // No need to do anything when the user cancels
    } catch (e) {
      rethrow;
    }

    return EndSessionResponse(null);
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

  Future<String?> _refreshTokens(TokenCollection tokens) async {
    try {
      final result = await appAuth.token(TokenRequest(
        clientId,
        redirectUrl,
        discoveryUrl: discoveryUrl,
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
        await TokenStorage().clearTokens();
      }
      rethrow;
    }
  }

  /// False when the user logged out or in again during a refresh.
  Future<bool> _isStillCurrent(TokenCollection tokens) async {
    final stored = await TokenStorage().getStoredTokens();
    return stored?.refreshToken == tokens.refreshToken;
  }

  String _readStringClaim(String token, String claimKey) {
    try {
      final json = _decodeToken(token);
      final claim = json[claimKey].toString();
      return claim;
    } catch (e) {
      rethrow;
    }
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
