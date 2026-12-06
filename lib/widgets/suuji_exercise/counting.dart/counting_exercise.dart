import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/suuji/count/count_exercise_session.dart';
import 'package:nalelu/widgets/shared/ad_card.dart';
import 'package:nalelu/widgets/shared/exercise_reward_sheet.dart';
import 'package:nalelu/widgets/shared/home_button_wrapper.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise_state_area.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_button.dart';
import 'package:nrs_flutter_lib/widgets/n_footer_menu.dart';

class CountingExercise extends StatefulWidget {
  const CountingExercise({
    super.key,
    required this.numberOfCountingExercises,
  });

  final int numberOfCountingExercises;

  @override
  State<CountingExercise> createState() => _CountingExerciseState();
}

class _CountingExerciseState extends State<CountingExercise> {
  late final CountExerciseSession _session;
  bool _isLoading = true;
  bool _completionRewardPending = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    _session = CountExerciseSession(
      itemCount: widget.numberOfCountingExercises + 1,
    );
    unawaited(_loadSession());
  }

  Future<void> _loadSession() async {
    try {
      await _session.initialize();
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = null;
      });
    } on Exception {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = NA.t('count_progress_error');
      });
    }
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
                        : _loadError != null
                            ? _buildLoadError(context)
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

  Widget _buildLoadError(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              _loadError!,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge,
            ),
            const SizedBox(height: 12),
            FilledButton(
              onPressed: () {
                setState(() {
                  _isLoading = true;
                  _loadError = null;
                });
                unawaited(_loadSession());
              },
              child: Text(NA.t('retry')),
            ),
          ],
        ),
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
            onPrevious: () => _changeQuestion(_session.setPrevious),
            onClear: () {
              _session.clearInput();
              unawaited(_saveProgress());
            },
            onNext: () => _changeQuestion(_session.setNext),
            onAnswerChanged: _onAnswerChanged,
            onHintUsed: () {
              _session.markHintUsed();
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
    if (state.isCorrect &&
        !state.completionHandled &&
        !_completionRewardPending) {
      unawaited(_showCompletionReward());
    }
  }

  Future<void> _showCompletionReward() async {
    _completionRewardPending = true;
    _session.markCompleted();
    await _saveProgress();
    if (!mounted) {
      _completionRewardPending = false;
      return;
    }

    final shouldContinue = await showExerciseRewardSheet(
      context: context,
      message: NA.t('counting_correct_message'),
      actionLabel: NA.t('next'),
      usedHint: false,
    );
    _completionRewardPending = false;
    if (shouldContinue == true && mounted) {
      _changeQuestion(_session.setNext);
    }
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
