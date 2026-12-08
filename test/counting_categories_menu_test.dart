import 'dart:convert';
import 'dart:io';

import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;
import 'package:flutter_test/flutter_test.dart';
import 'package:localization/localization.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_categories_menu.dart';
import 'package:nalelu/widgets/menus/counting_categories/counting_category_tile.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  // LocalJsonLocalization only finishes loading for the first widget test in
  // a file; MapLocalization keeps every test synchronous.
  setUpAll(() {
    MapLocalization.delegate.translations = {
      const Locale('en', 'US'): jsonDecode(
        File('lib/i18n/en_US.json').readAsStringSync(),
      ) as Map<String, dynamic>,
    };
  });

  setUp(() => SharedPreferences.setMockInitialValues({}));

  final total = CountCategory.values.length;

  Future<CountStudyStore> pumpMenu(
    WidgetTester tester, {
    Size size = const Size(390, 1400),
    double textScale = 1,
  }) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final store = await CountStudyStore.load();
    await tester.pumpWidget(
      MaterialApp(
        theme: naleluLightTheme,
        localizationsDelegates: [
          MapLocalization.delegate,
          GlobalWidgetsLocalizations.delegate,
        ],
        supportedLocales: const [Locale('en', 'US')],
        builder: (context, child) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: child!,
        ),
        home: CountingCategoriesMenu(store: store),
      ),
    );
    await tester.pumpAndSettle();
    return store;
  }

  Finder tile(CountCategory category) =>
      find.byKey(ValueKey('counting-category-${category.key}'));

  bool tileSelected(WidgetTester tester, CountCategory category) =>
      tester.widget<CountingCategoryTile>(tile(category)).selected;

  ButtonStyleButton startButton(WidgetTester tester) =>
      tester.widget<ButtonStyleButton>(
        find.ancestor(
          of: find.text('Start'),
          // FilledButton.icon is a private ButtonStyleButton subclass.
          matching: find.byWidgetPredicate((w) => w is ButtonStyleButton),
        ),
      );

  testWidgets('starts with every category selected', (tester) async {
    await pumpMenu(tester);

    expect(find.text('Counting'), findsOneWidget);
    expect(find.text('PRACTICE MIX'), findsOneWidget);
    expect(find.text('$total of $total categories'), findsOneWidget);
    expect(find.text('Categories'), findsOneWidget);
    for (final category in CountCategory.values) {
      expect(tileSelected(tester, category), isTrue, reason: category.key);
      expect(
        find.descendant(
            of: tile(category), matching: find.text(category.symbol)),
        findsOneWidget,
      );
    }
    expect(
      find.byKey(const ValueKey('counting-category-check')),
      findsNWidgets(total),
    );
  });

  testWidgets('tapping a tile changes the count on the card', (tester) async {
    final store = await pumpMenu(tester);

    await tester.tap(tile(CountCategory.books));
    await tester.pumpAndSettle();
    expect(tileSelected(tester, CountCategory.books), isFalse);
    expect(find.text('${total - 1} of $total categories'), findsOneWidget);
    expect(store.isSelected(CountCategory.books), isFalse);

    await tester.tap(tile(CountCategory.books));
    await tester.pumpAndSettle();
    expect(find.text('$total of $total categories'), findsOneWidget);
  });

  testWidgets('Clear turns Start off and Select all brings everything back',
      (tester) async {
    await pumpMenu(tester);
    final selectAll = find.widgetWithText(TextButton, 'Select all');
    final clear = find.widgetWithText(TextButton, 'Clear');
    expect(tester.widget<TextButton>(selectAll).onPressed, isNull);

    await tester.tap(clear);
    await tester.pumpAndSettle();
    expect(find.text('0 of $total categories'), findsOneWidget);
    expect(startButton(tester).enabled, isFalse);
    expect(tester.widget<TextButton>(clear).onPressed, isNull);
    expect(find.byKey(const ValueKey('counting-category-check')), findsNothing);

    await tester.tap(tile(CountCategory.people));
    await tester.pumpAndSettle();
    expect(startButton(tester).enabled, isTrue);

    await tester.tap(selectAll);
    await tester.pumpAndSettle();
    expect(find.text('$total of $total categories'), findsOneWidget);
  });

  testWidgets('shows New, Just started or the percent correct', (tester) async {
    SharedPreferences.setMockInitialValues({
      // 9 answers: just started. 10 answers, 8 correct: 80%.
      'countingCategoryResults': jsonEncode({
        'people': List.filled(9, 1),
        'books': [...List.filled(8, 1), 0, 0],
      }),
    });
    await pumpMenu(tester);

    String status(CountCategory category) =>
        tester.widget<CountingCategoryTile>(tile(category)).status;
    expect(status(CountCategory.people), 'Just started');
    expect(status(CountCategory.books), '80% correct');
    expect(status(CountCategory.slices), 'New');
    expect(find.text('80% correct'), findsOneWidget);
  });

  testWidgets('long names fit on a narrow screen with large text',
      (tester) async {
    await pumpMenu(tester, size: const Size(320, 2000), textScale: 1.3);

    expect(tester.takeException(), isNull);
    // Two columns, and each row's tiles share a height.
    final people = tester.getRect(tile(CountCategory.people));
    final smallAnimals = tester.getRect(tile(CountCategory.smallAnimals));
    expect(smallAnimals.left, greaterThan(people.right));
    expect(smallAnimals.height, people.height);
  });

  testWidgets('Start runs a session with only the selected categories',
      (tester) async {
    final store = await pumpMenu(tester);
    await store.setSelected({CountCategory.fishes, CountCategory.books});
    await tester.pumpAndSettle();

    await tester.tap(find.text('Start'));
    await tester.pumpAndSettle();

    final exercise =
        tester.widget<CountingExercise>(find.byType(CountingExercise));
    expect(
      exercise.categories,
      [CountCategory.fishes, CountCategory.books],
    );
  });
}
