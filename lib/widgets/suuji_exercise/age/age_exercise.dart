import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/state/exercise_nav_notifier.dart';
import 'package:nalelu/state/suuji/age/age_exercise_state.dart';
import 'package:nalelu/widgets/shared/coach_tip_numbers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/answer_attempt.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_coach_tip_sheet.dart';
import 'package:nalelu/widgets/shared/na_exercise_reward_sheet.dart';
import 'package:nalelu/widgets/suuji_exercise/age/age_exercise_state_area.dart';
import 'package:nalelu/widgets/suuji_exercise/number_chart/number_chart.dart';
import 'package:nalelu/widgets/shared/na_chart_button.dart';
import 'package:provider/provider.dart';

class AgeExercise extends StatelessWidget {
  final int numberOfAgeExercises;

  const AgeExercise({
    super.key,
    required this.numberOfAgeExercises,
  });
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusManager.instance.primaryFocus?.unfocus(),
      child: ChangeNotifierProvider<ExerciseNavNotifier>(
        create: (_) => ExerciseNavNotifier(
          exerciseType: ExerciseType.age,
          maxExerciseCount: numberOfAgeExercises - 1,
        ),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          body: SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: Consumer<ExerciseNavNotifier>(
                    builder: (context, nav, child) {
                      final state = nav.getActive();
                      return SingleChildScrollView(
                        padding: const EdgeInsets.fromLTRB(24, 8, 24, 16),
                        child: Column(
                          children: [
                            _buildHeader(context, nav),
                            const SizedBox(height: 12),
                            _buildProgress(context, nav),
                            const SizedBox(height: 18),
                            _buildInstruction(context),
                            const SizedBox(height: 14),
                            _buildHero(context, state.age, state.kanjiAge),
                            const SizedBox(height: 16),
                            AgeExerciseStateArea(
                              key: ValueKey('age-state-${nav.currentIndex}'),
                              state: state,
                              canGoPrevious: nav.currentIndex > 0,
                              isLast: nav.isLast,
                              onPrevious: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                nav.setPrevious();
                              },
                              onClear: () {
                                FocusManager.instance.primaryFocus?.unfocus();
                                nav.clearInput();
                              },
                              onNext: () => _goNext(context, nav, state),
                              onAnswerChanged: (value) {
                                state.updateAge(value);
                                unawaited(
                                  _checkCompletion(context, nav, state),
                                );
                              },
                              onHintUsed: () {},
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 10),
                  child: NaChartButton(
                    text: NA.t('numberChart'),
                    chart: (_) => const NumberChart(),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context, ExerciseNavNotifier nav) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        IconButton(
          onPressed: () => Navigator.of(context).maybePop(),
          tooltip: MaterialLocalizations.of(context).backButtonTooltip,
          icon: const Icon(Icons.arrow_back),
          constraints: const BoxConstraints.tightFor(width: 40, height: 48),
          padding: EdgeInsets.zero,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            NA.t('age'),
            style: theme.textTheme.titleLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: colors.surfaceContainerLow,
            border: Border.all(color: colors.outlineVariant),
            borderRadius: BorderRadius.circular(24),
          ),
          child: Text(
            '${nav.currentIndex + 1} / ${nav.itemCount}',
            style: theme.textTheme.labelLarge?.copyWith(
              color: colors.onSurface,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildProgress(BuildContext context, ExerciseNavNotifier nav) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        for (var index = 0; index < nav.itemCount; index++)
          Expanded(
            child: Container(
              key: ValueKey('age-progress-$index'),
              height: 8,
              margin:
                  EdgeInsets.only(right: index == nav.itemCount - 1 ? 0 : 4),
              decoration: BoxDecoration(
                color: index <= nav.currentIndex
                    ? colors.secondary
                    : colors.outlineVariant,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildInstruction(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Row(
      children: [
        Container(
          width: 44,
          height: 44,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.primary,
            shape: BoxShape.circle,
          ),
          child: Text(
            '師',
            style: theme.textTheme.titleMedium?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
            decoration: BoxDecoration(
              color: colors.surfaceContainerLow,
              borderRadius: BorderRadius.circular(20),
            ),
            child: FuriganaText(
              fontSize: 14,
              textColor: colors.onSurface,
              boldText: true,
              furiTexts: [
                FuriText(text: '何', furigana: 'なん'),
                FuriText(text: '歳', furigana: 'さい'),
                FuriText(text: 'ですか'),
              ],
            ),
          ),
        ),
        const SizedBox(width: 8),
        IconButton(
          onPressed: () => showNaCoachTipSheet(
            context: context,
            title: NA.t('age'),
            description: NA.t('ageDesc'),
            numbers: CoachTipNumbers.sino,
          ),
          tooltip: NA.t('information'),
          icon: const Icon(Icons.info_outline),
          style: IconButton.styleFrom(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
          ),
        ),
      ],
    );
  }

  Widget _buildHero(BuildContext context, int age, String kanjiAge) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return NaHeroCard(
      key: const ValueKey('age-balloons-hero'),
      child: SizedBox(
        height: 302,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              height: 190,
              child: _FloatingBalloons(age: age),
            ),
            Text(
              kanjiAge,
              style: theme.textTheme.displaySmall?.copyWith(
                color: colors.onPrimary,
                fontWeight: FontWeight.w900,
                height: 1,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              NA.t('write_reading_in_hiragana'),
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.primaryContainer,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _goNext(
    BuildContext context,
    ExerciseNavNotifier nav,
    AgeExerciseState state,
  ) {
    state.attempt.leaveQuestion([state.answerField]);
    FocusManager.instance.primaryFocus?.unfocus();
    if (nav.isLast) {
      Navigator.of(context).maybePop();
    } else {
      nav.setNext();
    }
  }

  Future<void> _checkCompletion(
    BuildContext context,
    ExerciseNavNotifier nav,
    AgeExerciseState state,
  ) async {
    if (!state.isCorrect || state.attempt.completionHandled) return;
    state.attempt.completionHandled = true;
    await Future<void>.value();
    if (!context.mounted || !identical(nav.getActive(), state)) return;
    FocusManager.instance.primaryFocus?.unfocus();
    final shouldContinue = await showNaExerciseRewardSheet(
      context: context,
      message: NA.t(switch (state.attempt.outcome) {
        AttemptOutcome.hinted => 'age_hint_used_message',
        AttemptOutcome.corrected => 'age_corrected_message',
        AttemptOutcome.perfect => 'age_correct_message',
      }),
      actionLabel: NA.t(nav.isLast ? 'finish_session' : 'next'),
      usedHint: state.attempt.usedHint,
    );
    if (shouldContinue == true && context.mounted) {
      _goNext(context, nav, state);
    }
  }
}

class _FloatingBalloons extends StatefulWidget {
  const _FloatingBalloons({required this.age});

  final int age;

  @override
  State<_FloatingBalloons> createState() => _FloatingBalloonsState();
}

class _FloatingBalloonsState extends State<_FloatingBalloons>
    with TickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final drift = (_controller.value - 0.5) * 8;
        return Stack(
          alignment: Alignment.topCenter,
          children: [
            Positioned(
              left: 42 - drift,
              bottom: 46,
              child: _Balloon(
                color: colors.primaryContainer,
                size: 68,
                foreground: colors.onPrimaryContainer,
                showAge: false,
              ),
            ),
            Positioned(
              top: 18 + drift,
              child: _Balloon(
                color: colors.primary,
                size: 118,
                foreground: colors.onPrimary,
                age: widget.age,
              ),
            ),
            Positioned(
              right: 42 + drift,
              bottom: 46,
              child: _Balloon(
                color: colors.secondary,
                size: 68,
                // Only the string uses this (no age shown); it has to read
                // against the dark hero card.
                foreground: colors.secondary,
                showAge: false,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _Balloon extends StatelessWidget {
  const _Balloon({
    required this.color,
    required this.size,
    required this.foreground,
    this.age,
    this.showAge = true,
  });

  final Color color;
  final double size;
  final Color foreground;
  final int? age;
  final bool showAge;

  /// The body is a little taller than wide, plus the knot underneath.
  static const _heightRatio = 1.22;
  static const _knotSize = 5.0;

  @override
  Widget build(BuildContext context) {
    final bodyHeight = size * _heightRatio;
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        CustomPaint(
          size: Size(size, bodyHeight + _knotSize),
          painter: _BalloonPainter(
            color: color,
            highlight: Theme.of(context).colorScheme.onPrimary,
            knotSize: _knotSize,
          ),
          child: SizedBox(
            width: size,
            // The age sits in the round upper part, above the taper.
            height: bodyHeight * 0.92,
            child: showAge
                ? Center(
                    child: Text(
                      '${age ?? ''}',
                      style:
                          Theme.of(context).textTheme.displayMedium?.copyWith(
                                color: foreground,
                                fontWeight: FontWeight.w900,
                              ),
                    ),
                  )
                : null,
          ),
        ),
        CustomPaint(
          size: const Size(2, 54),
          painter: _BalloonStringPainter(foreground),
        ),
      ],
    );
  }
}

/// A balloon: a body wider at the top that tapers to a knot, a soft glow,
/// and a spot of [highlight] near the top left like light on the rubber.
class _BalloonPainter extends CustomPainter {
  const _BalloonPainter({
    required this.color,
    required this.highlight,
    required this.knotSize,
  });

  final Color color;
  final Color highlight;
  final double knotSize;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height - knotSize;

    final body = Path()
      ..moveTo(w / 2, 0)
      ..cubicTo(w * 0.78, 0, w, h * 0.18, w, h * 0.42)
      ..cubicTo(w, h * 0.68, w * 0.7, h * 0.9, w / 2, h)
      ..cubicTo(w * 0.3, h * 0.9, 0, h * 0.68, 0, h * 0.42)
      ..cubicTo(0, h * 0.18, w * 0.22, 0, w / 2, 0)
      ..close();

    final knot = Path()
      ..moveTo(w / 2, h - 1)
      ..lineTo(w / 2 + knotSize, h + knotSize)
      ..lineTo(w / 2 - knotSize, h + knotSize)
      ..close();

    canvas.drawPath(
      body,
      Paint()
        ..color = color.withValues(alpha: 0.28)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
    );
    final fill = Paint()..color = color;
    canvas.drawPath(body, fill);
    canvas.drawPath(knot, fill);

    // Tilted oval reflection on the upper left of the body.
    canvas.save();
    canvas.translate(w * 0.3, h * 0.24);
    canvas.rotate(-0.5);
    canvas.drawOval(
      Rect.fromCenter(center: Offset.zero, width: w * 0.13, height: h * 0.22),
      Paint()..color = highlight.withValues(alpha: 0.35),
    );
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _BalloonPainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.highlight != highlight ||
      oldDelegate.knotSize != knotSize;
}

class _BalloonStringPainter extends CustomPainter {
  const _BalloonStringPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color.withValues(alpha: 0.7)
      ..strokeWidth = 1.5
      ..style = PaintingStyle.stroke;
    final path = Path()
      ..moveTo(size.width / 2, 0)
      ..cubicTo(0, size.height * 0.35, size.width, size.height * 0.65,
          size.width / 2, size.height);
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant _BalloonStringPainter oldDelegate) =>
      oldDelegate.color != color;
}
