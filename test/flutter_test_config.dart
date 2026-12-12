import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';

/// Runs around every test file in this folder.
///
/// Flutter decodes string assets over 50 KB in an isolate, which the fake clock
/// of `testWidgets` never waits for. The translation files are larger than
/// that, so widget tests must use [MapLocalization], filled here, instead of
/// [LocalJsonLocalization].
Future<void> testExecutable(FutureOr<void> Function() testMain) async {
  MapLocalization.delegate.translations = {
    for (final locale in const [Locale('en', 'US'), Locale('es', 'MX')])
      locale: jsonDecode(
        File('lib/i18n/$locale.json').readAsStringSync(),
      ) as Map<String, dynamic>,
  };

  await testMain();
}
