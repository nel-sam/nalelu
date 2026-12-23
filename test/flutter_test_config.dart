import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter_appauth/flutter_appauth.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nrs_flutter_lib/auth/n_api_client.dart';
import 'package:nrs_flutter_lib/auth/n_auth_service.dart';

/// Runs around every test file in this folder.
///
/// Flutter decodes string assets over 50 KB in an isolate, which the fake clock
/// of `testWidgets` never waits for. The translation files are larger than
/// that, so widget tests must use [MapLocalization], filled here, instead of
/// [LocalJsonLocalization].
///
/// The app's sign-in and API address are set as in main(), and Clerk's
/// endpoints are fixed, so no test fetches the real discovery document.
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  MapLocalization.delegate.translations = {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')])
      locale: jsonDecode(
        File('lib/i18n/$locale.json').readAsStringSync(),
      ) as Map<String, dynamic>,
  };

  NAuthService.config = naleluAuthConfig;
  NApiClient.defaultBaseUrl = langCoachApiHost;
  NAuthService.debugConfiguration = const AuthorizationServiceConfiguration(
    authorizationEndpoint: 'https://login.test/authorize',
    tokenEndpoint: 'https://login.test/token',
    endSessionEndpoint: 'https://login.test/logout',
  );

  await testMain();
}
