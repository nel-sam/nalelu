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
      color: theme.colorScheme.onPrimary,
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
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(
                      transLabel,
                      style: TextStyle(
                        color: theme.colorScheme.onSecondaryContainer,
                        fontWeight: FontWeight.bold,
                        fontSize: menuCardLabelFontSize,
                        letterSpacing: menuCardLetterSpacing,
                      ),
                    ),
                    Transform.translate(
                      offset: Offset(0, -6),
                      child: FuriganaText(
                        textColor: theme.colorScheme.onSecondary,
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
                _WideArrowCircle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WideArrowCircle extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      width: 54,
      height: 54,
      decoration: BoxDecoration(
          color: theme.colorScheme.primaryContainer,
          shape: BoxShape.circle,
          border: Border.all(
            color: theme.colorScheme.outlineVariant,
            width: 1,
          )),
      child: Icon(
        Icons.arrow_forward,
        color: theme.colorScheme.onSecondaryContainer,
        size: 22,
      ),
    );
  }
}
