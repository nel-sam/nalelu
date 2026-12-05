import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

class DoushiStudyStore {
  DoushiStudyStore._({
    required SharedPreferences preferences,
    required Map<String, int> completedPractices,
  })  : _preferences = preferences,
        _completedPractices = completedPractices;

  static const _completionCountsKey = 'doushiCompletionCounts';

  final SharedPreferences _preferences;
  final Map<String, int> _completedPractices;

  static Future<DoushiStudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    return DoushiStudyStore._(
      preferences: preferences,
      completedPractices: _decodeCompletionCounts(
        preferences.getString(_completionCountsKey),
      ),
    );
  }

  int completedPracticeCount(String infinitive) =>
      _completedPractices[infinitive] ?? 0;

  Future<int> recordCompletedPractice(String infinitive) async {
    final nextCount = completedPracticeCount(infinitive) + 1;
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
      return MapEntry(key, value);
    });
  }
}
