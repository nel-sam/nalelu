import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('keeps the navigation above the ad at the bottom of the screen',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: const CountingExercise(numberOfCountingExercises: 9),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('1 / 10'), findsOneWidget);
    expect(find.byKey(const ValueKey('counting-progress-9')), findsOneWidget);
    expect(find.byType(AdCard), findsOneWidget);
    expect(find.text('Write the reading in hiragana'), findsOneWidget);
    expect(
      tester.getTopLeft(find.byType(AdCard)).dy,
      greaterThan(tester.getTopLeft(find.byType(NFooterMenu)).dy),
    );
  });
}
