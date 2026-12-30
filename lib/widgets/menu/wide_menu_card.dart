import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';

class WideMenuCard extends StatelessWidget {
  const WideMenuCard({
    super.key,
    required this.transLabel,
    required this.label,
    required this.onTap,
  });

  final String transLabel;
  final List<FuriText> label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final scale = (w / 390.0).clamp(0.85, 1.25);
        final radius = (26.0 * scale).clamp(20.0, 30.0);
        final hPad = (18.0 * scale).clamp(14.0, 22.0);
        final vPad = (8.0 * scale).clamp(6.0, 12.0);
        final arrowSize = (42.0 * scale).clamp(36.0, 48.0);
        final labelFontSize = (menuCardLabelFontSize * scale).clamp(15.0, 24.0);
        final furiSize = (24.0 * scale).clamp(18.0, 28.0);
        final borderRadius = BorderRadius.circular(radius);

        return Material(
          color: theme.colorScheme.surfaceContainerLow,
          borderRadius: borderRadius,
          clipBehavior: Clip.antiAlias,
          child: InkWell(
            borderRadius: borderRadius,
            onTap: onTap,
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: borderRadius,
                border: Border.all(
                  color: theme.colorScheme.outlineVariant,
                  width: 1.5,
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: hPad, vertical: vPad),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(
                            width: double.infinity,
                            // A long label shrinks, but the card doesn't.
                            height: MediaQuery.textScalerOf(context)
                                .scale(labelFontSize * 1.2),
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              alignment: Alignment.centerLeft,
                              child: Text(
                                transLabel,
                                maxLines: 1,
                                softWrap: false,
                                style: TextStyle(
                                  color: theme.colorScheme.onPrimaryContainer,
                                  fontWeight: FontWeight.bold,
                                  fontSize: labelFontSize,
                                  letterSpacing: menuCardLetterSpacing,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(height: 2 * scale),
                          FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: Alignment.centerLeft,
                            child: FuriganaText(
                              textColor: theme.colorScheme.onSurface,
                              boldText: true,
                              fontSize: furiSize,
                              furiTexts: [
                                ...label.map(
                                  (l) => FuriText(
                                    text: l.text,
                                    furigana: l.furigana,
                                    boldText: true,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(width: 12 * scale),
                    _WideArrowCircle(size: arrowSize),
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

class _WideArrowCircle extends StatelessWidget {
  const _WideArrowCircle({required this.size});

  final double size;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        shape: BoxShape.circle,
        border: Border.all(
          color: theme.colorScheme.outlineVariant,
          width: 1,
        ),
      ),
      child: Icon(
        Icons.arrow_forward,
        color: theme.colorScheme.onPrimaryContainer,
        size: size * 0.43,
      ),
    );
  }
}
