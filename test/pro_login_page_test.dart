import 'package:cupertino_ui/cupertino_ui.dart'
    show GlobalCupertinoLocalizations;
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/auth/pro_login_page.dart';
import 'package:nrs_flutter_lib/auth/n_auth_notifier.dart';
import 'package:nrs_flutter_lib/widgets/n_pro_login_page.dart';
import 'package:provider/provider.dart';

/// The Pro page must promise only what Pro adds: cloud backup and a Coach
/// that knows the user's history come with a free account.
void main() {
  for (final (locale, benefits) in const [
    (
      Locale('en', 'US'),
      [
        'Kanji levels N1 to N3',
        'Up to 20 Coach analyses a day',
        'No ads',
      ]
    ),
    (
      Locale('es', 'MX'),
      [
        'Niveles de kanji N1 a N3',
        'Hasta 20 análisis del Coach al día',
        'Sin anuncios',
      ]
    ),
  ]) {
    testWidgets('lists what Pro adds, $locale', (tester) async {
      await tester.pumpWidget(MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (_) => ConfigNotifier()),
          ChangeNotifierProvider(create: (_) => NAuthNotifier()),
        ],
        child: MaterialApp(
          locale: locale,
          localizationsDelegates: [
            MapLocalization.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US'), Locale('es', 'MX')],
          home: const ProLoginPage(),
        ),
      ));
      await tester.pump();

      final page = tester.widget<NProLoginPage>(find.byType(NProLoginPage));
      expect(page.benefits, benefits);
      for (final benefit in benefits) {
        expect(find.text(benefit), findsOneWidget);
      }
    });
  }
}
