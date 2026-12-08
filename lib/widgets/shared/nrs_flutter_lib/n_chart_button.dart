import 'package:material_ui/material_ui.dart';

/// A pill-shaped button that opens a reference chart, set in a ring so it
/// stands out at the bottom of an exercise screen.
///
/// Colors default to the theme's secondary container, with a
/// surfaceContainerLow ring.
class NChartButton extends StatelessWidget {
  const NChartButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.icon = Icons.list,
    this.backgroundColor,
    this.foregroundColor,
    this.ringColor,
    this.shadowColor,
  });

  final String text;
  final VoidCallback onPressed;
  final IconData icon;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final Color? ringColor;
  final Color? shadowColor;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Center(
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: ringColor ?? colorScheme.surfaceContainerLow,
          borderRadius: BorderRadius.circular(40),
          boxShadow: [
            BoxShadow(
              color:
                  (shadowColor ?? colorScheme.shadow).withValues(alpha: 0.08),
              blurRadius: 16,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Padding(
          padding: const EdgeInsets.all(6),
          child: FilledButton.icon(
            onPressed: onPressed,
            icon: Icon(icon),
            label: Text(text),
            style: FilledButton.styleFrom(
              backgroundColor:
                  backgroundColor ?? colorScheme.secondaryContainer,
              foregroundColor:
                  foregroundColor ?? colorScheme.onSecondaryContainer,
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 14),
              textStyle: const TextStyle(fontWeight: FontWeight.w800),
            ),
          ),
        ),
      ),
    );
  }
}
