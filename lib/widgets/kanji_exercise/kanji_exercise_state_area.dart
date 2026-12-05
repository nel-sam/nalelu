import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/kanji_exercise/kanji_answer_entry.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/exercise_reward_sheet.dart';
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

  String _inputKey(PhraseAnswer answer) =>
      answer.phraseParts.map((part) => part.text).join();

  bool get _allAnswersCorrect => widget.state.kanji.phraseAnswers.every(
        (answer) =>
            widget.state.getUserInput(_inputKey(answer)) == answer.answer,
      );

  bool get _hasEnteredAnswer => widget.state.kanji.phraseAnswers.any(
        (answer) =>
            widget.state.getUserInput(_inputKey(answer)).trim().isNotEmpty,
      );

  void _onAnswerChanged(String key, String value, String expectedAnswer) {
    setState(() => widget.state.updateUserInput(key, value));
    if (value == expectedAnswer) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    if (_allAnswersCorrect &&
        !widget.state.completionHandled &&
        !_completionWritePending) {
      _completionWritePending = true;
      unawaited(_recordCompletion());
    }
  }

  void _clearAnswers() {
    widget.onClear();
    setState(() {});
  }

  Future<void> _recordCompletion() async {
    late int completedPracticeCount;
    try {
      completedPracticeCount = widget.state.usedHint
          ? widget.masteryCount
          : await widget.onCompleted();
    } on Exception {
      _completionWritePending = false;
      if (mounted) _showSaveError();
      return;
    }

    widget.state.completionHandled = true;
    _completionWritePending = false;
    if (!mounted) return;

    setState(() => _masteryCount = completedPracticeCount.clamp(0, 3));
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    final sheetColor = widget.state.usedHint
        ? Theme.of(context).colorScheme.secondaryContainer
        : Theme.of(context).colorScheme.tertiaryContainer;
    final masteryMessage = widget.state.usedHint
        ? NA.t('hint_used_mastery_unchanged')
        : NA.t(
            'kanji_mastery_message',
            inserts: [_masteryCount.toString()],
          );
    final shouldContinue = await showModalBottomSheet<bool>(
      context: context,
      useSafeArea: true,
      backgroundColor: sheetColor,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      sheetAnimationStyle: AnimationStyle(
        duration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 400),
        reverseDuration:
            reduceMotion ? Duration.zero : const Duration(milliseconds: 250),
      ),
      builder: (context) => ExerciseRewardSheet(
        message: masteryMessage,
        actionLabel: NA.t(widget.isLastKanji ? 'finish_session' : 'next'),
        onContinue: () => Navigator.of(context).pop(true),
        reduceMotion: reduceMotion,
        usedHint: widget.state.usedHint,
      ),
    );
    if (shouldContinue == true && mounted) widget.onNextKanji();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 0),
          child: _buildHeader(context),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 12, 24, 18),
          child: _buildProgress(context),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
            child: Column(
              children: [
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
        _buildToggle(
          context,
          label: 'EN',
          tooltip: NA.t('translation'),
          isSelected: _showTranslations,
          onPressed: () => _setShowTranslations(!_showTranslations),
        ),
        const SizedBox(width: 8),
        _buildToggle(
          context,
          label: 'ふ',
          tooltip: NA.t('showfurigana'),
          isSelected: _showFurigana,
          onPressed: () => _setShowFurigana(!_showFurigana),
        ),
      ],
    );
  }

  Widget _buildToggle(
    BuildContext context, {
    required String label,
    required String tooltip,
    required bool isSelected,
    required VoidCallback onPressed,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    return Tooltip(
      message: tooltip,
      child: Material(
        color: isSelected ? colorScheme.primary : colorScheme.surface,
        borderRadius: BorderRadius.circular(20),
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(20),
          child: Container(
            constraints: const BoxConstraints(minWidth: 32, minHeight: 24),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isSelected
                    ? colorScheme.primary
                    : colorScheme.outlineVariant,
              ),
            ),
            child: Text(
              label,
              style: TextStyle(
                color: isSelected ? colorScheme.onPrimary : colorScheme.primary,
                fontWeight: FontWeight.w800,
                fontSize: 12,
              ),
            ),
          ),
        ),
      ),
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
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final starColor = theme.extension<NaleluThemeColors>()?.kanjiStar ??
        colorScheme.secondary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 116,
              height: 116,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(28),
                border: Border(
                  bottom: BorderSide(
                    color: colorScheme.onPrimaryContainer,
                    width: 7,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                widget.state.kanji.kanji,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 70,
                  height: 1,
                ),
              ),
            ),
            if (widget.state.completionHandled && !widget.state.usedHint)
              Positioned(
                top: -7,
                right: -7,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: starColor,
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: colorScheme.surface,
                      width: 2,
                    ),
                  ),
                  child: Icon(
                    Icons.star,
                    size: 22,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (_showTranslations)
                Text(
                  widget.state.kanji.translation.toUpperCase(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              const SizedBox(height: 4),
              _buildReading(context, 'KUN', widget.state.kanji.kunYomi),
              const SizedBox(height: 4),
              _buildReading(context, 'ON', widget.state.kanji.onYomi),
              const SizedBox(height: 6),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    NA.t('kanji_mastery'),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Wrap(
                    spacing: 3,
                    runSpacing: 3,
                    children: [
                      for (var index = 0; index < 3; index++)
                        Container(
                          width: 14,
                          height: 8,
                          decoration: BoxDecoration(
                            color: index < _masteryCount
                                ? colorScheme.primary
                                : colorScheme.outlineVariant,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReading(BuildContext context, String label, String reading) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: colorScheme.onPrimaryContainer,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            reading,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSentenceCard(BuildContext context, PhraseAnswer answer) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final themeColors = theme.extension<NaleluThemeColors>();
    final key = _inputKey(answer);
    final value = widget.state.getUserInput(key);
    final isCorrect = value == answer.answer;
    final correctColor = widget.state.hintedAnswerKeys.contains(key)
        ? themeColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 14),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: colorScheme.shadow.withValues(alpha: 0.05),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          FuriganaText(
            fontSize: 19,
            textColor: colorScheme.onSurface,
            showFurigana: _showFurigana,
            furiTexts: answer.phraseParts,
            isCorrect: isCorrect,
            answer: answer.answer,
            correctColor: correctColor,
          ),
          if (_showTranslations) ...[
            const SizedBox(height: 2),
            Text(
              answer.translation,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodySmall?.copyWith(
                color: colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
          const SizedBox(height: 10),
          KanjiAnswerEntry(
            answer: answer.answer,
            value: value,
            hintLabel: NA.t('kanjiToHiragana'),
            usedHint: widget.state.hintedAnswerKeys.contains(key),
            hintedCorrectColor: themeColors?.hintedCorrect,
            onHintedCorrectColor: themeColors?.onHintedCorrect,
            onChanged: (newValue) =>
                _onAnswerChanged(key, newValue, answer.answer),
            onHintUsed: () => widget.state.hintedAnswerKeys.add(key),
          ),
        ],
      ),
    );
  }

  Widget _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final hasEnteredAnswer = _hasEnteredAnswer;
    final clearButtonStyle = FilledButton.styleFrom(
      backgroundColor: colorScheme.secondaryContainer,
      foregroundColor: colorScheme.onSecondaryContainer,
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
                        ? Navigator.of(context).maybePop
                        : widget.onNext,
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
