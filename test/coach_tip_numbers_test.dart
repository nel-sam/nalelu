import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/coach_tip_numbers.dart';
import 'package:nalelu/widgets/shared/na_coach_tip_sheet.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  // LocalJsonLocalization only finishes loading for the first widget test in
  // a file; MapLocalization keeps every test synchronous.
  setUpAll(() {
    MapLocalization.delegate.translations = {
      const Locale('en', 'US'): jsonDecode(
        File('lib/i18n/en_US.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    };
  });

  Future<void> openTip(WidgetTester tester, CoachTipNumbers numbers) async {
    await tester.pumpWidget(
      MaterialApp(
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: Builder(
          builder: (context) => Scaffold(
            body: TextButton(
              onPressed: () => showNaCoachTipSheet(
                context: context,
                title: 'Title',
                description: 'Description',
                numbers: numbers,
              ),
              child: const Text('open'),
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.text('open'));
    await tester.pumpAndSettle();
  }

  testWidgets('Sino tips show the Sino heading and いち, に, さん', (tester) async {
    await openTip(tester, CoachTipNumbers.sino);

    expect(find.text('SINO NUMBERS'), findsOneWidget);
    for (final reading in ['いち', 'に', 'さん']) {
      expect(find.text(reading), findsOneWidget);
    }
  });

  testWidgets('native tips show the native heading and ひとつ, ふたつ, みっつ',
      (tester) async {
    await openTip(tester, CoachTipNumbers.native);

    expect(find.text('NATIVE NUMBERS'), findsOneWidget);
    expect(find.text('SINO NUMBERS'), findsNothing);
    for (final reading in ['ひとつ', 'ふたつ', 'みっつ']) {
      expect(find.text(reading), findsOneWidget);
    }
  });
}
