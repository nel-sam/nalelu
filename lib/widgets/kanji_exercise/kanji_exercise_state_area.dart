import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/menus/kanji_progress/kanji_detail_dialog.dart';
import 'package:nalelu/widgets/shared/kanji_summary.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/exercise_header_toggle.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KanjiExerciseStateArea extends StatefulWidget {
  const KanjiExerciseStateArea({
    super.key,
    required this.state,
    required this.currentIndex,
    required this.itemCount,
    required this.masteryCount,
    required this.isLastKanji,
    required this.onResult,
    required this.onPrevious,
    required this.onNext,
    required this.onNextKanji,
  });

  final KanjiExerciseState state;
  final int currentIndex;
  final int itemCount;
  final int masteryCount;
  final bool isLastKanji;

  /// Saves the kanji's result: once, on completion or on Next.
  final Future<ItemProgress> Function(StudyResult result) onResult;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback onNextKanji;

  @override
  State<KanjiExerciseStateArea> createState() => _KanjiExerciseStateAreaState();
}

class _KanjiExerciseStateAreaState extends State<KanjiExerciseStateArea> {
  bool _showTranslations = true;
  bool _showFurigana = true;
  bool _showReadings = true;
  bool _completionWritePending = false;
  late int _masteryCount;
  final Map<String, GlobalKey<NUniversalTextInputState>> _inputKeys = {};
  String? _lastFocusedKey;

  @override
  void initState() {
    super.initState();
    _masteryCount = widget.masteryCount.clamp(0, masteryThreshold);
    unawaited(_loadSettings());
  }

