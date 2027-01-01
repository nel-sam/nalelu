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
    await store.recordResult(n4Kanji, StudyResult.perfect);
    await store.setEnabledLevels({KanjiLevel.n5});
    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n4});
    store.dispose();

    store = await KanjiStudyStore.load();
    expect(store.isSelected(KanjiLevel.n5, n5Kanji), isFalse);
    expect(store.isSelected(KanjiLevel.n4, n4Kanji), isTrue);
    expect(
      store.statusFor(n4Kanji),
      KanjiProgressStatus.learning,
    );
    store.dispose();
  });

  test('every level has kanji to study', () async {
    final store = await KanjiStudyStore.load(premiumLevels: true);
    await store.setEnabledLevels(KanjiLevel.values.toSet());

    expect(store.enabledLevelsInOrder, KanjiLevel.values);
    for (final level in KanjiLevel.values) {
      expect(store.selectedCountFor(level), greaterThan(0),
          reason: level.label);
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

  test('the menu session mixes the selected kanji and caps them', () async {
    final store = await KanjiStudyStore.load();
    final bank = KanjiLevel.n5.bank;
    for (final kanji in bank.take(10)) {
      await store.recordResult(kanji.kanji, StudyResult.hinted);
    }
    for (final kanji in bank.skip(10).take(5)) {
      for (var run = 0; run < 3; run++) {
        await store.recordResult(kanji.kanji, StudyResult.perfect);
      }
    }

    final items = store.createSessionItems();
    int count(KanjiProgressStatus status) => items
        .where((item) => store.statusFor(item.kanji.kanji) == status)
        .length;

    expect(items, hasLength(10));
    expect(count(KanjiProgressStatus.learning), 6);
    expect(count(KanjiProgressStatus.newKanji), 2);
    expect(count(KanjiProgressStatus.mastered), 2);
    expect(
      store.statusFor(items.first.kanji.kanji),
      KanjiProgressStatus.mastered,
    );
    store.dispose();
  });

  test('new kanji come in level and bank order', () async {
    final store = await KanjiStudyStore.load();
    await store.setEnabledLevels({KanjiLevel.n5, KanjiLevel.n4});

    final items = store.createSessionItems(explicit: true);

    expect(items, hasLength(store.selectedCount));
    expect(
      items.map((item) => '${item.level.name}:${item.kanji.kanji}'),
      store.selectedItems
          .map((item) => '${item.level.name}:${item.kanji.kanji}'),
    );
    store.dispose();
  });

  test('a session from the Choose kanji screen includes every selected kanji',
      () async {
    final store = await KanjiStudyStore.load();
    await store.recordResult(
        KanjiLevel.n5.bank.first.kanji, StudyResult.hinted);

    final items = store.createSessionItems(explicit: true);

    expect(items, hasLength(store.selectedCount));
    expect(
      items.map((item) => item.kanji.kanji).toSet(),
      store.selectedItems.map((item) => item.kanji.kanji).toSet(),
    );
    store.dispose();
  });

  test('loads progress saved by older versions', () async {
    final kanji = KanjiLevel.n5.bank.first.kanji;
    SharedPreferences.setMockInitialValues({
      'kanjiCompletionCounts': jsonEncode({'n5:$kanji': 7}),
    });
    final store = await KanjiStudyStore.load();

    expect(store.completedPracticeCount(kanji), 3);
    expect(
      store.statusFor(kanji),
      KanjiProgressStatus.mastered,
    );
    store.dispose();
  });

  test('a kanji keeps its progress when its level changes', () async {
    // Saved while the kanji was in N3; it is in N5 now.
    final kanji = KanjiLevel.n5.bank.first.kanji;
    SharedPreferences.setMockInitialValues({
      'kanjiCompletionCounts': jsonEncode({'n3:$kanji': 2}),
      'kanjiHistory': jsonEncode({
        'n3:$kanji': {'at': '2026-12-01T00:00:00.000Z', 'r': 'pp'},
      }),
    });
    final store = await KanjiStudyStore.load();
    expect(store.completedPracticeCount(kanji), 2);

    await store.recordResult(kanji, StudyResult.perfect);
    expect(store.statusFor(kanji), KanjiProgressStatus.mastered);
    store.dispose();

    final preferences = await SharedPreferences.getInstance();
    final saved = preferences.getString('kanjiCompletionCounts') ?? '';
    expect(jsonDecode(saved), {kanji: 3});
  });

  // Progress is saved by kanji alone.
  test('every kanji is in one level only', () {
    final kanji = [
      for (final level in KanjiLevel.values)
        for (final item in level.bank) item.kanji,
    ];
    final seen = <String>{};
    expect(kanji.where((item) => !seen.add(item)), isEmpty);
  });

  test('marks kanji mastered after three completed practices', () async {
    final store = await KanjiStudyStore.load();
    final kanji = KanjiLevel.n5.bank.first.kanji;

    await store.recordResult(kanji, StudyResult.perfect);
    expect(
      store.statusFor(kanji),
      KanjiProgressStatus.learning,
    );
    await store.recordResult(kanji, StudyResult.perfect);
    await store.recordResult(kanji, StudyResult.perfect);

    expect(
      store.statusFor(kanji),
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

  test('the sync reads and restores the same saved progress', () async {
    final preferences = await SharedPreferences.getInstance();
    final kanji = KanjiLevel.n5.bank.first.kanji;
    final store = await KanjiStudyStore.load();
    await store.recordResult(kanji, StudyResult.hinted);
    expect(
      KanjiStudyStore.book.read(preferences).items[kanji]?.recentResults,
      [StudyResult.hinted],
    );

    await KanjiStudyStore.book.write(preferences, {
      kanji: ItemProgress.none.record(StudyResult.perfect, DateTime.utc(2026)),
    });
    final restored = await KanjiStudyStore.load();
    expect(restored.completedPracticeCount(kanji), 1);
  });

  test('buying Pro unlocks the premium levels without a reload', () async {
    final store = await KanjiStudyStore.load();
    expect(store.availableLevels.where((level) => level.isPremium), isEmpty);
    var notified = 0;
    store.addListener(() => notified++);

    store.setPremiumLevels(true);
    expect(store.availableLevels, KanjiLevel.values);
    expect(notified, 1);
    store.setPremiumLevels(true);
    expect(notified, 1);
  });
}
