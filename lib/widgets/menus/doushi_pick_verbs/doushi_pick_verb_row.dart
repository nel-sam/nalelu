import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';

/// A selectable verb: checkbox, verb with furigana, meaning and mastery.
class DoushiPickVerbRow extends StatelessWidget {
  const DoushiPickVerbRow({
    super.key,
    required this.verb,
    required this.selected,
    required this.completedCount,
    required this.onChanged,
  });

  final Doushi verb;
  final bool selected;
  final int completedCount;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    // Plain furigana: toFuriTexts() emphasizes, which FuriganaText colors.
    final furiTexts = verb.casual.present
        .toFuriTexts()
        .map((part) => FuriText(text: part.text, furigana: part.furigana))
        .toList();

    return Material(
      // Selected rows take the page tint so they stand out from the card.
      color: selected ? colorScheme.surface : colorScheme.surfaceContainerLow,
      child: InkWell(
        onTap: () => onChanged(!selected),
        child: Padding(
          padding: const EdgeInsets.fromLTRB(6, 4, 16, 4),
          child: Row(
            children: [
              Checkbox(
                value: selected,
                shape: const CircleBorder(),
                onChanged: (value) => onChanged(value ?? false),
              ),
              const SizedBox(width: 4),
              SizedBox(
                width: 96,
                child: FuriganaText(
                  furiTexts: furiTexts,
                  fontSize: 18,
                  textColor: colorScheme.onSurface,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  verb.translation,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: colorScheme.onSurfaceVariant,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              NaMasteryDashes(
                completedCount: completedCount,
                segmentWidth: 10,
                segmentHeight: 5,
                radius: 3,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