  Future<void> _loadSettings() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _showTranslations = preferences.getBool('showTranslations') ?? true;
        _showFurigana = preferences.getBool('showFurigana') ?? true;
        _showReadings = preferences.getBool('showKanjiReadings') ?? true;
      });
    } on Exception {
      if (mounted) _showSaveError();
    }
  }

  Future<void> _setShowTranslations(bool value) async {
    setState(() => _showTranslations = value);
    await _saveSetting('showTranslations', value);
  }

  Future<void> _setShowFurigana(bool value) async {
    setState(() => _showFurigana = value);
    await _saveSetting('showFurigana', value);
  }

  Future<void> _setShowReadings(bool value) async {
    setState(() => _showReadings = value);
    await _saveSetting('showKanjiReadings', value);
  }

  Future<void> _saveSetting(String key, bool value) async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (!await preferences.setBool(key, value) && mounted) {
        _showSaveError();
      }
    } on Exception {
      if (mounted) _showSaveError();
    }
  }

  void _showSaveError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(NA.t('kanji_progress_save_error'))),
    );
  }

  bool get _allAnswersCorrect => widget.state.kanji.phraseAnswers.every(
        (answer) =>
            widget.state.getUserInput(KanjiExerciseState.inputKey(answer)) ==
            answer.answer,
      );

  bool get _hasEnteredAnswer => widget.state.kanji.phraseAnswers.any(
        (answer) => widget.state
            .getUserInput(KanjiExerciseState.inputKey(answer))
            .trim()
            .isNotEmpty,
      );

  void _onAnswerChanged(String key, String value, String expectedAnswer) {
    setState(() => widget.state.updateUserInput(key, value));
    if (value == expectedAnswer) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    if (_allAnswersCorrect &&
        !widget.state.attempt.completionHandled &&
        !_completionWritePending) {
      _completionWritePending = true;
      unawaited(_recordCompletion());
    }
  }

  /// Only Next (or finishing) counts as leaving a question; Previous is free.
  void _leaveQuestion(VoidCallback leave) {
    widget.state.attempt.leaveQuestion(widget.state.answerFields);
    // Moving on counts as a result; one being saved on completion is enough.
    if (!_completionWritePending) unawaited(_recordSkipped());
    leave();
  }

  /// Saves the result of a kanji left with Next, unless it has one. This
  /// area is replaced by the next kanji's, so errors go to the messenger.
  Future<void> _recordSkipped() async {
    final attempt = widget.state.attempt;
    if (attempt.resultRecorded) return;
    final messenger = ScaffoldMessenger.of(context);
    attempt.resultRecorded = true;
    try {
      await widget.onResult(attempt.result);
    } on Exception {
      attempt.resultRecorded = false;
      messenger.showSnackBar(
        SnackBar(content: Text(NA.t('kanji_progress_save_error'))),
      );
    }
  }

  GlobalKey<NUniversalTextInputState> _inputKey(String fieldKey) =>
      _inputKeys.putIfAbsent(fieldKey, GlobalKey.new);

  NAnswerField? get _hintTarget => widget.state.attempt
      .hintTarget(widget.state.answerFields, _lastFocusedKey);

  void _giveHint() {
    final target = _hintTarget;
    if (target != null) _inputKey(target.key).currentState?.giveHint();
  }

  Future<void> _recordCompletion() async {
    final attempt = widget.state.attempt;
    final wasMastered = _masteryCount >= masteryThreshold;
    var count = _masteryCount;
    if (!attempt.resultRecorded) {
      attempt.resultRecorded = true;
      try {
        count = (await widget.onResult(attempt.result)).perfectCount;
      } on Exception {
        attempt.resultRecorded = false;
        _completionWritePending = false;
        if (mounted) _showSaveError();
        return;
      }
    }

    attempt.completionHandled = true;
    _completionWritePending = false;
    if (!mounted) return;

    setState(() => _masteryCount = count.clamp(0, masteryThreshold));
    final masteryMessage = wasMastered && count < masteryThreshold
        ? NA.t(
            'mastery_dropped',
            inserts: [count.toString(), masteryThreshold.toString()],
          )
        : switch (attempt.outcome) {
            NAttemptOutcome.hinted => NA.t('hint_used_mastery_unchanged'),
            NAttemptOutcome.corrected => NA.t('corrected_mastery_unchanged'),
            NAttemptOutcome.perfect => NA.t(
                'kanji_mastery_message',
                inserts: [_masteryCount.toString()],
              ),
          };
    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: masteryMessage,
      actionLabel: NA.t(widget.isLastKanji ? 'finish_session' : 'next'),
      usedHint: attempt.usedHint,
      answers: [
        for (final answer in widget.state.kanji.phraseAnswers)
          NRewardAnswer(
            label: answer.phraseParts.map((part) => part.text).join(),
            answer: answer.answer,
          ),
      ],
    );
    if (shouldContinue == true && mounted) widget.onNextKanji();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          // The header scrolls too, so with the keyboard open the kanji
          // isn't hidden behind it.
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 4, 24, 20),
            child: Column(
              children: [
                _buildHeader(context),
                const SizedBox(height: 12),
                _buildProgress(context),
                const SizedBox(height: 18),
                _buildKanjiSummary(context),
                const SizedBox(height: 12),
                for (final answer in widget.state.kanji.phraseAnswers) ...[
                  _buildSentenceCard(context, answer),
                  const SizedBox(height: 10),
                ],
              ],
            ),
          ),
        ),
        _buildActions(),
      ],
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          color: colorScheme.onSurface,
          constraints: const BoxConstraints.tightFor(width: 48, height: 48),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: 4),
        Expanded(
          child: Text(
            NA.t('kanji'),
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        ExerciseHeaderToggle(
          label: 'EN',
          tooltip: NA.t('translation'),
          isSelected: _showTranslations,
          onPressed: () => _setShowTranslations(!_showTranslations),
        ),
        const SizedBox(width: 8),
        ExerciseHeaderToggle(
          label: 'ふ',
          tooltip: NA.t('showfurigana'),
          isSelected: _showFurigana,
          onPressed: () => _setShowFurigana(!_showFurigana),
        ),
        const SizedBox(width: 8),
        ExerciseHeaderToggle(
          label: '読',
          tooltip: NA.t('showreadings'),
          isSelected: _showReadings,
          onPressed: () => _setShowReadings(!_showReadings),
        ),
      ],
    );
  }

  Widget _buildProgress(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Row(
      children: [
        Expanded(
          child: Row(
            children: [
              for (var index = 0; index < widget.itemCount; index++)
                Expanded(
                  child: Container(
                    height: 8,
                    margin: EdgeInsets.only(
                      right: index == widget.itemCount - 1 ? 0 : 4,
                    ),
                    decoration: BoxDecoration(
                      color: index <= widget.currentIndex
                          ? colorScheme.primary
                          : colorScheme.outlineVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Text(
          '${widget.currentIndex + 1} / ${widget.itemCount}',
          style: theme.textTheme.labelMedium?.copyWith(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.w800,
          ),
        ),
      ],
    );
  }

  Widget _buildKanjiSummary(BuildContext context) {
    final mastered = widget.state.attempt.completionHandled &&
        widget.state.attempt.countsTowardMastery;
    return KanjiSummary(
      kanji: widget.state.kanji,
      masteryCount: _masteryCount,
      showTranslation: _showTranslations,
      showReadings: _showReadings,
      showStar: mastered,
      onReadingsTap: () => showKanjiDetailDialog(
        context: context,
        kanji: widget.state.kanji,
        masteryCount: _masteryCount,
        mastered: mastered,
        showTranslation: _showTranslations,
        showExamples: false,
      ),
    );
  }

  Widget _buildSentenceCard(BuildContext context, PhraseAnswer answer) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final themeColors = theme.extension<NaleluThemeColors>();
    final key = KanjiExerciseState.inputKey(answer);
    final value = widget.state.getUserInput(key);
    final correctColor = widget.state.attempt.isHinted(key)
        ? themeColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary;

    return KanjiPhraseCard(
      phrase: answer,
      showFurigana: _showFurigana,
      showTranslation: _showTranslations,
      revealAnswer: value == answer.answer,
      answerColor: correctColor,
      footer: NaUniversalTextInputWrapper(
        key: const ValueKey('kanji-answer-entry'),
        attempt: widget.state.attempt,
        inputKey: _inputKey(key),
        fieldKey: key,
        onFocused: () => _lastFocusedKey = key,
        value: value,
        correctValues: [answer.answer],
        onChanged: (newValue) => _onAnswerChanged(key, newValue, answer.answer),
        // Reveal the bottom of the sentence card too, not just the caret.
        scrollPadding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
        beckon: key == _hintTarget?.key,
      ),
    );
  }

  Widget _buildActions() {
    final VoidCallback leave =
        widget.isLastKanji ? Navigator.of(context).maybePop : widget.onNext;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
      child: ExerciseActions(
        onPrevious: widget.onPrevious,
        onHint: _hintTarget == null ? null : _giveHint,
        onNext: _hasEnteredAnswer ? () => _leaveQuestion(leave) : null,
        nextLabel: NA.t(widget.isLastKanji ? 'kanji_finish' : 'next'),
      ),
    );
  }
}
