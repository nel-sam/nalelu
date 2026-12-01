import 'dart:convert';

import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:nalelu/services/auth/token_collection.dart';
import 'package:nalelu/services/auth/token_storage.dart';

class AuthService {
  final FlutterAppAuth appAuth = FlutterAppAuth();
  final clientId = '972db35b-f6ce-464c-a10d-ee59196f29f2';
  final redirectUrl = 'nalelu://auth/';
  final discoveryUrl =
      'https://nrsdevlangapp.ciamlogin.com/e338544a-d3eb-47c5-a834-6c82364c3822/v2.0/.well-known/openid-configuration';

  Future<TokenCollection> performOAuthLogin() async {
    try {
      final result = await appAuth.authorizeAndExchangeCode(
        AuthorizationTokenRequest(
          clientId,
          redirectUrl,
          discoveryUrl: discoveryUrl,
          scopes: [
            'openid',
            'profile',
            'email',
            'api://cb0e6c89-9f41-4246-961c-e3dc7e2a1580/access_as_user',
            'offline_access',
          ],
          promptValues: [
            'login'
          ], // Breaks SSO. Entra ID defaults to proper SSO otherwise
          externalUserAgent:
              ExternalUserAgent.ephemeralAsWebAuthenticationSession,
        ),
      );

      return TokenCollection(
        idToken: result.idToken ?? '',
        accessToken: result.accessToken ?? '',
        refreshToken: result.refreshToken ?? '',
      );
    } on FlutterAppAuthUserCancelledException {
      // No need to do anything when the user cancels
    } catch (e) {
      rethrow;
    }

    return TokenCollection(idToken: '', accessToken: '', refreshToken: '');
  }

  Future<EndSessionResponse> performLogout(String currentIdToken) async {
    final response = await appAuth.endSession(EndSessionRequest(
      idTokenHint: currentIdToken,
      //discoveryUrl: discoveryUrl,
    ));

    // TODO: Fix logout. It is currently not properly handled and the
    // user remains logged in for some reason
    print(response); // TODO: remove

    await TokenStorage().clearTokens();

    return response;
  }

  Future<bool> verifyAuth() async {
    try {
      final tokens = await TokenStorage().getStoredTokens();

      if (tokens == null) {
        return false;
      }

      // Can't stay logged in without a valid refresh token
      if (tokens.refreshToken.isEmpty) {
        return false;
      }

      final isValid = _isTokenValid(tokens.accessToken);

      if (!isValid) {
        await performLogout(tokens.idToken);
      }

      return isValid;
    } catch (e) {
      return false;
    }
  }

  /// Decodes JWT and checks if it's expired
  /// Returns true if token is valid (not expired), false if expired or invalid
  bool _isTokenValid(String token) {
    try {
      final parts = token.split('.');
      if (parts.length != 3) return false;

      // Decode the payload (second part of JWT)
      final String payload = parts[1];

      // Add padding if needed
      final String normalized =
          payload.replaceAll('-', '+').replaceAll('_', '/');

      final int paddingNeeded = normalized.length % 4;
      final String padded = paddingNeeded == 0
          ? normalized
          : normalized + ('=' * (4 - paddingNeeded));

      final decoded = utf8.decode(base64.decode(padded));
      final Map<String, dynamic> json = jsonDecode(decoded);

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
