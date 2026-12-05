import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';

class DoushiAnswerCell extends StatelessWidget {
  const DoushiAnswerCell({
    super.key,
    required this.answer,
    required this.isCorrect,
    required this.isSelected,
    required this.reduceMotion,
    required this.onTap,
  });

  final String answer;
  final bool isCorrect;
  final bool isSelected;
  final bool reduceMotion;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final cellColor = isCorrect
        ? colorScheme.tertiaryContainer
        : colorScheme.surfaceContainerLow;
    final borderColor = isCorrect
        ? colorScheme.tertiary
        : isSelected
            ? colorScheme.secondary
            : colorScheme.outlineVariant;
    final textColor =
        isCorrect ? colorScheme.onTertiaryContainer : colorScheme.secondary;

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
                  isCorrect ? answer : '?',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              if (isCorrect)
                Positioned(
                  top: -5,
                  right: -5,
                  child: RewardCheckBadge(
                    size: 18,
                    reduceMotion: reduceMotion,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
