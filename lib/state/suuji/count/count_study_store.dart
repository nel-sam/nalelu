import 'package:flutter/foundation.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/sync/study_result_log.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// The counting categories the learner picked and how they do in each.
class CountStudyStore extends ChangeNotifier {
  CountStudyStore._({
    required SharedPreferences preferences,
    required Set<CountCategory> selected,
    required Map<CountCategory, List<bool>> results,
  })  : _preferences = preferences,
        _selected = selected,
        _results = results;

  /// How many of a category's latest answers count toward its percentage.
  static const recentAnswerCount = 50;

  /// Answers needed before a percentage is shown.
  static const minAnswersForPercent = 10;

  static const _selectedKey = 'countingSelectedCategories';

  /// The results, by [CountCategory.key].
  static const log = StudyResultLog(
    id: 'counting',
    resultsKey: 'countingCategoryResults',
    limit: recentAnswerCount,
  );

  final SharedPreferences _preferences;
  Set<CountCategory> _selected;
  final Map<CountCategory, List<bool>> _results;

  static Future<CountStudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    final savedSelection = preferences.getStringList(_selectedKey);
    return CountStudyStore._(
      preferences: preferences,
      // Everything is selected until the learner changes it.
      selected: savedSelection == null
          ? CountCategory.values.toSet()
          : savedSelection
              .map(CountCategory.fromKey)
              .whereType<CountCategory>()
              .toSet(),
      results: {
        for (final MapEntry(:key, :value) in log.read(preferences).entries)
          if (CountCategory.fromKey(key) case final category?) category: value,
      },
    );
  }

  /// The selected categories, in screen order.
  List<CountCategory> get selectedCategories =>
      CountCategory.values.where(_selected.contains).toList();

  bool isSelected(CountCategory category) => _selected.contains(category);

  Future<void> setSelected(Set<CountCategory> categories) async {
    _selected = Set.of(categories);
    notifyListeners();
    await _preferences.setStringList(
      _selectedKey,
      selectedCategories.map((category) => category.key).toList(),
    );
  }

  /// How many answers [category] has, up to [recentAnswerCount].
  int answerCount(CountCategory category) => _results[category]?.length ?? 0;

  /// Percent correct (0–100) over [category]'s recent answers, or null while
  /// it has fewer than [minAnswersForPercent].
  int? percentCorrect(CountCategory category) {
    final results = _results[category] ?? const <bool>[];
    if (results.length < minAnswersForPercent) return null;
    final correct = results.where((result) => result).length;
    return (correct * 100 / results.length).round();
  }

  /// Adds one answer to [category], keeping only the latest
  /// [recentAnswerCount].
  Future<void> recordResult(CountCategory category, StudyResult result) {
    final results = [...?_results[category], result.isPerfect];
    if (results.length > recentAnswerCount) {
      results.removeRange(0, results.length - recentAnswerCount);
    }
    _results[category] = results;
    notifyListeners();
    return log.add(
      {category.key: result},
      abilities: {category.key: category.ability.id},
    );
  }
}
