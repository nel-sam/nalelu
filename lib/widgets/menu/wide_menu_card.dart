import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_menu_cards.dart';

class WideMenuCard extends StatelessWidget {
  const WideMenuCard({
    required this.transLabel,
    required this.label,
    required this.onTap,
    this.height,
  });

  final String transLabel;
  final List<FuriText> label;
  final VoidCallback onTap;
  final double? height;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final borderRadius = BorderRadius.circular(26);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: borderRadius,
      child: InkWell(
        borderRadius: borderRadius,
        onTap: onTap,
        child: Container(
          width: double.infinity,
          height: height ?? 98,
          decoration: BoxDecoration(
            borderRadius: borderRadius,
            border: Border.all(
              color: MainMenuColors.softBorder,
              width: 1.5,
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              children: [
                Text(
                  transLabel,
                  style: TextStyle(
                    color: theme.colorScheme.onSurface,
                  ),
                ),
                Expanded(
                  child: _WideFuriganaSlot(
                    japanese:
                        label.isNotEmpty ? label.first : null,
                    textColor: theme.colorScheme.onSurface,
                  ),
                ),
                _WideArrowCircle(
                  backgroundColor: MainMenuColors.peachCard,
                  iconColor: theme.colorScheme.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WideFuriganaSlot extends StatelessWidget {
  const _WideFuriganaSlot({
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

class _WideArrowCircle extends StatelessWidget {
  const _WideArrowCircle({
    required this.backgroundColor,
    required this.iconColor,
  });

  final Color backgroundColor;
  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 44,
      height: 44,
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: Icon(
        Icons.arrow_forward,
        color: iconColor,
        size: 20,
      ),
    );
  }
}
