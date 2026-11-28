import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_menu_cards.dart';

class SquareMenuCard extends StatelessWidget {
  const SquareMenuCard({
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

  /// If true, uses bold mode colors (primary + heroWatermarkOverlay).
  /// If false, uses regular mode colors (peachCard + peachWatermark).
  final bool isBoldMode;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    final backgroundColor =
        isBoldMode ? theme.colorScheme.primary : MainMenuColors.peachCard;
    final textColor = isBoldMode
        ? theme.colorScheme.onPrimary
        : theme.colorScheme.onSurface;
    final watermarkColor = isBoldMode
        ? theme.colorScheme.onPrimary
        : MainMenuColors.peachWatermark;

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
                  top: -22,
                  right: 6,
                  child: IgnorePointer(
                    child: Text(
                      watermarkChar!,
                      style: TextStyle(
                        fontSize: 128,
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
                      ),
                    ),
                    _SquareFuriganaSlot(
                      japanese:
                          label.isNotEmpty ? label.first : null,
                      textColor: textColor,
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

class _SquareFuriganaSlot extends StatelessWidget {
  const _SquareFuriganaSlot({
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
        const SizedBox(height: 4),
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
