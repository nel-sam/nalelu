import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_menu_cards.dart';

class HeroMenuCard extends StatelessWidget {
  const HeroMenuCard({
    required this.transLabel,
    required this.label,
    required this.onTap,
    this.height,
    this.svgAssetPath,
  });

  final String transLabel;
  final List<FuriText> label;
  final VoidCallback onTap;
  final double? height;
  final String? svgAssetPath;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(28);

    return Material(
      color: theme.colorScheme.primary,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: height ?? 220,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(
              color: MainMenuColors.goldBorder,
              width: 2.0,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Stack(
            children: [
              if (svgAssetPath != null)
                Positioned.fill(
                  child: SvgPicture.asset(
                    svgAssetPath!,
                    fit: BoxFit.cover,
                    alignment: Alignment.bottomCenter,
                  ),
                ),
              Positioned(
                top: 20,
                left: 22,
                right: 20,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      transLabel,
                      style: TextStyle(
                        color: theme.colorScheme.onPrimary,
                      ),
                    ),
                    Expanded(
                      child: _HeroFuriganaSlot(
                        japanese:
                            label.isNotEmpty ? label.first : null,
                        textColor: theme.colorScheme.onPrimary,
                      ),
                    ),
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
    );
  }
}

class _HeroFuriganaSlot extends StatelessWidget {
  const _HeroFuriganaSlot({
    required this.japanese,
    required this.textColor,
  });

  final FuriText? japanese;
  final Color textColor;

  @override
  Widget build(BuildContext context) {
    if (japanese == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        const SizedBox(height: 6),
        FuriganaText(
          furiTexts: [
            FuriText(
              text: japanese!.text,
              furigana: japanese!.furigana,
            )
          ],
          textColor: textColor,
          fontSize: 28,
        ),
      ],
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
