import 'dart:convert';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:nalelu/state/study/study_tuning.dart';
import 'package:nrs_flutter_lib/study/study_mix.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/study_selector.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync.dart';
import 'package:nrs_flutter_lib/study/sync/study_book.dart';
import 'package:shared_preferences/shared_preferences.dart';

export 'package:nrs_flutter_lib/study/study_progress.dart'
    show ItemProgress, StudyResult;

enum KanjiProgressStatus { newKanji, learning, mastered }

class KanjiStudyStore extends ChangeNotifier {
  KanjiStudyStore._({
    required SharedPreferences preferences,
    required Set<KanjiLevel> enabledLevels,
    required Map<KanjiLevel, Set<String>> selectedKanji,
    required StudyProgressBook progress,
    required Set<KanjiLevel> expandedLevels,
    required this.hasSavedExpandedLevels,
    required bool premiumLevels,
  })  : _premiumLevels = premiumLevels,
        _preferences = preferences,
        _enabledLevels = enabledLevels,
        _selectedKanji = selectedKanji,
        _progress = progress,
        _expandedLevels = expandedLevels;

  static const _enabledLevelsKey = 'kanjiEnabledLevels';
  static const _expandedLevelsKey = 'kanjiExpandedLevels';

  /// Where the progress is saved, and its name on the API. Items are keyed
  /// by kanji alone, so a kanji keeps its progress when its level changes.
  /// That needs every kanji to be in one level only.
  static final book = StudyBook(
    id: 'kanji',
    countsKey: 'kanjiCompletionCounts',
    historyKey: 'kanjiHistory',
    rustiness: () => studyMixFor(StudyExercise.kanji).rustiness,
    currentKeyOf: _withoutLevel,
  );

  /// Older versions saved `n5:月`. Careful: keep this, because those keys stay
  /// on phones and on the API. The API's HistoryInsightService does the same.
  static String _withoutLevel(String savedKey) =>
      savedKey.replaceFirst(_levelPrefix, '');

  static final _levelPrefix = RegExp(r'^n[1-5]:');

  final SharedPreferences _preferences;
  final Set<KanjiLevel> _enabledLevels;
  final Map<KanjiLevel, Set<String>> _selectedKanji;
  final StudyProgressBook _progress;
  final Set<KanjiLevel> _expandedLevels;

  bool hasSavedExpandedLevels;

  bool _premiumLevels;

  /// The levels this user can study.
  List<KanjiLevel> get availableLevels => [
        for (final level in KanjiLevel.values)
          if (_premiumLevels || !level.isPremium) level,
      ];

  /// Unlocks or locks the premium levels, e.g. once Pro is bought.
  void setPremiumLevels(bool value) {
    if (value == _premiumLevels) return;
    _premiumLevels = value;
    notifyListeners();
  }

  static Future<KanjiStudyStore> load({bool premiumLevels = false}) async {
    final preferences = await SharedPreferences.getInstance();
    final savedEnabledLevels = preferences.getStringList(_enabledLevelsKey);
    final enabledLevels = savedEnabledLevels == null
        ? {KanjiLevel.n5}
        : _decodeLevels(savedEnabledLevels);

    final selectedKanji = <KanjiLevel, Set<String>>{
      for (final level in KanjiLevel.values)
        level: _loadSelectedKanji(preferences, level),
    };

    final progress = book.read(preferences);
    final hasSavedExpandedLevels = preferences.containsKey(_expandedLevelsKey);
    final expandedLevels = _decodeLevels(
      preferences.getStringList(_expandedLevelsKey) ?? const [],
    );

    return KanjiStudyStore._(
      preferences: preferences,
      enabledLevels: enabledLevels,
      selectedKanji: selectedKanji,
      progress: progress,
      expandedLevels: expandedLevels,
      hasSavedExpandedLevels: hasSavedExpandedLevels,
      premiumLevels: premiumLevels,
    );
  }

