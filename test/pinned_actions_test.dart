import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nalelu/widgets/suuji_exercise/age/age_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/load_roboto.dart';

final _exercises = <String, Future<Widget> Function()>{
  'counting': () async => CountingExercise(
        store: await CountStudyStore.load(),
        categories: CountCategory.values,
      ),
  'time': () async => const JikanExercise(),
  'age': () async => const AgeExercise(numberOfAgeExercises: 10),
};

void main() {
  setUpAll(loadRoboto);

  for (final MapEntry(key: name, value: open) in _exercises.entries) {
    for (final size in const [Size(320, 568), Size(402, 874)]) {
      testWidgets('$name keeps its buttons at the bottom, $size',
          (tester) async {
        SharedPreferences.setMockInitialValues({});
        tester.view.physicalSize = size;
        tester.view.devicePixelRatio = 1;
        addTearDown(tester.view.reset);
        await tester.pumpWidget(
          MaterialApp(
            theme: naleluLightTheme,
            localizationsDelegates: [
              MapLocalization.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            supportedLocales: const [Locale('en', 'US')],
            home: await open(),
          ),
        );
        // Some heroes animate forever, so pumpAndSettle would never return.
        Future<void> settle() async {
          for (var i = 0; i < 8; i++) {
            await tester.pump(const Duration(milliseconds: 100));
          }
        }

        await settle();
        final actions = find.byType(ExerciseActions);
        expect(tester.getRect(actions).bottom, size.height - 12);

        // The field being typed in shows between the top and the buttons.
        final input = find.byType(NUniversalTextInput).last;
        await tester.ensureVisible(input);
        await tester.pump();
        await tester.tap(input);
        const keyboard = 260.0;
        tester.view.viewInsets = const FakeViewPadding(bottom: keyboard);
        await settle();
        expect(
          tester.getRect(actions).bottom,
          size.height - keyboard - 12,
        );
        final field = tester.getRect(
          find.descendant(of: input, matching: find.byType(EditableText)),
        );
        expect(field.top, greaterThanOrEqualTo(0));
        expect(field.bottom, lessThanOrEqualTo(tester.getRect(actions).top));
        expect(tester.takeException(), isNull);

        tester.view.viewInsets = FakeViewPadding.zero;
        await settle();
        expect(tester.getRect(actions).bottom, size.height - 12);
      });
    }
  }
}
