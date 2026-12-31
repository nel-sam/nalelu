import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_study_store.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'support/recording_sync.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  Future<void> record(
    CountStudyStore store,
    CountCategory category, {
    required int correct,
    required int incorrect,
  }) async {
    for (var i = 0; i < correct; i++) {
      await store.recordResult(category, StudyResult.perfect);
    }
    for (var i = 0; i < incorrect; i++) {
      await store.recordResult(category, StudyResult.corrected);
    }
  }

  test('selects every category until the learner changes it', () async {
    final store = await CountStudyStore.load();
    expect(store.selectedCategories, CountCategory.values);
  });

  test('remembers the selection, even an empty one', () async {
    final store = await CountStudyStore.load();
    await store.setSelected({CountCategory.books, CountCategory.people});
    // Kept in screen order, not the order given.
    expect(
      (await CountStudyStore.load()).selectedCategories,
      [CountCategory.people, CountCategory.books],
    );

    await store.setSelected({});
    expect((await CountStudyStore.load()).selectedCategories, isEmpty);
  });

  test('is new, then just started, then shows a percent from 10 answers',
      () async {
    final store = await CountStudyStore.load();
    expect(store.answerCount(CountCategory.books), 0);
    expect(store.percentCorrect(CountCategory.books), isNull);

    await record(store, CountCategory.books, correct: 6, incorrect: 3);
    expect(store.answerCount(CountCategory.books), 9);
    expect(store.percentCorrect(CountCategory.books), isNull);

    await store.recordResult(CountCategory.books, StudyResult.perfect);
    expect(store.percentCorrect(CountCategory.books), 70);
  });

  test('only the last 50 answers count', () async {
    final store = await CountStudyStore.load();
    await record(store, CountCategory.slices, correct: 0, incorrect: 50);
    await record(store, CountCategory.slices, correct: 25, incorrect: 0);

    expect(store.answerCount(CountCategory.slices), 50);
    expect(store.percentCorrect(CountCategory.slices), 50);
  });

  test('tracks categories apart and keeps results between loads', () async {
    final store = await CountStudyStore.load();
    await record(store, CountCategory.longThings, correct: 10, incorrect: 0);
    await record(store, CountCategory.people, correct: 0, incorrect: 10);

    final reloaded = await CountStudyStore.load();
    expect(reloaded.percentCorrect(CountCategory.longThings), 100);
    expect(reloaded.percentCorrect(CountCategory.people), 0);
    expect(reloaded.answerCount(CountCategory.books), 0);
  });

  test('each category tests its own counter', () async {
    final sync = RecordingSync.install();
    final store = await CountStudyStore.load();
    for (final category in CountCategory.values) {
      await store.recordResult(category, StudyResult.hinted);
    }
    expect([
      for (final event in sync.events) event.abilities
    ], [
      for (final category in CountCategory.values)
        {'counter_${category.key}': StudyResult.hinted},
    ]);
  });
}
