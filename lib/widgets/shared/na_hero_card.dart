import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_hero_card.dart';

/// [NHeroCard] in Nalelu's colors: a dark ink card on a primary ledge.
class NaHeroCard extends StatelessWidget {
  const NaHeroCard({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return NHeroCard(
      color: colorScheme.onSecondary,
      ledgeColor: colorScheme.primary,
      padding: padding,
      child: child,
    );
  }
}
