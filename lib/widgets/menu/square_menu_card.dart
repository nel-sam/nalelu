import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';

class SquareMenuCard extends StatelessWidget {
  const SquareMenuCard({
    super.key,
    required this.transLabel,
    required this.label,
    required this.onTap,
    this.height,
    this.watermarkChar,
    this.isBoldMode = false,
  });

  final String transLabel;
  final List<FuriText> label;
  final VoidCallback onTap;
  final double? height;
  final String? watermarkChar;

  final bool isBoldMode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final backgroundColor = isBoldMode
        ? theme.colorScheme.primary
        : theme.colorScheme.secondaryContainer;
    final textColor = isBoldMode
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSecondaryContainer;
    final watermarkColor = isBoldMode
        ? theme.colorScheme.outlineVariant.withAlpha(60)
        : theme.colorScheme.outlineVariant;

    final borderRadius = BorderRadius.circular(26);

    return Material(
      color: backgroundColor,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: height ?? 162,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              if (watermarkChar != null)
                Positioned(
                  top: -5,
                  right: 6,
                  child: IgnorePointer(
                    child: Text(
                      watermarkChar!,
                      style: TextStyle(
                        fontSize: 120,
                        fontWeight: FontWeight.w900,
                        height: 1.0,
                        color: watermarkColor,
                      ),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      transLabel,
                      style: TextStyle(
                        color: textColor,
                        fontWeight: FontWeight.bold,
                        fontSize: menuCardLabelFontSize,
                        letterSpacing: menuCardLetterSpacing,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, -6),
                      child: FuriganaText(
                        furiTexts: [
                          ...label.map(
                            (l) => FuriText(
                              text: l.text,
                              furigana: l.furigana,
                              boldText: true,
                            ),
                          ),
                        ],
                        textColor: textColor,
                        fontSize: 28,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
