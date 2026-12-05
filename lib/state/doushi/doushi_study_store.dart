import 'dart:convert';

import 'package:nalelu/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum DoushiProgressStatus { newVerb, learning, mastered }

class DoushiStudyStore {
  DoushiStudyStore._({
    required SharedPreferences preferences,
    required Map<String, int> completedPractices,
    required Set<String> seenVerbs,
  })  : _preferences = preferences,
        _completedPractices = completedPractices,
        _seenVerbs = seenVerbs;

  static const _completionCountsKey = 'doushiCompletionCounts';
  static const _seenVerbsKey = 'doushiSeenVerbs';

  final SharedPreferences _preferences;
  final Map<String, int> _completedPractices;
  final Set<String> _seenVerbs;

  static Future<DoushiStudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    final completedPractices = _decodeCompletionCounts(
      preferences.getString(_completionCountsKey),
    );
    final seenVerbs = {
      ...(preferences.getStringList(_seenVerbsKey) ?? const <String>[]),
      ...completedPractices.entries
          .where((entry) => entry.value > 0)
          .map((entry) => entry.key),
    };
    return DoushiStudyStore._(
      preferences: preferences,
      completedPractices: completedPractices,
      seenVerbs: seenVerbs,
    );
  }

  int completedPracticeCount(String infinitive) =>
      _completedPractices[infinitive] ?? 0;

  DoushiProgressStatus statusFor(String infinitive) {
    final count = completedPracticeCount(infinitive);
    if (count >= masteryThreshold) return DoushiProgressStatus.mastered;
    if (count > 0 || _seenVerbs.contains(infinitive)) {
      return DoushiProgressStatus.learning;
    }
    return DoushiProgressStatus.newVerb;
  }

  Future<void> markSeen(String infinitive) async {
    if (_seenVerbs.contains(infinitive)) return;

    final nextSeenVerbs = {..._seenVerbs, infinitive};
    final saved = await _preferences.setStringList(
      _seenVerbsKey,
      nextSeenVerbs.toList(),
    );
    if (!saved) {
      throw Exception('Could not save seen Doushi progress.');
    }

    _seenVerbs.add(infinitive);
  }

  Future<int> recordCompletedPractice(String infinitive) async {
    final currentCount = completedPracticeCount(infinitive);
    if (currentCount >= masteryThreshold) return masteryThreshold;

    final nextCount = currentCount + 1;
    final nextCounts = Map<String, int>.of(_completedPractices)
      ..[infinitive] = nextCount;
    final saved = await _preferences.setString(
      _completionCountsKey,
      jsonEncode(nextCounts),
    );
    if (!saved) {
      throw Exception('Could not save Doushi completion progress.');
    }

    _completedPractices[infinitive] = nextCount;
    return nextCount;
  }

  static Map<String, int> _decodeCompletionCounts(String? savedCounts) {
    if (savedCounts == null) return {};
    final decoded = jsonDecode(savedCounts);
    if (decoded is! Map<String, dynamic>) {
      throw const FormatException(
          'Doushi completion progress must be an object.');
    }

    return decoded.map((key, value) {
      if (value is! int || value < 0) {
        throw FormatException('Invalid completion count for "$key".');
      }
      return MapEntry(key, value > 3 ? 3 : value);
    });
  }
}
