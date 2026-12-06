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

  test('includes every verb and randomizes the new-account session', () async {
    final store = await DoushiStudyStore.load();
    final builder = DoushiSessionBuilder();
    final plan = builder.createPlan(
      store,
      random: Random(1),
    );
    final secondPlan = builder.createPlan(
      store,
      random: Random(2),
    );

    expect(plan.verbs, hasLength(doushiBank.length));
    expect(plan.verbs, hasLength(plan.matchingCount));
    expect(
      plan.verbs.map((verb) => verb.infinitive).toSet(),
      doushiBank.map((verb) => verb.infinitive).toSet(),
    );
    expect(
      plan.verbs.map((verb) => verb.infinitive),
      isNot(equals(doushiBank.map((verb) => verb.infinitive))),
    );
    expect(
      plan.verbs.map((verb) => verb.infinitive),
      isNot(equals(secondPlan.verbs.map((verb) => verb.infinitive))),
    );
    expect(
      plan.verbs.where((verb) => verb.verbEndingType == VerbEndingType.ru),
      hasLength(11),
    );
  });

  test('the choose-screen defaults match regular ku, gu, bu and mu verbs',
      () async {
    final store = await DoushiStudyStore.load();
    final plan = DoushiSessionBuilder().createPlan(
      store,
      filters: DoushiSessionFilters.chooseDefaults(),
      random: Random(1),
    );

    expect(plan.matchingCount, 28);
    expect(plan.verbs, hasLength(plan.matchingCount));
    expect(
      plan.verbs.every(
        (verb) =>
            !verb.isIrregular &&
            {
              VerbEndingType.ku,
              VerbEndingType.gu,
              VerbEndingType.bu,
              VerbEndingType.mu,
            }.contains(verb.verbEndingType),
      ),
      isTrue,
    );
  });

  test('type, ending and status filters intersect', () async {
    final store = await DoushiStudyStore.load();
    await store.markSeen('行く', seenAt: DateTime.utc(2024, 1, 1));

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
    await store.markSeen('食べる', seenAt: DateTime.utc(2024, 1, 1));
    await store.markSeen('飲む', seenAt: DateTime.utc(2024, 1, 2));
    await store.markSeen('行く', seenAt: DateTime.utc(2024, 1, 3));
    await store.markSeen('見る', seenAt: DateTime.utc(2024, 1, 4));
    for (var run = 0; run < 3; run++) {
      await store.recordCompletedPractice('見る');
    }

    final plan = DoushiSessionBuilder().createPlan(
      store,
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
        await store.recordCompletedPractice(name);
      }
    }

    final plan = DoushiSessionBuilder(bank: verbs).createPlan(
      store,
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
