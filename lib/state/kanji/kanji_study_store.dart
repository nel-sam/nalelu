import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/state/kanji/kanji_study_item.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum KanjiProgressStatus { newKanji, learning, mastered }

class KanjiStudyStore extends ChangeNotifier {
  KanjiStudyStore._({
    required SharedPreferences preferences,
    required Set<KanjiLevel> enabledLevels,
    required Map<KanjiLevel, Set<String>> selectedKanji,
    required Map<String, int> completedPractices,
    required Set<KanjiLevel> expandedLevels,
    required this.hasSavedExpandedLevels,
    required this.availableLevels,
  })  : _preferences = preferences,
        _enabledLevels = enabledLevels,
        _selectedKanji = selectedKanji,
        _completedPractices = completedPractices,
        _expandedLevels = expandedLevels;

  static const _enabledLevelsKey = 'kanjiEnabledLevels';
  static const _completionCountsKey = 'kanjiCompletionCounts';
  static const _expandedLevelsKey = 'kanjiExpandedLevels';

  // TODO: Replace local progress persistence with the progress backend.
  final SharedPreferences _preferences;
  final Set<KanjiLevel> _enabledLevels;
  final Map<KanjiLevel, Set<String>> _selectedKanji;
  final Map<String, int> _completedPractices;
  final Set<KanjiLevel> _expandedLevels;

  bool hasSavedExpandedLevels;

  /// The levels this user can study.
  final List<KanjiLevel> availableLevels;

  static Future<KanjiStudyStore> load({bool premiumLevels = false}) async {
    final preferences = await SharedPreferences.getInstance();
    final savedEnabledLevels =
        preferences.getStringList(_enabledLevelsKey);
    final enabledLevels = savedEnabledLevels == null
        ? {KanjiLevel.n5}
        : _decodeLevels(savedEnabledLevels);

    final selectedKanji = <KanjiLevel, Set<String>>{
      for (final level in KanjiLevel.values)
        level: _loadSelectedKanji(preferences, level),
    };

    final completionCounts =
        _decodeCompletionCounts(preferences.getString(_completionCountsKey));
    final hasSavedExpandedLevels =
        preferences.containsKey(_expandedLevelsKey);
    final expandedLevels = _decodeLevels(
      preferences.getStringList(_expandedLevelsKey) ?? const [],
    );

    return KanjiStudyStore._(
      preferences: preferences,
      enabledLevels: enabledLevels,
      selectedKanji: selectedKanji,
      completedPractices: completionCounts,
      expandedLevels: expandedLevels,
      hasSavedExpandedLevels: hasSavedExpandedLevels,
      availableLevels: [
        for (final level in KanjiLevel.values)
          if (premiumLevels || !level.isPremium) level,
      ],
    );
  }

  /// Every level the user turned on, including premium ones they can no longer
  /// study, so those come back with premium.
  Set<KanjiLevel> get enabledLevels => Set.unmodifiable(_enabledLevels);

  Set<KanjiLevel> get expandedLevels => Set.unmodifiable(_expandedLevels);

  List<KanjiLevel> get enabledLevelsInOrder => availableLevels
      .where(_enabledLevels.contains)
      .toList(growable: false);

  bool get hasSelectedKanji => selectedCount > 0;

  int get selectedCount => enabledLevelsInOrder.fold(
        0,
        (count, level) => count + selectedCountFor(level),
      );

  int totalCountFor(KanjiLevel level) => level.bank.length;

  int selectedCountFor(KanjiLevel level) =>
      _selectedKanji[level]?.length ?? 0;

  bool isEnabled(KanjiLevel level) => _enabledLevels.contains(level);

  bool isSelected(KanjiLevel level, String kanji) =>
      _selectedKanji[level]?.contains(kanji) ?? false;

  int completedPracticeCount(KanjiLevel level, String kanji) =>
      _completedPractices[_progressKey(level, kanji)] ?? 0;

  KanjiProgressStatus statusFor(KanjiLevel level, String kanji) {
    final count = completedPracticeCount(level, kanji);
    if (count >= masteryThreshold) return KanjiProgressStatus.mastered;
    if (count > 0) return KanjiProgressStatus.learning;
    return KanjiProgressStatus.newKanji;
  }

  int masteredCountFor(KanjiLevel level) => level.bank
      .where((kanji) =>
          statusFor(level, kanji.kanji) == KanjiProgressStatus.mastered)
      .length;

  int learningCountFor(KanjiLevel level) => level.bank
      .where((kanji) =>
          statusFor(level, kanji.kanji) == KanjiProgressStatus.learning)
      .length;

  int newCountFor(KanjiLevel level) => level.bank
      .where((kanji) =>
          statusFor(level, kanji.kanji) == KanjiProgressStatus.newKanji)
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

  List<KanjiStudyItem> createSessionItems() {
    final items = selectedItems;
    final reviews = items
        .where((item) =>
            statusFor(item.level, item.kanji.kanji) !=
            KanjiProgressStatus.newKanji)
        .toList()
      ..shuffle();
    final newItems = <KanjiStudyItem>[];

    for (final level in enabledLevelsInOrder) {
      final levelNewItems = items
          .where((item) =>
              item.level == level &&
              statusFor(item.level, item.kanji.kanji) ==
                  KanjiProgressStatus.newKanji)
          .toList()
        ..shuffle();
      newItems.addAll(levelNewItems);
    }

    return [...reviews, ...newItems];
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

    final nextSelection = selected
        ? level.bank.map((kanji) => kanji.kanji).toSet()
        : <String>{};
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

  Future<void> recordCompletedPractice(
    KanjiLevel level,
    String kanji,
  ) async {
    final key = _progressKey(level, kanji);
    final nextCounts = Map<String, int>.of(_completedPractices)
      ..[key] = (_completedPractices[key] ?? 0) + 1;
    await _preferences.setString(
      _completionCountsKey,
      jsonEncode(nextCounts),
    );
    _completedPractices[key] = nextCounts[key]!;
    notifyListeners();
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

  static Map<String, int> _decodeCompletionCounts(String? savedCounts) {
    if (savedCounts == null) return {};
    final decoded = jsonDecode(savedCounts) as Map<String, dynamic>;
    return decoded.map(
      (key, value) => MapEntry(key, (value as num).toInt()),
    );
  }

  static Set<KanjiLevel> _decodeLevels(List<String> savedLevels) {
    return savedLevels.map(KanjiLevel.values.byName).toSet();
  }

  static String _selectionKey(KanjiLevel level) => 'kanji${level.label}';

  static String _progressKey(KanjiLevel level, String kanji) =>
      '${level.name}:$kanji';
}
