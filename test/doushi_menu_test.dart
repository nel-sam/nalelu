import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise_state_area.dart';
import 'package:nalelu/widgets/menus/doushi_menu.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  testWidgets('starts the exact first verb shown in the session preview',
      (tester) async {
    final store = await DoushiStudyStore.load();
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        home: DoushiMenu(store: store),
      ),
    );
    await tester.pumpAndSettle();

    final previewVerbs = doushiBank
        .map((verb) => verb.infinitive)
        .where((verb) => find.text(verb).evaluate().isNotEmpty)
        .toList();
    expect(previewVerbs, hasLength(6));
    previewVerbs.sort((left, right) {
      final leftPosition = tester.getTopLeft(find.text(left));
      final rightPosition = tester.getTopLeft(find.text(right));
      final rowOrder = leftPosition.dy.compareTo(rightPosition.dy);
      return rowOrder != 0
          ? rowOrder
          : leftPosition.dx.compareTo(rightPosition.dx);
    });

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    final exercise = tester.widget<DoushiExerciseStateArea>(
      find.byType(DoushiExerciseStateArea),
    );
    expect(exercise.state.doushi.infinitive, previewVerbs.first);
    await tester.pageBack();
    await tester.pumpAndSettle();
    // Backing out records nothing: the verb stays new.
    expect(store.statusFor(exercise.state.doushi.infinitive),
        DoushiProgressStatus.newVerb);
    expect(find.text('0 learning'), findsOneWidget);
  });
}
