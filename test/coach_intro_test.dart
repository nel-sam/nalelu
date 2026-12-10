import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/config/config_notifier.dart';
import 'package:nalelu/widgets/auth/login_button.dart';
import 'package:nalelu/widgets/coach/coach_intro.dart';
import 'package:provider/provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('hides the login suggestion when auth is disabled',
      (tester) async {
    // Never loaded, so the config is the default one: auth disabled.
    final config = ConfigNotifier();
    addTearDown(config.dispose);
    var nextTapped = false;

    await tester.pumpWidget(
      ChangeNotifierProvider.value(
        value: config,
        child: MaterialApp(
          locale: const Locale('en', 'US'),
          localizationsDelegates: [
            LocalJsonLocalization.delegate,
            GlobalWidgetsLocalizations.delegate,
          ],
          supportedLocales: const [Locale('en', 'US')],
          theme: naleluLightTheme,
          home: Scaffold(
            body: CoachIntro(onNext: () => nextTapped = true),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(config.state.config.enableAuth, isFalse);
    expect(find.text(NA.t('coach_intro_title')), findsOneWidget);
    expect(find.text(NA.t('coach_login_suggestion')), findsNothing);
    expect(find.byType(LoginButton), findsNothing);

    await tester.tap(find.text(NA.t('next')));
    expect(nextTapped, isTrue);
  });
}
