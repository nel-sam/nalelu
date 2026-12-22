import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:nalelu/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/study_selector.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:nrs_flutter_lib/study/study_progress.dart'
    show ItemProgress, StudyResult;

enum DoushiProgressStatus { newVerb, learning, mastered }

class DoushiStudyStore extends ChangeNotifier {
  DoushiStudyStore._(this._preferences, this._book);

  static const _completionCountsKey = 'doushiCompletionCounts';
  static const _historyKey = 'doushiHistory';

  /// Verbs shown by older versions, which counted as being learned, and
  /// when they were last shown, which counts as their last practice.
  static const _seenVerbsKey = 'doushiSeenVerbs';
  static const _lastSeenAtKey = 'doushiLastSeenAt';

  final SharedPreferences _preferences;
  final StudyProgressBook _book;

  static Future<DoushiStudyStore> load() async {
    final preferences = await SharedPreferences.getInstance();
    return DoushiStudyStore._(
      preferences,
      StudyProgressBook(
        perfectCounts: StudyProgressBook.decodeCounts(
          preferences.getString(_completionCountsKey),
        ),
        legacyLearning:
            (preferences.getStringList(_seenVerbsKey) ?? const []).toSet(),
        legacyDates: StudyProgressBook.decodeDates(
          preferences.getString(_lastSeenAtKey),
        ),
        history: StudyProgressBook.decodeHistory(
          preferences.getString(_historyKey),
        ),
      ),
    );
  }

  ItemProgress progressOf(String infinitive) => _book.progressOf(infinitive);

  int completedPracticeCount(String infinitive) =>
      _book.perfectCount(infinitive);

  DoushiProgressStatus statusFor(String infinitive) =>
      switch (_book.statusFor(infinitive)) {
        StudyStatus.newItem => DoushiProgressStatus.newVerb,
        StudyStatus.learning => DoushiProgressStatus.learning,
        StudyStatus.mastered => DoushiProgressStatus.mastered,
      };

  /// Saves one practice of [infinitive] and returns its progress after it.
  Future<ItemProgress> recordResult(
    String infinitive,
    StudyResult result, {
    StudyMix? mix,
    DateTime? at,
  }) async {
    final next = progressOf(infinitive).record(
      result,
      at ?? DateTime.now(),
      rustiness: (mix ?? studyMixFor(StudyExercise.doushi)).rustiness,
    );
    final saved = _book.encodeWith(infinitive, next);
    if (!await _preferences.setString(_completionCountsKey, saved.counts) ||
        !await _preferences.setString(_historyKey, saved.history)) {
      throw Exception('Could not save Doushi progress.');
    }
    _book.put(infinitive, next);
    notifyListeners();
    return next;
  }

  /// One session from [items], given in bank order. Mixed by progress and
  /// capped at the mix's size, unless [explicit]: then every item comes, in
  /// rounds shaped like sessions.
  List<T> session<T>(
    List<T> items,
    String Function(T item) infinitiveOf, {
    StudyMix? mix,
    bool explicit = false,
    Random? random,
    DateTime? now,
  }) {
    final selector = StudySelector(
      mix: mix ?? studyMixFor(StudyExercise.doushi),
      random: random,
      now: now,
    );
    ItemProgress progress(T item) => progressOf(infinitiveOf(item));
    return explicit
        ? selector.explicit(items, progress)
        : selector.session(items, progress);
  }
}
