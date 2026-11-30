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
        ? theme.colorScheme.outlineVariant.withAlpha(45)
        : theme.colorScheme.outlineVariant.withAlpha(130);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final scale = (w / 180.0).clamp(0.85, 1.25);
        final cardHeight = height ?? w;
        final cardPadding = (18.0 * scale).clamp(12.0, 22.0);
        final radius = (26.0 * scale).clamp(20.0, 30.0);
        final watermarkSize = (w * 0.44).clamp(56.0, 112.0);
        final labelFontSize = (menuCardLabelFontSize * scale).clamp(14.0, 24.0);
        final furiSize = (24.0 * scale).clamp(18.0, 28.0);
        final borderRadius = BorderRadius.circular(radius);

        return Material(
          color: backgroundColor,
          borderRadius: borderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: borderRadius,
            onTap: onTap,
            child: ClipRRect(
              borderRadius: borderRadius,
              child: SizedBox(
                width: double.infinity,
                height: cardHeight,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (watermarkChar != null)
                      Positioned(
                        top: -6 * scale,
                        right: 4 * scale,
                        child: IgnorePointer(
                          child: Text(
                            watermarkChar!,
                            style: TextStyle(
                              fontSize: watermarkSize,
                              fontWeight: FontWeight.w900,
                              height: 1.0,
                              color: watermarkColor,
                            ),
                          ),
                        ),
                      ),
                    Padding(
                      padding: EdgeInsets.all(cardPadding),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                transLabel,
                                maxLines: 1,
                                softWrap: false,
                                style: TextStyle(
                                  color: textColor,
                                  fontWeight: FontWeight.bold,
                                  fontSize: labelFontSize,
                                  letterSpacing: menuCardLetterSpacing,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 4 * scale),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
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
                              fontSize: furiSize,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
