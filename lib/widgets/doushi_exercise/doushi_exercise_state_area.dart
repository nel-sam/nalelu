import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_answer_cell.dart';
import 'package:nalelu/widgets/shared/exercise_header_toggle.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DoushiExerciseStateArea extends StatefulWidget {
  const DoushiExerciseStateArea({
    super.key,
    required this.state,
    required this.masteryCount,
    required this.isLastVerb,
    required this.onSeen,
    required this.onCompleted,
    required this.onPrevious,
    required this.onClear,
    required this.onNextVerb,
  });

  final DoushiExerciseState state;
  final int masteryCount;
  final bool isLastVerb;
  final Future<void> Function() onSeen;
  final Future<int> Function() onCompleted;
  final VoidCallback onPrevious;
  final VoidCallback onClear;
  final VoidCallback onNextVerb;

  @override
  State<DoushiExerciseStateArea> createState() =>
      _DoushiExerciseStateAreaState();
}

class _DoushiExerciseStateAreaState extends State<DoushiExerciseStateArea> {
  bool _showTranslations = true;
  bool _showFurigana = true;
  bool _autofocusActiveForm = false;
  bool _completionWritePending = false;
  late int _masteryCount;

  List<DoushiPracticeForm> get _forms => widget.state.forms;

  int get _completedFormCount => _forms.where(_isCorrect).length;

  bool get _allFormsCorrect =>
      _forms.isNotEmpty && _completedFormCount == _forms.length;

  bool get _hasEnteredAnswer =>
      widget.state.userInput.values.any((value) => value.trim().isNotEmpty);

  @override
  void initState() {
    super.initState();
    _masteryCount = widget.masteryCount.clamp(0, 3);
    unawaited(_loadSettings());
    unawaited(_markSeen());
  }

