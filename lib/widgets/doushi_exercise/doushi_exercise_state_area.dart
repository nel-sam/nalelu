import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/lang_data/doushi.dart' show JWord;
import 'package:nalelu/na_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_answer.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/state/doushi/doushi_exercise_state.dart';
import 'package:nalelu/state/doushi/doushi_study_store.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_answer_cell.dart';
import 'package:nalelu/widgets/doushi_exercise/verb_chart.dart';
import 'package:nalelu/widgets/shared/exercise_header_toggle.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DoushiExerciseStateArea extends StatefulWidget {
  const DoushiExerciseStateArea({
    super.key,
    required this.state,
    required this.masteryCount,
    required this.isLastVerb,
    required this.onResult,
    required this.onPrevious,
    required this.onNextVerb,
  });

  final DoushiExerciseState state;
  final int masteryCount;
  final bool isLastVerb;

  /// Saves the verb's result: once, on completion or on Next.
  final Future<ItemProgress> Function(StudyResult result) onResult;
  final VoidCallback onPrevious;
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

  // One key per form: sharing one would carry the input's focus and state over
  // to the next form instead of replacing it.
  final Map<String, GlobalKey<NUniversalTextInputState>> _inputKeys = {};

  List<DoushiPracticeForm> get _forms => widget.state.forms;

  DoushiPracticeForm get _activeForm => _forms.firstWhere(
        (form) => form.key == widget.state.activeFormKey,
        orElse: () => _forms.first,
      );

  GlobalKey<NUniversalTextInputState> _inputKey(String fieldKey) =>
      _inputKeys.putIfAbsent(fieldKey, GlobalKey.new);

  int get _completedFormCount => _forms.where(_isCorrect).length;

  bool get _allFormsCorrect =>
      _forms.isNotEmpty && _completedFormCount == _forms.length;

  @override
  void initState() {
    super.initState();
    _masteryCount = widget.masteryCount.clamp(0, masteryThreshold);
    unawaited(_loadSettings());
  }

  @override
  void didUpdateWidget(DoushiExerciseStateArea oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.state != widget.state) {
      _masteryCount = widget.masteryCount.clamp(0, masteryThreshold);
      _autofocusActiveForm = false;
      _completionWritePending = false;
      _inputKeys.clear();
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

  /// Saves the result of a verb left with Next, unless it has one. This
  /// area is replaced by the next verb's, so errors go to the messenger.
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
        SnackBar(content: Text(NA.t('doushi_progress_save_error'))),
      );
    }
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
      NUniversalTextInputStatus.correct;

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
      if (status == NUniversalTextInputStatus.correct) {
        final nextForm = _nextUnsolvedForm(form.key);
        if (nextForm != null) {
          widget.state.activeFormKey = nextForm.key;
          // A hint can finish a form with the keyboard closed; keep it closed.
          _autofocusActiveForm =
              _inputKey(form.key).currentState?.hasFocus ?? false;
        } else {
          _autofocusActiveForm = false;
        }
      }
    });
    if (status == NUniversalTextInputStatus.correct && _allFormsCorrect) {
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

    if (!mounted) return;
    setState(() {
      attempt.completionHandled = true;
      _completionWritePending = false;
      _masteryCount = count.clamp(0, masteryThreshold);
      _autofocusActiveForm = false;
    });

    final message = wasMastered && count < masteryThreshold
        ? NA.t(
            'mastery_dropped',
            inserts: [count.toString(), masteryThreshold.toString()],
          )
        : switch (attempt.outcome) {
            NAttemptOutcome.hinted => NA.t('hint_used_mastery_unchanged'),
            NAttemptOutcome.corrected => NA.t('doushi_imperfect_message'),
            NAttemptOutcome.perfect => NA.t(
                count >= masteryThreshold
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
      answers: [
        for (final form in _forms)
          NRewardAnswer(
            label: '${NA.t(form.isPositive ? 'positive' : 'negative')} '
                '${NA.t(form.tenseKey)}',
            answer: _rewardAnswer(form.answer),
          ),
      ],
    );
    if (shouldContinue == true && mounted) widget.onNextVerb();
  }

  /// The kanji spelling with its kana, or the kana alone.
  static String _rewardAnswer(JWord word) =>
      word.kanjiWord.isEmpty || word.kanjiWord == word.kanaWord
          ? word.kanaWord
          : '${word.kanjiWord} (${word.kanaWord})';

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

    final card = NaHeroCard(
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
    return Stack(
      children: [
        card,
        Positioned(
          top: 4,
          right: 4,
          child: IconButton(
            onPressed: _openVerbChart,
            tooltip: NA.t('verbChart'),
            icon: const Icon(Icons.info_outline),
            color: colorScheme.inversePrimary,
          ),
        ),
      ],
    );
  }

  /// Every form of the verb on screen.
  void _openVerbChart() {
    FocusManager.instance.primaryFocus?.unfocus();
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => VerbChart(doushi: widget.state.doushi),
      ),
    );
  }

  Widget _buildActiveQuestion(BuildContext context) {
    final form = _activeForm;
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
          inputKey: _inputKey(form.key),
          fieldKey: form.key,
          value: widget.state.getUserInput(form.key),
          correctValues: widget.state.correctValues(form),
          onChanged: (value) => _onAnswerChanged(form, value),
          autofocus: _autofocusActiveForm,
          beckon: true,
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

  Widget _buildActions() {
    final activeForm = _activeForm;
    return Padding(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 12),
      child: ExerciseActions(
        // Going back is free; only Next counts as leaving the verb.
        onPrevious: () {
          FocusManager.instance.primaryFocus?.unfocus();
          _autofocusActiveForm = false;
          widget.onPrevious();
        },
        onHint: widget.state.attempt.completionHandled || _isCorrect(activeForm)
            ? null
            : () => _inputKey(activeForm.key).currentState?.giveHint(),
        onNext: () {
          setState(() {
            widget.state.attempt.leaveQuestion(widget.state.answerFields);
            _autofocusActiveForm = false;
          });
          // Moving on counts as a result; one being saved on completion is
          // enough.
          if (!_completionWritePending) unawaited(_recordSkipped());
          FocusManager.instance.primaryFocus?.unfocus();
          widget.onNextVerb();
        },
        nextLabel: NA.t(widget.isLastVerb ? 'finish_session' : 'next_verb'),
      ),
    );
  }
}
