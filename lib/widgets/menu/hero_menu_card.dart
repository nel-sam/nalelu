import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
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

  /// Keeps the card from taking over the menu on tablets.
  static const _maxHeight = 340.0;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final w = constraints.maxWidth;
        final scale = (w / 390.0).clamp(0.85, 1.25);
        final cardHeight = math.min(w * 0.78, _maxHeight);
        final pad = (20.0 * scale).clamp(16.0, 24.0);
        final radius = (28.0 * scale).clamp(22.0, 32.0);
        final arrowSize = (48.0 * scale).clamp(40.0, 56.0);
        final titleSize =
            ((menuCardLabelFontSize + 4) * scale).clamp(18.0, 30.0);
        final furiSize = (24.0 * scale).clamp(18.0, 28.0);
        final borderRadius = BorderRadius.circular(radius);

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
                      top: pad,
                      left: pad + 2,
                      right: pad,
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
                                    fontSize: titleSize,
                                    color: theme.colorScheme.onPrimary,
                                    fontWeight: FontWeight.bold,
                                    letterSpacing: menuCardLetterSpacing,
                                  ),
                                ),
                                Transform.translate(
                                  offset: Offset(0, -6 * scale),
                                  child: FuriganaText(
                                    textColor: theme.colorScheme.onPrimary,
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
                          _ArrowCircle(
                            size: arrowSize,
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
    required this.size,
    required this.backgroundColor,
    required this.iconColor,
  });

  final double size;
  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.arrow_forward,
        color: iconColor,
        size: size * 0.46,
      ),
    );
  }
}
