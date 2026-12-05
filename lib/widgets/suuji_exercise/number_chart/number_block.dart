import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';

class NumberBlock extends StatelessWidget {
  final int digit;
  final List<FuriText> furiTexts;
  final bool isSino;

  const NumberBlock({
    super.key,
    required this.digit,
    required this.furiTexts,
    required this.isSino,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final sinoTileColor = colorScheme.brightness == Brightness.light
        ? colorScheme.onSecondary
        : colorScheme.onSurfaceVariant;
    final sinoTextColor = colorScheme.brightness == Brightness.light
        ? colorScheme.surface
        : colorScheme.onSurface;
    final tileColor = isSino ? sinoTileColor : colorScheme.primary;
    final textColor = isSino ? sinoTextColor : colorScheme.onPrimary;

    return Padding(
      padding: const EdgeInsets.all(4),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          color: tileColor,
          boxShadow: [
            BoxShadow(
              color: colorScheme.onPrimaryContainer,
              offset: const Offset(0, 4),
              blurRadius: 0,
            ),
          ],
        ),
        child: Center(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  digit.toString(),
                  style: TextStyle(
                    color: isSino ? colorScheme.secondary : textColor,
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                for (final furiText in furiTexts)
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        furiText.furigana,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 9,
                          fontWeight: furiText.emphasize
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                      Text(
                        furiText.text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: textColor,
                          fontSize: 22,
                          fontWeight: furiText.emphasize || furiText.boldText
                              ? FontWeight.bold
                              : FontWeight.normal,
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
