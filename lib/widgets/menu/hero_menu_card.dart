import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/constants.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';

class HeroMenuCard extends StatelessWidget {
  const HeroMenuCard({
    super.key,
    required this.transLabel,
    required this.label,
    required this.onTap,
    this.svgAssetPath,
  });

  final String transLabel;
  final List<FuriText> label;
  final VoidCallback onTap;
  final String? svgAssetPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(28);

    return LayoutBuilder(
      builder: (context, constraints) {
        final cardHeight = (constraints.maxWidth * 0.78).clamp(210.0, 320.0);

        return Material(
          color: theme.colorScheme.primary,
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
                  children: [
                    if (svgAssetPath != null)
                      Positioned.fill(
                        child: SvgPicture.asset(
                          svgAssetPath!,
                          fit: BoxFit.cover,
                        ),
                      ),
                    Positioned(
                      top: 20,
                      left: 22,
                      right: 20,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  transLabel,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: TextStyle(
                                    fontSize: menuCardLabelFontSize + 4,
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: menuCardLetterSpacing,
                                  ),
                                ),
                                Transform.translate(
                                  offset: const Offset(0, -6),
                                  child: FuriganaText(
                                    textColor: theme.colorScheme.onPrimary,
                                    boldText: true,
                                    fontSize: 24,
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
                          const SizedBox(width: 12),
                          _ArrowCircle(
                            backgroundColor: theme.colorScheme.onPrimary,
                            iconColor: theme.colorScheme.primary,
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

class _ArrowCircle extends StatelessWidget {
  const _ArrowCircle({
    required this.backgroundColor,
    required this.iconColor,
  });

  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.arrow_forward,
        color: iconColor,
        size: 22,
      ),
    );
  }
}