  @override
  void didUpdateWidget(DoushiExerciseStateArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _masteryCount = widget.masteryCount.clamp(0, 3);
      _autofocusActiveForm = false;
      _completionWritePending = false;
      unawaited(_markSeen());
    }
  }

  Future<void> _markSeen() async {
    try {
      await widget.onSeen();
    } on Exception {
      if (mounted) _showSaveError();
    }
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
      if (mounted) _showSettingsError();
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
        _showSettingsError();
      }
    } on Exception {
      if (mounted) _showSettingsError();
    }
  }

  void _showSettingsError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(NA.t('doushi_settings_error'))),
    );
  }

  void _showSaveError() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(NA.t('doushi_progress_save_error'))),
    );
  }

  bool _isCorrect(DoushiPracticeForm form) =>
      universalTextInputStatus(
        value: widget.state.getUserInput(form.key),
        correctValues: widget.state.correctValues(form),
      ) ==
      UniversalTextInputStatus.correct;

  void _selectForm(DoushiPracticeForm form) {
    final isCorrect = _isCorrect(form);
    setState(() {
      if (widget.state.activeFormKey != form.key) _leaveActiveForm();
      widget.state.activeFormKey = form.key;
      _autofocusActiveForm = !isCorrect;
    });
    if (isCorrect) FocusManager.instance.primaryFocus?.unfocus();
    _tryRecordCompletion();
  }

  // The active input is replaced rather than unfocused when switching forms,
  // so leaving it is recorded here instead of relying on focus.
  void _leaveActiveForm() {
    for (final form in _forms) {
      if (form.key == widget.state.activeFormKey) {
        widget.state.attempt.leaveField(widget.state.answerField(form));
        return;
      }
    }
  }

  void _onAnswerChanged(DoushiPracticeForm form, String value) {
    if (widget.state.attempt.completionHandled) return;
    final status = universalTextInputStatus(
      value: value,
      correctValues: widget.state.correctValues(form),
    );

    setState(() {
      widget.state.updateUserInput(form.key, value);
      if (status == UniversalTextInputStatus.correct) {
        final nextForm = _nextUnsolvedForm(form.key);
        if (nextForm != null) {
          widget.state.activeFormKey = nextForm.key;
          _autofocusActiveForm = true;
        } else {
          _autofocusActiveForm = false;
        }
      }
    });
    if (status == UniversalTextInputStatus.correct && _allFormsCorrect) {
      FocusManager.instance.primaryFocus?.unfocus();
    }
    _tryRecordCompletion();
  }

  DoushiPracticeForm? _nextUnsolvedForm(String currentFormKey) {
    if (_forms.length < 2) return null;
    final currentIndex =
        _forms.indexWhere((form) => form.key == currentFormKey);
    if (currentIndex < 0) return null;

    for (var offset = 1; offset < _forms.length; offset++) {
      final form = _forms[(currentIndex + offset) % _forms.length];
      if (!_isCorrect(form)) return form;
    }
    return null;
  }

  void _tryRecordCompletion() {
    if (!_allFormsCorrect ||
        widget.state.attempt.completionHandled ||
        _completionWritePending) {
      return;
    }
    _completionWritePending = true;
    unawaited(_recordCompletion());
  }

  Future<void> _recordCompletion() async {
    late int completedPracticeCount;
    final attempt = widget.state.attempt;
    try {
      completedPracticeCount = attempt.countsTowardMastery && _masteryCount < 3
          ? await widget.onCompleted()
          : _masteryCount;
    } on Exception {
      _completionWritePending = false;
      if (mounted) _showSaveError();
      return;
    }

    if (!mounted) return;
    setState(() {
      attempt.completionHandled = true;
      _completionWritePending = false;
      _masteryCount = completedPracticeCount.clamp(0, 3);
      _autofocusActiveForm = false;
    });

    final message = switch (attempt.outcome) {
      AttemptOutcome.hinted => NA.t('hint_used_mastery_unchanged'),
      AttemptOutcome.corrected => NA.t('doushi_imperfect_message'),
      AttemptOutcome.perfect => NA.t(
          completedPracticeCount >= 3
              ? 'doushi_mastered_message'
              : 'doushi_complete_message',
          inserts: [
            _forms.length.toString(),
            widget.state.doushi.infinitive,
          ],
        ),
    };
    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: message,
      actionLabel: NA.t(widget.isLastVerb ? 'finish_session' : 'next_verb'),
      usedHint: attempt.usedHint,
    );
    if (shouldContinue == true && mounted) widget.onNextVerb();
  }

  void _clearAnswers() {
    FocusManager.instance.primaryFocus?.unfocus();
    widget.onClear();
    setState(() => _autofocusActiveForm = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 4, 24, 8),
          child: _buildHeader(context),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildVerbCard(context),
        ),
        const SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: _buildActiveQuestion(context),
        ),
        const SizedBox(height: 12),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
            child: _buildFormGrid(context),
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
            NA.t('verbs'),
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

  Widget _buildVerbCard(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return NaHeroCard(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minHeight: 91),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            FuriganaText(
              fontSize: 30,
              textColor: colorScheme.inversePrimary,
              showFurigana: _showFurigana,
              furiTexts: widget.state.doushi.casual.present.toFuriTexts(),
            ),
            if (_showTranslations)
              Transform.translate(
                offset: const Offset(0, -4),
                child: Text(
                  widget.state.doushi.translation,
                  style: theme.textTheme.titleSmall?.copyWith(
                    color: colorScheme.onInverseSurface,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  NA.t('mastery'),
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onInverseSurface,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(width: 8),
                NaMasteryDashes(
                  completedCount: _masteryCount,
                  segmentWidth: 18,
                  segmentHeight: 7,
                  spacing: 4,
                  filledColor: colorScheme.inversePrimary,
                  emptyColor:
                      colorScheme.onInverseSurface.withValues(alpha: 0.25),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActiveQuestion(BuildContext context) {
    final form = _forms.firstWhere(
      (form) => form.key == widget.state.activeFormKey,
      orElse: () => _forms.first,
    );
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text(
            '${NA.t(form.isPositive ? 'positive' : 'negative')} '
            '${NA.t(form.tenseKey)}',
            style: theme.textTheme.labelMedium?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(height: 6),
        NaUniversalTextInputWrapper(
          key: ValueKey('${widget.state.doushi.infinitive}:${form.key}'),
          attempt: widget.state.attempt,
          fieldKey: form.key,
          value: widget.state.getUserInput(form.key),
          correctValues: widget.state.correctValues(form),
          onChanged: (value) => _onAnswerChanged(form, value),
          autofocus: _autofocusActiveForm,
        ),
      ],
    );
  }

  Widget _buildFormGrid(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    const tenseKeys = [
      'present',
      'past',
      'presentProgressive',
      'teform',
    ];
    final availableTenses = tenseKeys
        .where((tense) => _forms.any((form) => form.tenseKey == tense))
        .toList();

    return Column(
      children: [
        Row(
          children: [
            SizedBox(
              width: 70,
              child: Text(
                '$_completedFormCount / ${_forms.length}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.primary,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
            Expanded(child: _columnHeading(context, NA.t('positive'))),
            const SizedBox(width: 8),
            Expanded(child: _columnHeading(context, NA.t('negative'))),
          ],
        ),
        const SizedBox(height: 6),
        for (final tense in availableTenses) ...[
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: 70,
                child: Text(
                  NA.t(tense),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.labelSmall?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              Expanded(
                child: _buildFormCell(
                  context,
                  _formFor(tense, isPositive: true),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: _buildFormCell(
                  context,
                  _formFor(tense, isPositive: false),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
        ],
      ],
    );
  }

  Widget _columnHeading(BuildContext context, String label) {
    return Text(
      label.toUpperCase(),
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.labelSmall?.copyWith(
            color: Theme.of(context).colorScheme.primary,
            fontWeight: FontWeight.w900,
            letterSpacing: 0.6,
          ),
    );
  }

  DoushiPracticeForm? _formFor(String tense, {required bool isPositive}) {
    for (final form in _forms) {
      if (form.tenseKey == tense && form.isPositive == isPositive) return form;
    }
    return null;
  }

  Widget _buildFormCell(BuildContext context, DoushiPracticeForm? form) {
    if (form == null) return const SizedBox(height: 44);
    return DoushiAnswerCell(
      key: ValueKey('doushi-cell-${form.key}'),
      answer: form.answer.kanaWord,
      isSolved: _isCorrect(form),
      isHinted: widget.state.attempt.isHinted(form.key),
      isSelected: widget.state.activeFormKey == form.key,
      reduceMotion: MediaQuery.of(context).disableAnimations,
      onTap: () => _selectForm(form),
    );
  }

  Widget _buildActions(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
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
                // Going back is free; only Next counts as leaving the verb.
                onPressed: () {
                  FocusManager.instance.primaryFocus?.unfocus();
                  _autofocusActiveForm = false;
                  widget.onPrevious();
                },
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
              opacity: _hasEnteredAnswer ? 1 : 0.45,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final onPressed = _hasEnteredAnswer ? _clearAnswers : null;
                  if (constraints.maxWidth < 112) {
                    return Tooltip(
                      message: NA.t('clear'),
                      child: FilledButton.tonal(
                        onPressed: onPressed,
                        style: clearButtonStyle,
                        child: const Icon(Icons.refresh),
                      ),
                    );
                  }
                  return FilledButton.tonalIcon(
                    onPressed: onPressed,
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
            child: FilledButton(
              onPressed: () {
                setState(() {
                  widget.state.attempt.leaveQuestion(widget.state.answerFields);
                  _autofocusActiveForm = false;
                });
                FocusManager.instance.primaryFocus?.unfocus();
                widget.onNextVerb();
              },
              style: FilledButton.styleFrom(
                backgroundColor: colorScheme.primary,
                foregroundColor: colorScheme.onPrimary,
                padding: const EdgeInsets.symmetric(vertical: 14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      NA.t(widget.isLastVerb ? 'finish_session' : 'next_verb'),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(width: 8),
                  const Icon(Icons.arrow_forward, size: 20),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
