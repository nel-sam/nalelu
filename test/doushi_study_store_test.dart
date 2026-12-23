import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists perfect completions by infinitive', () async {
    var store = await DoushiStudyStore.load();

    expect(store.completedPracticeCount('会う'), 0);
    await store.recordResult('会う', StudyResult.perfect);
    await store.recordResult('会う', StudyResult.perfect);

    store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount('会う'), 2);
    expect(store.completedPracticeCount('話す'), 0);
  });

  test(
      'a verb stays new until it has a result, and masters after three '
      'perfect completions', () async {
    var store = await DoushiStudyStore.load();

    expect(store.statusFor('会う'), DoushiProgressStatus.newVerb);
    await store.recordResult('会う', StudyResult.hinted);
    expect(store.statusFor('会う'), DoushiProgressStatus.learning);
    expect(store.completedPracticeCount('会う'), 0);

    for (var i = 0; i < 4; i++) {
      await store.recordResult('会う', StudyResult.perfect);
    }
    expect(store.completedPracticeCount('会う'), 3);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);

    store = await DoushiStudyStore.load();
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);
    expect(store.statusFor('話す'), DoushiProgressStatus.newVerb);
  });

  test('two imperfect results in a row drop a mastered verb to 2 of 3',
      () async {
    final store = await DoushiStudyStore.load();
    for (var i = 0; i < 3; i++) {
      await store.recordResult('会う', StudyResult.perfect);
    }
    await store.recordResult('会う', StudyResult.corrected);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);
    await store.recordResult('会う', StudyResult.hinted);
    expect(store.completedPracticeCount('会う'), 2);
    expect(store.statusFor('会う'), DoushiProgressStatus.learning);
  });

  test('saves the last results and practice date', () async {
    final at = DateTime.utc(2026, 12, 1);
    await (await DoushiStudyStore.load())
        .recordResult('会う', StudyResult.corrected, at: at);

    final progress = (await DoushiStudyStore.load()).progressOf('会う');
    expect(progress.recentResults, [StudyResult.corrected]);
    expect(progress.lastPracticed, at);
  });

  test('notifies listeners when progress changes', () async {
    final store = await DoushiStudyStore.load();
    var notifications = 0;
    void onChanged() => notifications++;
    store.addListener(onChanged);

    await store.recordResult('会う', StudyResult.perfect);
    expect(notifications, 1);

    store.removeListener(onChanged);
  });

  test('loads progress saved by older versions', () async {
    final lastSeen = DateTime.utc(2024, 1, 2);
    SharedPreferences.setMockInitialValues({
      'doushiCompletionCounts': '{"会う":5,"話す":1}',
      'doushiSeenVerbs': ['見る'],
      'doushiLastSeenAt': jsonEncode({'見る': lastSeen.toIso8601String()}),
      'doushiNextReviewAt': '{}',
    });

    final store = await DoushiStudyStore.load();

    expect(store.completedPracticeCount('会う'), 3);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);
    expect(store.statusFor('話す'), DoushiProgressStatus.learning);
    expect(store.statusFor('見る'), DoushiProgressStatus.learning);
    expect(store.progressOf('見る').lastPracticed, lastSeen);
    expect(store.statusFor('書く'), DoushiProgressStatus.newVerb);
  });

  test('rejects invalid saved completion counts', () async {
    SharedPreferences.setMockInitialValues({
      'doushiCompletionCounts': '{"会う":-1}',
    });

    await expectLater(DoushiStudyStore.load(), throwsFormatException);
  });

  test('the sync reads and restores the same saved progress', () async {
    final preferences = await SharedPreferences.getInstance();
    final store = await DoushiStudyStore.load();
    await store.recordResult('会う', StudyResult.hinted);
    expect(DoushiStudyStore.book.read(preferences).items['会う']?.recentResults,
        [StudyResult.hinted]);

    await DoushiStudyStore.book.write(preferences, {
      '話す': ItemProgress.none.record(StudyResult.perfect, DateTime.utc(2026)),
    });
    final restored = await DoushiStudyStore.load();
    expect(restored.completedPracticeCount('話す'), 1);
    expect(restored.completedPracticeCount('会う'), 0);
  });
}
