import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nrs_flutter_lib/widgets/n_hint_intro.dart';
import 'package:nalelu/state/guidance_flags.dart';
import 'package:nalelu/na_helpers.dart';

/// The button row of every exercise: Previous, Hint and Next.
/// A null callback disables its button; [showHint] removes Hint entirely, for
/// pages without hints.
class ExerciseActions extends StatelessWidget {
  const ExerciseActions({
    super.key,
    required this.onPrevious,
    this.onHint,
    this.showHint = true,
    required this.onNext,
    required this.nextLabel,
  });

  final VoidCallback? onPrevious;
  final VoidCallback? onHint;
  final bool showHint;
  final VoidCallback? onNext;
  final String nextLabel;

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

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Row(
      children: [
        Tooltip(
          message: NA.t('previous'),
          child: SizedBox(
            width: 52,
            height: 52,
            child: OutlinedButton(
              onPressed: onPrevious,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.primary,
                side: BorderSide(color: colors.outlineVariant),
                shape: const CircleBorder(),
                padding: EdgeInsets.zero,
              ),
              child: const Icon(Icons.skip_previous),
            ),
          ),
        ),
        if (showHint) ...[
          const SizedBox(width: 10),
          // Sized to its label so the word is never cut; Next takes the rest.
          Tooltip(
            message: NA.t('hint'),
            child: FilledButton.tonalIcon(
              onPressed: _hintPressed(context),
              icon: const Icon(Icons.lightbulb_outline, size: 20),
              label: Text(NA.t('hint_label')),
              style: FilledButton.styleFrom(
                backgroundColor: colors.primaryContainer,
                foregroundColor: colors.onPrimaryContainer,
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              ),
            ),
          ),
        ],
        const SizedBox(width: 10),
        Expanded(
          child: FilledButton(
            onPressed: onNext,
            style: FilledButton.styleFrom(
              backgroundColor: colors.primary,
              foregroundColor: colors.onPrimary,
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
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
    );
  }
}
