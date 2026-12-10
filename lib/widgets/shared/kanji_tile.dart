import 'package:material_ui/material_ui.dart';
import 'package:nalelu/state/kanji/kanji_study_store.dart';

/// A kanji in a grid, colored by its progress [status]: mastered kanji are
/// primary, learning ones a primary container, new ones an outlined card.
class KanjiTile extends StatelessWidget {
  const KanjiTile({
    super.key,
    required this.kanji,
    required this.status,
    required this.onTap,
    this.selected = false,
    this.translation,
  });

  final String kanji;
  final KanjiProgressStatus status;
  final VoidCallback onTap;

  /// Shows a check in the corner, e.g. when picked for practice.
  final bool selected;

  /// Shown below the kanji on one line, cut off with an ellipsis.
  final String? translation;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final (backgroundColor, foregroundColor) = colorsFor(colorScheme, status);
    final translation = this.translation;

    return Material(
      color: backgroundColor,
      borderRadius: BorderRadius.circular(12),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            border: status == KanjiProgressStatus.newKanji
                ? Border.all(color: colorScheme.outlineVariant)
                : null,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Stack(
            children: [
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: LayoutBuilder(
                    // The kanji grows with the tile: about 22 in the six-column
                    // Choose kanji grid, larger in wider grids.
                    builder: (context, constraints) => Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          kanji,
                          style: theme.textTheme.titleLarge?.copyWith(
                            color: foregroundColor,
                            fontWeight: FontWeight.w700,
                            fontSize: (constraints.maxWidth + 12) * 0.42,
                          ),
                        ),
                        if (translation != null)
                          Text(
                            translation,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: theme.textTheme.labelSmall?.copyWith(
                              color: foregroundColor,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              if (selected)
                Positioned(
                  top: 1,
                  right: 1,
                  child: Icon(
                    Icons.check_circle,
                    size: 14,
                    color: status == KanjiProgressStatus.mastered
                        ? colorScheme.onPrimary
                        : colorScheme.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  /// The tile's background and text colors for [status].
  static (Color, Color) colorsFor(
    ColorScheme colorScheme,
    KanjiProgressStatus status,
  ) =>
      switch (status) {
        KanjiProgressStatus.mastered => (
            colorScheme.primary,
            colorScheme.onPrimary,
          ),
        KanjiProgressStatus.learning => (
            colorScheme.primaryContainer,
            colorScheme.onPrimaryContainer,
          ),
        KanjiProgressStatus.newKanji => (
            colorScheme.surfaceContainerLow,
            colorScheme.onSurface,
          ),
      };
}
