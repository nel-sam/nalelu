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
    final borderRadius = BorderRadius.circular(26);

    return Material(
      color: theme.colorScheme.surface,
      borderRadius: borderRadius,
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      transLabel,
                      style: TextStyle(
                        color: theme.colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.bold,
                        fontSize: menuCardLabelFontSize,
                      ),
                    ),
                    FuriganaText(
                      textColor: theme.colorScheme.onSurface,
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
                  ],
                ),
                _WideArrowCircle(
                  backgroundColor: theme.colorScheme.secondary,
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
