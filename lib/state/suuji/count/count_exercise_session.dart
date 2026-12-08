import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:nalelu/state/suuji/count/count_category.dart';
import 'package:nalelu/state/suuji/count/count_exercise_state.dart';
import 'package:nalelu/state/suuji/count/count_generator.dart';
import 'package:shared_preferences/shared_preferences.dart';

class CountExerciseSession extends ChangeNotifier {
  CountExerciseSession({
    required this.itemCount,
    required Iterable<CountCategory> categories,
  }) : categories = Set.unmodifiable(categories) {
    if (itemCount < 1) {
      throw ArgumentError.value(itemCount, 'itemCount', 'Must be positive.');
    }
    if (this.categories.isEmpty) {
      throw ArgumentError.value(categories, 'categories', 'Must not be empty.');
    }
  }

  static const _preferenceKey = 'counting_exercise_session';

  final int itemCount;

  /// Questions only come from these categories.
  final Set<CountCategory> categories;
  late List<CountExerciseState> _states;
  int _currentIndex = 0;
  bool _isInitialized = false;
  Future<void> _saveQueue = Future<void>.value();

  bool get isInitialized => _isInitialized;
  int get currentIndex => _currentIndex;
  bool get canGoPrevious => _currentIndex > 0;
  bool get isLast => _currentIndex == itemCount - 1;
  CountExerciseState get activeState {
    _ensureInitialized();
    return _states[_currentIndex];
  }

  Future<void> initialize() async {
    if (_isInitialized) return;

    // TOOD: We do not want to reuse sessions. We save session data
    // for analytics purposes, and for the Coach to use when giving advice.
    // Keeping the code below for reference for when we need to extract the session data for analytics or for the Coach.
    // final preferences = await SharedPreferences.getInstance();
    // final savedSession = preferences.getString(_preferenceKey);
    // if (savedSession != null) {
    //   final decodedSession = jsonDecode(savedSession);
    //   if (decodedSession is! Map<String, dynamic>) {
    //     throw const FormatException('Invalid saved counting session.');
    //   }
    //   final savedItemCount = decodedSession['itemCount'];
    //   final savedIndex = decodedSession['currentIndex'];
    //   final savedStates = decodedSession['states'];
    //   if (savedItemCount is! int ||
    //       savedIndex is! int ||
    //       savedStates is! List) {
    //     throw const FormatException('Invalid saved counting session.');
    //   }

    //   if (savedItemCount == itemCount &&
    //       savedStates.isNotEmpty &&
    //       savedStates.length <= itemCount) {
    //     _states = savedStates.map((state) {
    //       if (state is! Map<String, dynamic>) {
    //         throw const FormatException('Invalid saved counting question.');
    //       }
    //       return CountGenerator.restoreExercise(state);
    //     }).toList();
    //     if (savedIndex < 0 || savedIndex >= _states.length) {
    //       throw const FormatException('Invalid counting exercise index.');
    //     }
    //     _currentIndex = savedIndex;
    //     _isInitialized = true;
    //     notifyListeners();
    //     return;
    //   }
    // }

    _states = [CountGenerator.createRandomExercise(categories)];
    _currentIndex = 0;
    _isInitialized = true;
    notifyListeners();
  }

  void updateAnswer(String value) {
    _ensureInitialized();
    activeState.updateCount(value);
    notifyListeners();
  }

  void markCompleted() {
    _ensureInitialized();
    activeState.attempt.completionHandled = true;
    notifyListeners();
  }

  void clearInput() {
    _ensureInitialized();
    activeState.clear();
    notifyListeners();
  }

  void setNext() {
    _ensureInitialized();
    if (isLast) return;
    activeState.attempt.leaveQuestion([activeState.answerField]);
    _currentIndex++;
    if (_currentIndex == _states.length) {
      _states.add(CountGenerator.createRandomExercise(categories));
    }
    notifyListeners();
  }

  void setPrevious() {
    _ensureInitialized();
    if (!canGoPrevious) return;
    _currentIndex--;
    notifyListeners();
  }

  Future<void> save() {
    _ensureInitialized();
    final snapshot = jsonEncode({
      'itemCount': itemCount,
      'currentIndex': _currentIndex,
      'states': _states.map((state) => state.toJson()).toList(),
    });
    final save = _saveQueue.then((_) => _writeSnapshot(snapshot));
    _saveQueue = save.catchError((Object _) {});
    return save;
  }

  Future<void> _writeSnapshot(String snapshot) async {
    final preferences = await SharedPreferences.getInstance();
    if (!await preferences.setString(_preferenceKey, snapshot)) {
      throw Exception('Unable to save counting exercise progress.');
    }
  }

  void _ensureInitialized() {
    if (!_isInitialized) {
      throw StateError('Counting exercise session is not initialized.');
    }
  }
}
