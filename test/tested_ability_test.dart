import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/particles/particle_patterns.dart';
import 'package:nalelu/lang_data/tested_ability.dart';
import 'package:nrs_flutter_lib/spotlight/state/n_spotlight_store.dart';
import 'package:nalelu/lang_data/particles/particle_course.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'support/recording_sync.dart';

void main() {
  final ids = {for (final ability in TestedAbility.values) ability.id};

  test('ids are unique and in the shape the API takes', () {
    expect(ids, hasLength(TestedAbility.values.length));
    // AbilityId in nrsdev-langapp-api.
    expect(ids, everyElement(matches(RegExp(r'^[a-z][a-z0-9_]{0,59}$'))));
  });

  test('every particle pattern tests its own ability', () {
    final tested = [
      for (final pattern in particlePatterns) pattern.testedAbility,
    ];
    expect(ids, containsAll(tested));
    expect(tested.toSet(), hasLength(particlePatterns.length));
  });

  test('a particle answer sends the ability of its pattern', () async {
    SharedPreferences.setMockInitialValues({});
    final sync = RecordingSync.install();
    final store = await NSpotlightStore.load();
    await store.record(particleCourse, {'CONTRAST': false});
    expect(sync.events.single.itemKey, 'CONTRAST');
    expect(sync.events.single.abilities, {
      'ha_ga_contrast': StudyResult.corrected,
    });
  });
}
