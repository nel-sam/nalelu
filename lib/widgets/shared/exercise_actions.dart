import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_hint_intro.dart';
import 'package:nalelu/state/guidance_flags.dart';
import 'package:nalelu/na_helpers.dart';

/// The button row of every exercise: Previous, Hint and Next.
/// A null callback disables its button; [showHint] removes Hint entirely, for
/// pages without hints.
///
/// With a [chart] button, that takes the middle of the row: Hint is a smaller
/// word without its icon and Next becomes a round button like Previous.
class ExerciseActions extends StatelessWidget {
  const ExerciseActions({
    super.key,
    required this.onPrevious,
    this.onHint,
    this.showHint = true,
    required this.onNext,
    required this.nextLabel,
    this.chart,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onHint;
  final bool showHint;
  final VoidCallback? onNext;
  final String nextLabel;

  /// Opens a reference chart; null when there is none to show.
  final Widget? chart;

  /// [onHint], except that the first tap ever explains hints and their cost
  /// first, so a curious tap can back out without using one.
  VoidCallback? _hintPressed(BuildContext context) {
    final onHint = this.onHint;
    if (onHint == null) return null;
    return () async {
      if (!GuidanceFlags.hintIntroSeen) {
        unawaited(GuidanceFlags.markHintIntroSeen());
        final useHint = await showNHintIntro(
          context,
          title: NA.t('hint_intro_title'),
          message: NA.t('hint_intro_message'),
          cancelLabel: NA.t('hint_intro_cancel'),
          confirmLabel: NA.t('hint_intro_confirm'),
        );
        if (!useHint) return;
      }
      onHint();
    };
  }

  static const _roundSize = 52.0;
  static const _hintMaxWidth = 80.0;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final chart = this.chart;
    return Row(
      children: [
        _buildRoundButton(
          context,
          label: NA.t('previous'),
          icon: Icons.skip_previous,
          onPressed: onPrevious,
        ),
        if (showHint) ...[
          const SizedBox(width: 10),
          // Sized to its label so the word is never cut; Next takes the rest.
          Tooltip(
            message: NA.t('hint'),
            child: chart != null
                ? _buildHintText(context)
                : FilledButton.tonalIcon(
                    onPressed: _hintPressed(context),
                    icon: const Icon(Icons.lightbulb_outline, size: 20),
                    label: Text(NA.t('hint_label')),
                    style: FilledButton.styleFrom(
                      backgroundColor: colors.primaryContainer,
                      foregroundColor: colors.onPrimaryContainer,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 14),
                    ),
                  ),
          ),
        ],
        if (chart != null) ...[
          const SizedBox(width: 10),
          Expanded(child: chart),
          const SizedBox(width: 10),
          _buildRoundButton(
            context,
            label: nextLabel,
            icon: Icons.skip_next,
            onPressed: onNext,
          ),
        ] else ...[
          const SizedBox(width: 10),
          Expanded(
            child: FilledButton(
              onPressed: onNext,
              style: FilledButton.styleFrom(
                backgroundColor: colors.primary,
                foregroundColor: colors.onPrimary,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Flexible(
                    child: Text(
                      nextLabel,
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
      ],
    );
  }

  /// Only the word, small enough to leave the chart button room; it shrinks
  /// when large text would make it wider than [_hintMaxWidth].
  Widget _buildHintText(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: _hintMaxWidth),
      child: SizedBox(
        height: _roundSize,
        child: FilledButton(
          onPressed: _hintPressed(context),
          style: FilledButton.styleFrom(
            backgroundColor: colors.primaryContainer,
            foregroundColor: colors.onPrimaryContainer,
            padding: const EdgeInsets.symmetric(horizontal: 14),
            textStyle: (theme.textTheme.labelLarge ?? const TextStyle())
                .copyWith(fontSize: 15, fontWeight: FontWeight.w800),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(NA.t('hint_label'), maxLines: 1),
          ),
        ),
      ),
    );
  }

  Widget _buildRoundButton(
    BuildContext context, {
    required String label,
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    final colors = Theme.of(context).colorScheme;
    return Tooltip(
      message: label,
      child: SizedBox.square(
        dimension: _roundSize,
        child: OutlinedButton(
          onPressed: onPressed,
          style: OutlinedButton.styleFrom(
            foregroundColor: colors.primary,
            side: BorderSide(color: colors.outlineVariant),
            shape: const CircleBorder(),
            padding: EdgeInsets.zero,
          ),
          child: Icon(icon),
        ),
      ),
    );
  }
}
