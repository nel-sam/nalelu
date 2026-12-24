import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/auth/show_pro.dart';
import 'package:nrs_flutter_lib/pro/n_pro_notifier.dart';

/// Advertises the premium kanji levels to learners who can't study them yet,
/// and opens the Pro paywall when tapped.
class KanjiPremiumLevelsCard extends StatelessWidget {
  const KanjiPremiumLevelsCard({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final levels = KanjiLevel.values.where((level) => level.isPremium);
    final kanjiCount =
        levels.fold(0, (count, level) => count + level.bank.length);

    final pro = NProNotifier.instance;
    final canBuy = pro?.isAvailable ?? false;
    return Material(
      color: Colors.transparent,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: colorScheme.outlineVariant),
        borderRadius: BorderRadius.circular(18),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Opens the paywall; buying Pro unlocks the levels in this sheet.
        onTap: canBuy ? () => showPro(context) : null,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              Icon(Icons.lock_outline, color: colorScheme.onSurfaceVariant),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      levels.map((level) => level.label).join(', '),
                      style: textTheme.titleMedium?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    Text(
                      NA.t('kanji_premium_levels', inserts: ['$kanjiCount']),
                      style: textTheme.bodySmall?.copyWith(
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Chip(
                label: Text(NA.t('premium')),
                backgroundColor: colorScheme.primaryContainer,
                shape: const StadiumBorder(),
                labelStyle: TextStyle(
                  color: colorScheme.onPrimaryContainer,
                  fontWeight: FontWeight.w900,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