  /// Every level the user turned on, including premium ones they can no longer
  /// study, so those come back with premium.
  Set<KanjiLevel> get enabledLevels => Set.unmodifiable(_enabledLevels);

  Set<KanjiLevel> get expandedLevels => Set.unmodifiable(_expandedLevels);

  List<KanjiLevel> get enabledLevelsInOrder =>
      availableLevels.where(_enabledLevels.contains).toList(growable: false);

  bool get hasSelectedKanji => selectedCount > 0;

  int get selectedCount => enabledLevelsInOrder.fold(
        0,
        (count, level) => count + selectedCountFor(level),
      );

  int totalCountFor(KanjiLevel level) => level.bank.length;

  int selectedCountFor(KanjiLevel level) => _selectedKanji[level]?.length ?? 0;

  bool isEnabled(KanjiLevel level) => _enabledLevels.contains(level);

  bool isSelected(KanjiLevel level, String kanji) =>
      _selectedKanji[level]?.contains(kanji) ?? false;

  ItemProgress progressOf(String kanji) => _progress.progressOf(kanji);

  int completedPracticeCount(String kanji) => _progress.perfectCount(kanji);

  KanjiProgressStatus statusFor(String kanji) =>
      switch (_progress.statusFor(kanji)) {
        StudyStatus.newItem => KanjiProgressStatus.newKanji,
        StudyStatus.learning => KanjiProgressStatus.learning,
        StudyStatus.mastered => KanjiProgressStatus.mastered,
      };

  int masteredCountFor(KanjiLevel level) => level.bank
      .where((kanji) => statusFor(kanji.kanji) == KanjiProgressStatus.mastered)
      .length;

  int learningCountFor(KanjiLevel level) => level.bank
      .where((kanji) => statusFor(kanji.kanji) == KanjiProgressStatus.learning)
      .length;

  int newCountFor(KanjiLevel level) => level.bank
      .where((kanji) => statusFor(kanji.kanji) == KanjiProgressStatus.newKanji)
      .length;

  bool isFinished(KanjiLevel level) =>
      level.bank.isNotEmpty && masteredCountFor(level) == level.bank.length;

  KanjiLevel? get lowestUnfinishedEnabledLevel {
    for (final level in enabledLevelsInOrder) {
      if (!isFinished(level)) return level;
    }
    final levels = enabledLevelsInOrder;
    return levels.isEmpty ? null : levels.first;
  }

  List<KanjiStudyItem> get selectedItems {
    return [
      for (final level in enabledLevelsInOrder)
        for (final kanji in level.bank)
          if (isSelected(level, kanji.kanji))
            KanjiStudyItem(level: level, kanji: kanji),
    ];
  }

  /// A session from the selected kanji. From the kanji menu it is mixed by
  /// progress and capped; from the Choose kanji screen it is [explicit]:
  /// every selected kanji, in rounds shaped like a session.
  List<KanjiStudyItem> createSessionItems({
    bool explicit = false,
    StudyMix? mix,
    Random? random,
    DateTime? now,
  }) {
    final selector = StudySelector(
      mix: mix ?? studyMixFor(StudyExercise.kanji),
      random: random,
      now: now,
    );
    ItemProgress progress(KanjiStudyItem item) => progressOf(item.kanji.kanji);
    return explicit
        ? selector.explicit(selectedItems, progress)
        : selector.session(selectedItems, progress);
  }

  Future<void> setEnabledLevels(Set<KanjiLevel> levels) async {
    final nextLevels = Set.of(levels);
    await _preferences.setStringList(
      _enabledLevelsKey,
      nextLevels.map((level) => level.name).toList(),
    );
    _enabledLevels
      ..clear()
      ..addAll(nextLevels);
    notifyListeners();
  }

