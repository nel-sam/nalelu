import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/state/doushi/doushi_session_builder.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  setUp(() {
    SharedPreferences.setMockInitialValues({});
  });

  test("today's plan starts a new account on the first verbs, in bank order",
      () async {
    final store = await DoushiStudyStore.load();
    final plan = DoushiSessionBuilder().todaysPlan(store, random: Random(1));

    expect(
      plan.verbs.map((verb) => verb.infinitive),
      doushiBank.take(10).map((verb) => verb.infinitive),
    );
  });

  test("today's plan mixes learning, new and mastered verbs", () async {
    final store = await DoushiStudyStore.load();
    for (final verb in doushiBank.take(10)) {
      await store.recordResult(verb.infinitive, StudyResult.hinted);
    }
    for (final verb in doushiBank.skip(10).take(5)) {
      for (var run = 0; run < 3; run++) {
        await store.recordResult(verb.infinitive, StudyResult.perfect);
      }
    }

    final plan = DoushiSessionBuilder().todaysPlan(store, random: Random(1));
    int count(DoushiProgressStatus status) => plan.verbs
        .where((verb) => store.statusFor(verb.infinitive) == status)
        .length;

    expect(plan.verbs, hasLength(10));
    expect(count(DoushiProgressStatus.learning), 6);
    expect(count(DoushiProgressStatus.newVerb), 2);
    expect(count(DoushiProgressStatus.mastered), 2);
  });

  test('the choose-screen defaults match every verb', () async {
    final store = await DoushiStudyStore.load();
    final plan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters.chooseDefaults(),
      random: Random(1),
    );

    expect(plan.matchingCount, doushiBank.length);
    expect(plan.verbs, hasLength(plan.matchingCount));
    expect(
      plan.verbs.map((verb) => verb.infinitive).toSet(),
      doushiBank.map((verb) => verb.infinitive).toSet(),
    );
  });

  test('type, ending and status filters intersect', () async {
    final store = await DoushiStudyStore.load();
    await store.recordResult('行く', StudyResult.hinted);

    final irregularKuPlan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters(
        types: {DoushiVerbType.irregular},
        endings: {VerbEndingType.ku},
      ),
      random: Random(1),
    );
    final irregularRuPlan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters(
        types: {DoushiVerbType.irregular},
        endings: {VerbEndingType.ru},
      ),
      random: Random(1),
    );
    final newRegularKuPlan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters(
        types: {DoushiVerbType.regular},
        endings: {VerbEndingType.ku},
        status: DoushiStatusFilter.newVerbs,
      ),
      random: Random(1),
    );
    final reviewRegularKuPlan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters(
        types: {DoushiVerbType.regular},
        endings: {VerbEndingType.ku},
        status: DoushiStatusFilter.review,
      ),
      random: Random(1),
    );

    expect(irregularKuPlan.matchingCount, 0);
    expect(irregularRuPlan.matchingCount, 11);
    expect(
      irregularRuPlan.verbs.every(
        (verb) => verb.isIrregular && verb.verbEndingType == VerbEndingType.ru,
      ),
      isTrue,
    );
    expect(
      newRegularKuPlan.verbs.map((verb) => verb.infinitive),
      isNot(contains('行く')),
    );
    expect(
      reviewRegularKuPlan.verbs.map((verb) => verb.infinitive),
      contains('行く'),
    );
  });

  test('all-status sessions include verbs from every progress status',
      () async {
    final store = await DoushiStudyStore.load();
    for (final name in ['食べる', '飲む', '行く']) {
      await store.recordResult(name, StudyResult.hinted);
    }
    for (var run = 0; run < 3; run++) {
      await store.recordResult('見る', StudyResult.perfect);
    }

    // Filters choose verbs explicitly: every match comes, past the cap.
    final plan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters.chooseDefaults(),
      random: Random(1),
    );

    expect(plan.verbs, hasLength(doushiBank.length));
    expect(
      plan.verbs.map((verb) => verb.infinitive).toSet(),
      doushiBank.map((verb) => verb.infinitive).toSet(),
    );
  });

  test('keeps every verb in a small matching pool', () async {
    final store = await DoushiStudyStore.load();
    final verbs = [
      for (final name in ['会う', '見る', '書く', '来る'])
        doushiBank.firstWhere((verb) => verb.infinitive == name),
    ];
    for (final name in ['会う', '見る']) {
      for (var run = 0; run < 3; run++) {
        await store.recordResult(name, StudyResult.perfect);
      }
    }

    final plan = DoushiSessionBuilder(bank: verbs).createPlan(
      store,
      filters: DoushiSessionFilters.chooseDefaults(),
      random: Random(1),
    );

    expect(plan.matchingCount, 4);
    expect(plan.verbs, hasLength(4));
    expect(
      plan.verbs.map((verb) => verb.infinitive).toSet(),
      {'会う', '見る', '書く', '来る'},
    );
  });

  test('irregular verbs use the ru ending group', () {
    for (final verb in doushiBank) {
      expect(
        verb.isIrregular,
        verb.verbEndingType == VerbEndingType.ru,
        reason: verb.infinitive,
      );
    }
  });
}
