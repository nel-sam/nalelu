import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_exercise_session.dart';
import 'package:nalelu/state/suuji/count/count_generator.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  setUp(() => SharedPreferences.setMockInitialValues({}));

  test('every category makes questions with answers', () {
    for (final category in CountCategory.values) {
      for (var i = 0; i < 20; i++) {
        final question = CountGenerator.createExercise(category);
        expect(question.category, category);
        expect(question.correctAnswers, isNotEmpty, reason: category.key);
      }
    }
  });

  test('random questions only come from the given categories', () {
    const allowed = {CountCategory.books, CountCategory.generalThings};
    final seen = {
      for (var i = 0; i < 200; i++)
        CountGenerator.createRandomExercise(allowed).category,
    };
    // General things used to be unreachable; both should come up.
    expect(seen, allowed);
  });

  test('a session only asks about the selected categories', () async {
    final session = CountExerciseSession(
      itemCount: 12,
      categories: {CountCategory.fishes},
    );
    await session.initialize();
    for (var i = 0; i < 11; i++) {
      expect(session.activeState.category, CountCategory.fishes);
      session.setNext();
    }
    expect(session.activeState.category, CountCategory.fishes);
  });

  test('a session needs at least one category', () {
    expect(
      () => CountExerciseSession(itemCount: 12, categories: const []),
      throwsArgumentError,
    );
  });
}
