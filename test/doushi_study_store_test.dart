import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test('persists completed practice counts by infinitive', () async {
    var store = await DoushiStudyStore.load();

    expect(store.completedPracticeCount('会う'), 0);
    expect(await store.recordCompletedPractice('会う'), 1);
    expect(await store.recordCompletedPractice('会う'), 2);

    store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount('会う'), 2);
    expect(store.completedPracticeCount('話す'), 0);
  });

  test('tracks seen verbs and caps perfect runs at three', () async {
    var store = await DoushiStudyStore.load();

    expect(store.statusFor('会う'), DoushiProgressStatus.newVerb);
    await store.markSeen('会う');
    expect(store.statusFor('会う'), DoushiProgressStatus.learning);

    expect(await store.recordCompletedPractice('会う'), 1);
    expect(await store.recordCompletedPractice('会う'), 2);
    expect(await store.recordCompletedPractice('会う'), 3);
    expect(await store.recordCompletedPractice('会う'), 3);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);

    store = await DoushiStudyStore.load();
    expect(store.completedPracticeCount('会う'), 3);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);
    expect(store.statusFor('話す'), DoushiProgressStatus.newVerb);
  });

  test('caps previously stored mastery and treats it as seen', () async {
    SharedPreferences.setMockInitialValues({
      'doushiCompletionCounts': '{"会う":5}',
    });

    final store = await DoushiStudyStore.load();

    expect(store.completedPracticeCount('会う'), 3);
    expect(store.statusFor('会う'), DoushiProgressStatus.mastered);
    expect(await store.recordCompletedPractice('会う'), 3);
  });

  test('rejects invalid saved completion counts', () async {
    SharedPreferences.setMockInitialValues({
      'doushiCompletionCounts': '{"会う":-1}',
    });

    await expectLater(DoushiStudyStore.load(), throwsFormatException);
  });
}
