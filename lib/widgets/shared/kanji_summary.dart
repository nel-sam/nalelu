import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/kanji.dart';
import 'package:nalelu/widgets/shared/na_mastery_dashes.dart';

/// A kanji's big tile next to its translation, kun and on readings and
/// mastery dashes.
///
/// Readings fit on one line each unless [fullReadings] is set; long ones end
/// in an ellipsis. With [onReadingsTap] they're tappable, with an info icon,
/// so the full readings can be shown somewhere else.
class KanjiSummary extends StatelessWidget {
  const KanjiSummary({
    super.key,
    required this.kanji,
    required this.masteryCount,
    this.showTranslation = true,
    this.showReadings = true,
    this.showStar = false,
    this.fullReadings = false,
    this.onReadingsTap,
  });

  final Kanji kanji;
  final int masteryCount;
  final bool showTranslation;

  /// The kun and on readings; hidden, they can't be tapped either.
  final bool showReadings;

  /// A gold star on the tile's corner, for a mastered kanji.
  final bool showStar;

  /// Wraps the readings over as many lines as they need.
  final bool fullReadings;

  final VoidCallback? onReadingsTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final starColor = theme.extension<NaleluThemeColors>()?.kanjiStar ??
        colorScheme.secondary;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 116,
              height: 116,
              decoration: BoxDecoration(
                color: colorScheme.primary,
                borderRadius: BorderRadius.circular(28),
                border: Border(
                  bottom: BorderSide(
                    // A darker shade of the tile, like the hero card ledge.
                    color: Color.alphaBlend(
                      colorScheme.shadow.withValues(alpha: 0.35),
                      colorScheme.primary,
                    ),
                    width: 7,
                  ),
                ),
              ),
              alignment: Alignment.center,
              child: Text(
                kanji.kanji,
                style: TextStyle(
                  color: colorScheme.onPrimary,
                  fontSize: 70,
                  height: 1,
                ),
              ),
            ),
            if (showStar)
              Positioned(
                key: const ValueKey('kanji-summary-star'),
                top: -7,
                right: -7,
                child: Container(
                  width: 38,
                  height: 38,
                  decoration: BoxDecoration(
                    color: starColor,
                    shape: BoxShape.circle,
                    border: Border.all(color: colorScheme.surface, width: 2),
                  ),
                  child: Icon(
                    Icons.star,
                    size: 22,
                    color: colorScheme.onSurface,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showTranslation)
                Text(
                  kanji.translation.toUpperCase(),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleLarge?.copyWith(
                    color: colorScheme.onSurface,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              if (showReadings) ...[
                const SizedBox(height: 4),
                _buildReadings(context),
              ],
              const SizedBox(height: 6),
              Wrap(
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    NA.t('kanji_mastery'),
                    style: theme.textTheme.labelSmall?.copyWith(
                      color: colorScheme.onSurface,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 7),
                  NaMasteryDashes(completedCount: masteryCount),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildReadings(BuildContext context) {
    final readings = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _Reading(
          label: 'KUN',
          reading: kanji.kunYomi,
          full: fullReadings,
          showInfoIcon: onReadingsTap != null,
        ),
        const SizedBox(height: 4),
        _Reading(label: 'ON', reading: kanji.onYomi, full: fullReadings),
      ],
    );
    final onTap = onReadingsTap;
    if (onTap == null) return readings;
    return InkWell(
      key: const ValueKey('kanji-summary-readings'),
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: readings,
    );
  }
}

class _Reading extends StatelessWidget {
  const _Reading({
    required this.label,
    required this.reading,
    required this.full,
    this.showInfoIcon = false,
  });

  final String label;
  final String reading;
  final bool full;
  final bool showInfoIcon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment:
          full ? CrossAxisAlignment.start : CrossAxisAlignment.center,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: colorScheme.onPrimaryContainer,
              fontSize: 11,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            reading,
            maxLines: full ? null : 1,
            overflow: full ? null : TextOverflow.ellipsis,
            style: TextStyle(
              color: colorScheme.onSurface,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
        if (showInfoIcon) ...[
          const SizedBox(width: 4),
          Icon(
            Icons.info_outline,
            size: 18,
            color: colorScheme.onSurfaceVariant,
          ),
        ],
      ],
    );
  }
}
