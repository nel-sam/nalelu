import 'package:material_ui/material_ui.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';

class DoushiAnswerCell extends StatelessWidget {
  const DoushiAnswerCell({
    super.key,
    required this.answer,
    required this.isSolved,
    required this.isHinted,
    required this.isSelected,
    required this.reduceMotion,
    required this.onTap,
  });

  final String answer;
  final bool isSolved;
  final bool isHinted;
  final bool isSelected;
  final bool reduceMotion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final themeColors = theme.extension<NaleluThemeColors>();
    final correctColor = isHinted
        ? themeColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary;
    final correctCheckColor = isHinted
        ? themeColors?.onHintedCorrect ?? colorScheme.onSecondary
        : colorScheme.onTertiary;
    final cellColor = isSolved
        ? isHinted
            ? colorScheme.secondaryContainer
            : colorScheme.tertiaryContainer
        : colorScheme.surfaceContainerLow;
    final borderColor = isSolved
        ? correctColor
        : isSelected
            ? colorScheme.secondary
            : colorScheme.outlineVariant;
    final textColor = isSolved
        ? isHinted
            ? correctColor
            : colorScheme.onTertiaryContainer
        : colorScheme.secondary;

    return SizedBox(
      height: 44,
      child: Material(
        color: cellColor,
        borderRadius: BorderRadius.circular(14),
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(14),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Container(
                width: double.infinity,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                    color: borderColor,
                    width: isSelected ? 2 : 1,
                  ),
                ),
                child: Text(
                  isSolved ? answer : '?',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (isSolved)
                Positioned(
                  top: -5,
                  right: -5,
                  child: RewardCheckBadge(
                    size: 18,
                    reduceMotion: reduceMotion,
                    badgeColor: correctColor,
                    checkColor: correctCheckColor,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
