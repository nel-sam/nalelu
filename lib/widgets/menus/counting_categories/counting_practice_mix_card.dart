import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';

/// The dark "Practice mix" card: how many categories are selected, and Start.
class CountingPracticeMixCard extends StatelessWidget {
  const CountingPracticeMixCard({
    super.key,
    required this.selectedCount,
    required this.totalCount,
    required this.onStart,
  });

  final int selectedCount;
  final int totalCount;

  /// Null disables Start.
  final VoidCallback? onStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      decoration: BoxDecoration(
        color: colorScheme.primary,
        borderRadius: BorderRadius.circular(28),
      ),
      padding: const EdgeInsets.only(bottom: 8),
      child: Material(
        color: colorScheme.onSecondary,
        borderRadius: BorderRadius.circular(28),
        clipBehavior: Clip.antiAlias,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                NA.t('counting_practice_mix').toUpperCase(),
                style: theme.textTheme.labelLarge?.copyWith(
                  color: colorScheme.secondary,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                NA.t(
                  'counting_categories_selected',
                  inserts: [selectedCount.toString(), totalCount.toString()],
                ),
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: colorScheme.onPrimary,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onStart,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(NA.t('start')),
                  style: FilledButton.styleFrom(
                    backgroundColor: colorScheme.secondary,
                    foregroundColor: colorScheme.onSecondary,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
