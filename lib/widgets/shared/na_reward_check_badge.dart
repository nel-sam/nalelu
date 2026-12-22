import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nrs_flutter_lib/widgets/n_reward_check_badge.dart';

/// Applies Nalelu's correct-answer colors to the shared reward badge.
class NaRewardCheckBadge extends StatelessWidget {
  const NaRewardCheckBadge({
    super.key,
    required this.size,
    required this.reduceMotion,
    this.usedHint = false,
    this.startDelay = Duration.zero,
  });

  final double size;
  final bool reduceMotion;
  final bool usedHint;
  final Duration startDelay;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final naleluColors = Theme.of(context).extension<NaleluThemeColors>();
    final badgeColor = usedHint
        ? naleluColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary;
    final checkColor = usedHint
        ? naleluColors?.onHintedCorrect ?? colorScheme.onSecondary
        : colorScheme.onTertiary;

    return NRewardCheckBadge(
      size: size,
      reduceMotion: reduceMotion,
      startDelay: startDelay,
      badgeColor: badgeColor,
      checkColor: checkColor,
    );
  }
}
