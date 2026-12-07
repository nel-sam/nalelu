import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/menus/numbers_menu.dart';
import 'package:nalelu/widgets/menu/square_menu_card.dart';
import 'package:provider/provider.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  Future<void> pumpLocalizedApp(WidgetTester tester, Widget home) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          LocalJsonLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context).copyWith(disableAnimations: true),
          child: child!,
        ),
        home: home,
      ),
    );
    await tester.pumpAndSettle();
  }

  testWidgets('opens a fixed ten-question exercise directly from Numbers',
      (tester) async {
    await pumpLocalizedApp(tester, const NumbersMenu());
    await tester.tap(find.byType(SquareMenuCard).first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.text('1 / 10'), findsOneWidget);
    expect(find.text('Write the time in hiragana'), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-progress-9')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-時')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-分')), findsOneWidget);
    expect(find.byKey(const ValueKey('jikan-field-秒')), findsOneWidget);

    final rootColumn = tester.widget<Column>(
      find
          .descendant(
            of: find.byType(SafeArea),
            matching: find.byType(Column),
          )
          .first,
    );
    expect(rootColumn.children.last, isA<AdCard>());

    final nav = Provider.of<ExerciseNavNotifier>(
      tester.element(find.byType(TextField).first),
      listen: false,
    );
    final state = nav.getActive();
    final fields = find.byType(TextField);

    await tester.enterText(fields.at(0), state.correctHours.first);
    await tester.pump();
    await tester.enterText(fields.at(1), state.correctMins.first);
    await tester.pump();
    await tester.enterText(fields.at(2), state.correctSecs.first);
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(ExerciseRewardSheet), findsOneWidget);
    expect(find.text('You wrote the time correctly!'), findsOneWidget);
    expect(state.completionHandled, isTrue);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump(const Duration(milliseconds: 100));
  });
}
