import 'dart:convert';
import 'dart:io';

import 'package:flutter/rendering.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';

void main() {
  for (final (language, hint) in [
    ('en_US', 'Hint'),
    ('es_MX', 'Pista'),
  ]) {
    testWidgets('shows the whole Hint label on a narrow phone ($language)',
        (tester) async {
      final translations = jsonDecode(
        File('lib/i18n/$language.json').readAsStringSync(),
      ) as Map<String, dynamic>;
      const locale = Locale('en', 'US');
      MapLocalization.delegate.translations = {locale: translations};
      tester.view.physicalSize = const Size(320, 568);
      tester.view.devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      var hints = 0;

      await tester.pumpWidget(
        MaterialApp(
          theme: naleluLightTheme,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [locale],
          home: MediaQuery(
            data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
            child: Scaffold(
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: ExerciseActions(
                  onPrevious: null,
                  onHint: () => hints++,
                  onNext: () {},
                  nextLabel: translations['finish_session'] as String,
                ),
              ),
            ),
          ),
        ),
      );
      await tester.pumpAndSettle();

      expect(tester.takeException(), isNull);
      // One line, not wrapped or cut.
      final label = tester.renderObject<RenderParagraph>(find.text(hint));
      expect(label.size.width, label.getMaxIntrinsicWidth(double.infinity));
      await tester.tap(find.text(hint));
      expect(hints, 1);
    });
  }
}
