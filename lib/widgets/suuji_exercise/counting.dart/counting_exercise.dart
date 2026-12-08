import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/state/suuji/count/count_exercise_session.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/home_button_wrapper.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_button.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_menu.dart';

class CountingExercise extends StatefulWidget {
  const CountingExercise({super.key});

  static const itemCount = 12;

  @override
  State<CountingExercise> createState() => _CountingExerciseState();
}

class _CountingExerciseState extends State<CountingExercise> {
  late final CountExerciseSession _session;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _session = CountExerciseSession(
      itemCount: CountingExercise.itemCount,
    );
    unawaited(_loadSession());
  }

  Future<void> _loadSession() async {
    await _session.initialize();
    if (!mounted) return;
    setState(() => _isLoading = false);
    // Saved data is only kept for analytics, so a failed save must not block
    // practice; _saveProgress reports it with a snackbar instead.
    unawaited(_saveProgress());
  }

  Future<void> _saveProgress() async {
    try {
      await _session.save();
    } on Exception {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(NA.t('count_progress_error'))),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: AnimatedBuilder(
        animation: _session,
        builder: (context, child) {
          return Scaffold(
            resizeToAvoidBottomInset: false,
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: _isLoading
                        ? const Center(child: CircularProgressIndicator())
                        : _buildExercise(context),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(24, 8, 24, 10),
                    child: NFooterMenu(
                      buttons: [
                        HomeButtonWrapper(),
                        NFooterButton(
                          text: NA.t('numberChart'),
                          icon: Icons.list,
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => NumberChart(),
                              ),
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildExercise(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
      child: Column(
        children: [
          _buildHeader(context),
          const SizedBox(height: 12),
          _buildProgress(context),
          const SizedBox(height: 18),
          CountingExerciseStateArea(
            state: _session.activeState,
            canGoPrevious: _session.canGoPrevious,
            isLast: _session.isLast,
            onPrevious: () => _changeQuestion(_session.setPrevious),
            onClear: () {
              _session.clearInput();
              unawaited(_saveProgress());
            },
            onNext: _goNext,
            onAnswerChanged: _onAnswerChanged,
            onHintUsed: () {
              setState(() {});
              unawaited(_saveProgress());
            },
          ),
        ],
      ),
    );
  }

  void _onAnswerChanged(String value) {
    _session.updateAnswer(value);
    unawaited(_saveProgress());

    final state = _session.activeState;
    if (state.isCorrect && !state.attempt.completionHandled) {
      unawaited(_showCompletionReward());
    }
  }

  Future<void> _showCompletionReward() async {
    final state = _session.activeState;
    // Marked synchronously so repeated onChanged calls can't open a second
    // sheet, and the sheet opens before the user can navigate away.
    _session.markCompleted();
    unawaited(_saveProgress());

    // Let the input finish handling the change (a hint tap refocuses the
    // field) before the sheet takes focus.
    await Future<void>.value();
    if (!mounted || _session.activeState != state) return;
    FocusManager.instance.primaryFocus?.unfocus();

    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: NA.t(switch (state.attempt.outcome) {
        AttemptOutcome.hinted => 'counting_hint_used_message',
        AttemptOutcome.corrected => 'counting_corrected_message',
        AttemptOutcome.perfect => 'counting_correct_message',
      }),
      actionLabel: NA.t(_session.isLast ? 'finish_session' : 'next'),
      usedHint: state.attempt.usedHint,
    );
    if (shouldContinue == true && mounted) _goNext();
  }

  void _goNext() {
    if (_session.isLast) {
      FocusManager.instance.primaryFocus?.unfocus();
      Navigator.of(context).maybePop();
      return;
    }
    _changeQuestion(_session.setNext);
  }

  void _changeQuestion(VoidCallback changeQuestion) {
    FocusManager.instance.primaryFocus?.unfocus();
    changeQuestion();
    unawaited(_saveProgress());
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
          constraints: const BoxConstraints.tightFor(width: 40, height: 48),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            NA.t('counting'),
            style: theme.textTheme.titleLarge?.copyWith(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: colorScheme.surfaceContainerLow,
            border: Border.all(color: colorScheme.outlineVariant),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            '${_session.currentIndex + 1} / ${_session.itemCount}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colorScheme.onPrimaryContainer,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgress(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        for (var index = 0; index < _session.itemCount; index++)
          Expanded(
            child: Container(
              key: ValueKey('counting-progress-$index'),
              height: 8,
              margin: EdgeInsets.only(
                right: index == _session.itemCount - 1 ? 0 : 4,
              ),
              decoration: BoxDecoration(
                color: index <= _session.currentIndex
                    ? colorScheme.secondary
                    : colorScheme.outlineVariant,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
      ],
    );
  }
}
