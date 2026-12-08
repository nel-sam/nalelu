import 'package:material_ui/material_ui.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/menus/doushi_pick_verbs/doushi_pick_verb_row.dart';

/// Verbs sharing one ending, with a checkbox that selects or clears them all
/// and a header that collapses the list.
class DoushiVerbGroupCard extends StatelessWidget {
  const DoushiVerbGroupCard({
    super.key,
    required this.label,
    required this.verbs,
    required this.expanded,
    required this.onExpandedChanged,
    required this.isSelected,
    required this.completedCountFor,
    required this.onVerbChanged,
    required this.onGroupChanged,
  });

  final String label;
  final List<Doushi> verbs;
  final bool expanded;

  /// Null when the group can't be collapsed right now (e.g. while searching).
  final ValueChanged<bool>? onExpandedChanged;
  final bool Function(Doushi verb) isSelected;
  final int Function(Doushi verb) completedCountFor;
  final void Function(Doushi verb, bool selected) onVerbChanged;
  final ValueChanged<bool> onGroupChanged;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final selectedCount = verbs.where(isSelected).length;
    final groupValue = selectedCount == verbs.length
        ? true
        : selectedCount == 0
            ? false
            : null;

    return Material(
      color: colorScheme.surfaceContainerLow,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          _buildHeader(context, groupValue),
          if (expanded)
            for (final verb in verbs) ...[
              Divider(height: 1, color: colorScheme.outlineVariant),
              DoushiPickVerbRow(
                key: ValueKey('doushi-pick-${verb.infinitive}'),
                verb: verb,
                selected: isSelected(verb),
                completedCount: completedCountFor(verb),
                onChanged: (selected) => onVerbChanged(verb, selected),
              ),
            ],
        ],
      ),
    );
  }

  Widget _buildHeader(BuildContext context, bool? groupValue) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final localizations = MaterialLocalizations.of(context);
    final onExpandedChanged = this.onExpandedChanged;
    return InkWell(
      onTap:
          onExpandedChanged == null ? null : () => onExpandedChanged(!expanded),
      child: Padding(
        padding: EdgeInsets.fromLTRB(
          onExpandedChanged == null ? 18 : 6,
          6,
          8,
          6,
        ),
        child: Row(
          children: [
            if (onExpandedChanged != null)
              Tooltip(
                message: expanded
                    ? localizations.expandedIconTapHint
                    : localizations.collapsedIconTapHint,
                child: Padding(
                  padding: const EdgeInsets.all(6),
                  child: Icon(
                    expanded ? Icons.expand_less : Icons.expand_more,
                    color: colorScheme.onSurfaceVariant,
                  ),
                ),
              ),
            Text(
              label,
              style: theme.textTheme.titleMedium?.copyWith(
                color: colorScheme.onSurface,
                fontWeight: FontWeight.w900,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                '${verbs.length} ${NA.t('doushi_verb_count')}',
                style: theme.textTheme.labelMedium?.copyWith(
                  color: colorScheme.onSurfaceVariant,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Checkbox(
              tristate: true,
              value: groupValue,
              // Partly or not selected selects the whole group.
              onChanged: (_) => onGroupChanged(groupValue != true),
            ),
          ],
        ),
      ),
    );
  }
}
