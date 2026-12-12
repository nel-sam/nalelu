import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/N4.dart';
import 'package:nalelu/lang_data/N5.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('defaults to all N5 kanji selected and enables N5 only', () async {
    final store = await KanjiStudyStore.load();

    expect(store.enabledLevels, {KanjiLevel.n5});
    expect(store.selectedCountFor(KanjiLevel.n5), kanjiN5Bank.length);
    expect(store.selectedCountFor(KanjiLevel.n4), kanjiN4Bank.length);
  });

  test('persists level selection, per-kanji selection, and progress', () async {
    var store = await KanjiStudyStore.load();
    final n5Kanji = KanjiLevel.n5.bank.first.kanji;
    final n4Kanji = KanjiLevel.n4.bank.first.kanji;

    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n4});
    await store.setKanjiSelected(KanjiLevel.n5, n5Kanji, false);
    await store.recordCompletedPractice(KanjiLevel.n4, n4Kanji);
    await store.setEnabledLevels({KanjiLevel.n5});
    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n4});
    store.dispose();

    store = await KanjiStudyStore.load();
    expect(store.isSelected(KanjiLevel.n5, n5Kanji), isFalse);
    expect(store.isSelected(KanjiLevel.n4, n4Kanji), isTrue);
    expect(
      store.statusFor(KanjiLevel.n4, n4Kanji),
      KanjiProgressStatus.learning,
    );
    store.dispose();
  });

  test('every level has kanji to study', () async {
    final store = await KanjiStudyStore.load(premiumLevels: true);
    await store.setEnabledLevels(KanjiLevel.values.toSet());

    expect(store.enabledLevelsInOrder, KanjiLevel.values);
    for (final level in KanjiLevel.values) {
      expect(store.selectedCountFor(level), greaterThan(0), reason: level.label);
    }
    store.dispose();
  });

  test('premium levels are left out without premium, and come back with it',
      () async {
    var store = await KanjiStudyStore.load(premiumLevels: true);
    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n3});
    store.dispose();

    store = await KanjiStudyStore.load();
    expect(store.availableLevels, [KanjiLevel.n5, KanjiLevel.n4]);
    expect(store.enabledLevelsInOrder, [KanjiLevel.n5]);
    expect(store.selectedCount, kanjiN5Bank.length);
    expect(
      store.createSessionItems().map((item) => item.level).toSet(),
      {KanjiLevel.n5},
    );
    // Saving the levels without premium keeps N3 on for later.
    await store.setEnabledLevels({...store.enabledLevels, KanjiLevel.n4});
    store.dispose();

    store = await KanjiStudyStore.load(premiumLevels: true);
    expect(
      store.enabledLevelsInOrder,
      [KanjiLevel.n5, KanjiLevel.n4, KanjiLevel.n3],
    );
    store.dispose();
  });

  test('saves only the characters of a selection', () async {
    var store = await KanjiStudyStore.load();
    final removed = KanjiLevel.n1.bank.first.kanji;
    await store.setKanjiSelected(KanjiLevel.n1, removed, false);
    store.dispose();

    final preferences = await SharedPreferences.getInstance();
    final saved = jsonDecode(preferences.getString('kanjiN1')!) as List;
    expect(saved, everyElement(isA<String>()));

    store = await KanjiStudyStore.load();
    expect(store.isSelected(KanjiLevel.n1, removed), isFalse);
    expect(
      store.selectedCountFor(KanjiLevel.n1),
      KanjiLevel.n1.bank.length - 1,
    );
    store.dispose();
  });

  test('preserves an intentionally empty selection', () async {
    var store = await KanjiStudyStore.load();
    await store.setAllSelected(KanjiLevel.n5, false);
    store.dispose();

    store = await KanjiStudyStore.load();
    expect(store.selectedCountFor(KanjiLevel.n5), 0);
    expect(store.hasSelectedKanji, isFalse);
    store.dispose();
  });

  test('loads a selection saved by 1.2, before FuriText had boldText',
      () async {
    final saved = kanjiN5Bank.first.toJson();
    for (final phrase in saved['phraseAnswers'] as List) {
      for (final part in phrase['phraseParts'] as List) {
        (part as Map).remove('boldText');
      }
    }
    SharedPreferences.setMockInitialValues({
      'kanjiN5': jsonEncode([saved]),
    });

    final store = await KanjiStudyStore.load();
    expect(store.selectedCountFor(KanjiLevel.n5), 1);
    expect(
      store.isSelected(KanjiLevel.n5, kanjiN5Bank.first.kanji),
      isTrue,
    );
    store.dispose();
  });

  test('orders reviews from enabled levels before new kanji by level',
      () async {
    final store = await KanjiStudyStore.load();
    final n5Kanji = KanjiLevel.n5.bank.first.kanji;
    final n4Kanji = KanjiLevel.n4.bank.first.kanji;
    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n4});
    await store.recordCompletedPractice(KanjiLevel.n5, n5Kanji);
    await store.recordCompletedPractice(KanjiLevel.n4, n4Kanji);

    final items = store.createSessionItems();
    final newItems = items
        .where(
          (item) =>
              store.statusFor(item.level, item.kanji.kanji) ==
              KanjiProgressStatus.newKanji,
        )
        .toList();
    final firstNewIndex = items.indexWhere(
      (item) =>
          store.statusFor(item.level, item.kanji.kanji) ==
          KanjiProgressStatus.newKanji,
    );
    final lastReviewIndex = items.lastIndexWhere(
      (item) =>
          store.statusFor(item.level, item.kanji.kanji) !=
          KanjiProgressStatus.newKanji,
    );
    final firstN4NewIndex =
        newItems.indexWhere((item) => item.level == KanjiLevel.n4);
    final lastN5NewIndex =
        newItems.lastIndexWhere((item) => item.level == KanjiLevel.n5);

    expect(lastReviewIndex, lessThan(firstNewIndex));
    expect(lastN5NewIndex, lessThan(firstN4NewIndex));
    store.dispose();
  });

  test('marks kanji mastered after three completed practices', () async {
    final store = await KanjiStudyStore.load();
    final kanji = KanjiLevel.n5.bank.first.kanji;

    await store.recordCompletedPractice(KanjiLevel.n5, kanji);
    expect(
      store.statusFor(KanjiLevel.n5, kanji),
      KanjiProgressStatus.learning,
    );
    await store.recordCompletedPractice(KanjiLevel.n5, kanji);
    await store.recordCompletedPractice(KanjiLevel.n5, kanji);

    expect(
      store.statusFor(KanjiLevel.n5, kanji),
      KanjiProgressStatus.mastered,
    );
    store.dispose();
  });

  test('single-kanji sessions have a finite initial progress value', () {
    final notifier = ExerciseNavNotifier(
      exerciseType: ExerciseType.kanji,
      kanjiStudyItems: [
        KanjiStudyItem(
          level: KanjiLevel.n5,
          kanji: KanjiLevel.n5.bank.first,
        ),
      ],
    );

    expect(notifier.getProgressPercentage(), 0);
    expect(notifier.currentIndex, 0);
    expect(notifier.itemCount, 1);
    expect(notifier.isLast, isTrue);
    notifier.dispose();
  });
}
