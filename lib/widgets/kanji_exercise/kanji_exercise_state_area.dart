import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/kanji_phrase_card.dart';
import 'package:nalelu/widgets/shared/kanji_summary.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/exercise_header_toggle.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KanjiExerciseStateArea extends StatefulWidget {
  const KanjiExerciseStateArea({
    super.key,
    required this.state,
    required this.currentIndex,
    required this.itemCount,
    required this.masteryCount,
    required this.isLastKanji,
    required this.onCompleted,
    required this.onPrevious,
    required this.onClear,
    required this.onNext,
    required this.onNextKanji,
  });

  final KanjiExerciseState state;
  final int currentIndex;
  final int itemCount;
  final int masteryCount;
  final bool isLastKanji;
  final Future<int> Function() onCompleted;
  final VoidCallback onPrevious;
  final VoidCallback onClear;
  final VoidCallback onNext;
  final VoidCallback onNextKanji;

  @override
  State<KanjiExerciseStateArea> createState() => _KanjiExerciseStateAreaState();
}

class _KanjiExerciseStateAreaState extends State<KanjiExerciseStateArea> {
  bool _showTranslations = true;
  bool _showFurigana = true;
  bool _completionWritePending = false;
  late int _masteryCount;

  @override
  void initState() {
    super.initState();
    _masteryCount = widget.masteryCount.clamp(0, 3);
    unawaited(_loadSettings());
  }

  Future<void> _loadSettings() async {
    try {
      final preferences = await SharedPreferences.getInstance();
      if (!mounted) return;
      setState(() {
        _showTranslations = preferences.getBool('showTranslations') ?? true;
        _showFurigana = preferences.getBool('showFurigana') ?? true;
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
    leave();
  }

  void _clearAnswers() {
    widget.onClear();
    setState(() {});
  }

  Future<void> _recordCompletion() async {
    final attempt = widget.state.attempt;
    late int completedPracticeCount;
    try {
      completedPracticeCount = attempt.countsTowardMastery
          ? await widget.onCompleted()
          : widget.masteryCount;
    } on Exception {
      _completionWritePending = false;
      if (mounted) _showSaveError();
      return;
    }

    attempt.completionHandled = true;
    _completionWritePending = false;
    if (!mounted) return;

    setState(() => _masteryCount = completedPracticeCount.clamp(0, 3));
    final masteryMessage = switch (attempt.outcome) {
      AttemptOutcome.hinted => NA.t('hint_used_mastery_unchanged'),
      AttemptOutcome.corrected => NA.t('corrected_mastery_unchanged'),
      AttemptOutcome.perfect => NA.t(
          'kanji_mastery_message',
          inserts: [_masteryCount.toString()],
        ),
    };
    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: masteryMessage,
      actionLabel: NA.t(widget.isLastKanji ? 'finish_session' : 'next'),
      usedHint: attempt.usedHint,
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
        _buildActions(context),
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

  Widget _buildKanjiSummary(BuildContext context) => KanjiSummary(
        kanji: widget.state.kanji,
        masteryCount: _masteryCount,
        showTranslation: _showTranslations,
        showStar: widget.state.attempt.completionHandled &&
            widget.state.attempt.countsTowardMastery,
      );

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
        fieldKey: key,
        value: value,
        correctValues: [answer.answer],
        onChanged: (newValue) => _onAnswerChanged(key, newValue, answer.answer),
        // Reveal the bottom of the sentence card too, not just the caret.
        scrollPadding: const EdgeInsets.fromLTRB(20, 20, 20, 36),
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasEnteredAnswer = _hasEnteredAnswer;
    final clearButtonStyle = FilledButton.styleFrom(
      backgroundColor: colorScheme.primaryContainer,
      foregroundColor: colorScheme.onPrimaryContainer,
      padding: const EdgeInsets.symmetric(vertical: 14),
    );

    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
      child: Row(
        children: [
          Tooltip(
            message: NA.t('previous'),
            child: SizedBox(
              width: 52,
              height: 52,
              child: OutlinedButton(
                onPressed: widget.onPrevious,
                style: OutlinedButton.styleFrom(
                  foregroundColor: colorScheme.primary,
                  side: BorderSide(color: colorScheme.outlineVariant),
                  shape: const CircleBorder(),
                  padding: EdgeInsets.zero,
                ),
                child: const Icon(Icons.skip_previous),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Opacity(
              opacity: hasEnteredAnswer ? 1 : 0.45,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (constraints.maxWidth < 112) {
                    return Tooltip(
                      message: NA.t('clear'),
                      child: FilledButton.tonal(
                        onPressed: hasEnteredAnswer ? _clearAnswers : null,
                        style: clearButtonStyle,
                        child: const Icon(Icons.refresh),
                      ),
                    );
                  }
                  return FilledButton.tonalIcon(
                    onPressed: hasEnteredAnswer ? _clearAnswers : null,
                    icon: const Icon(Icons.refresh),
                    label: Text(NA.t('clear')),
                    style: clearButtonStyle,
                  );
                },
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            flex: 2,
            child: Opacity(
              opacity: hasEnteredAnswer ? 1 : 0.45,
              child: FilledButton(
                onPressed: !hasEnteredAnswer
                    ? null
                    : widget.isLastKanji
                        ? () => _leaveQuestion(Navigator.of(context).maybePop)
                        : () => _leaveQuestion(widget.onNext),
                style: FilledButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    widget.isLastKanji
                        ? Text(NA.t('kanji_finish'))
                        : Text(NA.t('next')),
                    const SizedBox(width: 8),
                    const Icon(Icons.arrow_forward, size: 20),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
