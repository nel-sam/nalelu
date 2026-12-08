import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/menu/wide_menu_card.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_categories_menu.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets(
      'Counting opens the categories, and Start a twelve-question session',
      (tester) async {
    SharedPreferences.setMockInitialValues({});
    await SharedPreferences.getInstance();

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: const NumbersMenu(),
      ),
    );
    await tester.pumpAndSettle();
    await tester.tap(find.byType(WideMenuCard));
    await tester.pumpAndSettle();

    expect(find.byType(CountingCategoriesMenu), findsOneWidget);
    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    expect(find.text('1 / 12'), findsOneWidget);
    expect(find.text('1 / 10'), findsNothing);
  });
}