  Future<void> setKanjiSelected(
    KanjiLevel level,
    String kanji,
    bool selected,
  ) async {
    final selectedKanji = _selectedKanji[level];
    if (selectedKanji == null ||
        !level.bank.any((item) => item.kanji == kanji)) {
      throw ArgumentError.value(kanji, 'kanji', 'Not present in $level');
    }

    final nextSelection = Set<String>.of(selectedKanji);
    if (selected) {
      nextSelection.add(kanji);
    } else {
      nextSelection.remove(kanji);
    }
    await _saveSelectedKanji(level, nextSelection);
    selectedKanji
      ..clear()
      ..addAll(nextSelection);
    notifyListeners();
  }

  Future<void> setAllSelected(KanjiLevel level, bool selected) async {
    final selectedKanji = _selectedKanji[level];
    if (selectedKanji == null) return;

    final nextSelection =
        selected ? level.bank.map((kanji) => kanji.kanji).toSet() : <String>{};
    await _saveSelectedKanji(level, nextSelection);
    selectedKanji
      ..clear()
      ..addAll(nextSelection);
    notifyListeners();
  }

  Future<void> clearEnabledSelections() async {
    for (final level in enabledLevelsInOrder) {
      final selectedKanji = _selectedKanji[level];
      if (selectedKanji == null) continue;
      await _saveSelectedKanji(level, <String>{});
      selectedKanji.clear();
    }
    notifyListeners();
  }

  Future<void> setExpandedLevels(Set<KanjiLevel> levels) async {
    final nextLevels = Set.of(levels);
    await _preferences.setStringList(
      _expandedLevelsKey,
      nextLevels.map((level) => level.name).toList(),
    );
    _expandedLevels
      ..clear()
      ..addAll(nextLevels);
    hasSavedExpandedLevels = true;
    notifyListeners();
  }

  /// Saves one practice of [kanji] and returns its progress after it.
  Future<ItemProgress> recordResult(
    String kanji,
    StudyResult result, {
    StudyMix? mix,
    DateTime? at,
  }) async {
    final when = at ?? DateTime.now();
    final next = _progress.progressOf(kanji).record(
          result,
          when,
          rustiness: (mix ?? studyMixFor(StudyExercise.kanji)).rustiness,
        );
    final saved = _progress.encodeWith(kanji, next);
    if (!await _preferences.setString(book.countsKey, saved.counts) ||
        !await _preferences.setString(book.historyKey, saved.history)) {
      throw Exception('Could not save kanji progress.');
    }
    _progress.put(kanji, next);
    await NStudySync.instance?.record(book.id, kanji, result, when);
    notifyListeners();
    return next;
  }

  Future<void> _saveSelectedKanji(
    KanjiLevel level,
    Set<String> selectedKanji,
  ) async {
    final selected = level.bank
        .where((kanji) => selectedKanji.contains(kanji.kanji))
        .map((kanji) => kanji.kanji)
        .toList();
    await _preferences.setString(
      _selectionKey(level),
      jsonEncode(selected),
    );
  }

  static Set<String> _loadSelectedKanji(
    SharedPreferences preferences,
    KanjiLevel level,
  ) {
    final savedSelection = preferences.getString(_selectionKey(level));
    if (savedSelection == null) {
      return level.bank.map((kanji) => kanji.kanji).toSet();
    }

    final decoded = jsonDecode(savedSelection) as List<dynamic>;
    final selectedCharacters = decoded.map((entry) {
      if (entry is String) return entry;
      // Only the character matters. Decoding the whole kanji breaks on
      // selections saved by older versions with different fields.
      return (entry as Map)['kanji'] as String;
    }).toSet();

    return level.bank
        .map((kanji) => kanji.kanji)
        .where(selectedCharacters.contains)
        .toSet();
  }

  static Set<KanjiLevel> _decodeLevels(List<String> savedLevels) {
    return savedLevels.map(KanjiLevel.values.byName).toSet();
  }

  static String _selectionKey(KanjiLevel level) => 'kanji${level.label}';
}
