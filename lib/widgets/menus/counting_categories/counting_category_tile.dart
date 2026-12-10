import 'package:material_ui/material_ui.dart';

/// One counting category: its counter symbol, name and how it's going.
/// Selected tiles have a primary border and a check badge; the rest are
/// muted.
class CountingCategoryTile extends StatelessWidget {
  const CountingCategoryTile({
    super.key,
    required this.symbol,
    required this.name,
    required this.status,
    required this.selected,
    required this.onChanged,
  });

  final String symbol;
  final String name;

  /// "82% correct", "Just started" or "New".
  final String status;
  final bool selected;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final borderRadius = BorderRadius.circular(18);

    return Semantics(
      checked: selected,
      child: Material(
        color: selected ? colorScheme.surfaceContainerLow : colorScheme.surface,
        shape: RoundedRectangleBorder(
          borderRadius: borderRadius,
          side: BorderSide(
            color: selected ? colorScheme.primary : colorScheme.outlineVariant,
            width: selected ? 2 : 1.5,
          ),
        ),
        child: InkWell(
          onTap: () => onChanged(!selected),
          borderRadius: borderRadius,
          child: Stack(
            children: [
              Padding(
                // Room on the right for the check badge.
                padding: const EdgeInsets.fromLTRB(10, 10, 26, 10),
                child: Row(
                  children: [
                    _buildSymbol(context),
                    const SizedBox(width: 10),
                    Expanded(child: _buildText(context)),
                  ],
                ),
              ),
              if (selected)
                Positioned(
                  top: 8,
                  right: 8,
                  child: Container(
                    key: const ValueKey('counting-category-check'),
                    width: 20,
                    height: 20,
                    decoration: BoxDecoration(
                      color: colorScheme.primary,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.check,
                      size: 14,
                      color: colorScheme.onPrimary,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSymbol(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: selected
            ? colorScheme.secondaryContainer
            : colorScheme.surfaceContainerHighest,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        symbol,
        style: theme.textTheme.titleLarge?.copyWith(
          color: selected
              ? colorScheme.onSecondaryContainer
              : colorScheme.onSurfaceVariant,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  Widget _buildText(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          name,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.titleSmall?.copyWith(
            color:
                selected ? colorScheme.onSurface : colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w800,
            height: 1.15,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          status,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: theme.textTheme.labelSmall?.copyWith(
            color: colorScheme.onSurfaceVariant,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
