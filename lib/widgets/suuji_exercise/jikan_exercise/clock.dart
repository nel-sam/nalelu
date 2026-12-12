import 'package:material_ui/material_ui.dart';
import 'package:nalelu/widgets/shared/keyboard_visibility_builder.dart';
import 'package:nalelu/widgets/shared/na_hero_card.dart';

class Clock extends StatefulWidget {
  const Clock({super.key, required this.time});

  final String time;

  @override
  State<Clock> createState() => _ClockState();
}

class _ClockState extends State<Clock> with SingleTickerProviderStateMixin {
  late final AnimationController _colonController;
  bool? _reduceMotion;

  @override
  void initState() {
    super.initState();
    _colonController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1100),
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final reduceMotion = MediaQuery.of(context).disableAnimations;
    if (_reduceMotion == reduceMotion) return;
    _reduceMotion = reduceMotion;
    if (reduceMotion) {
      _colonController.stop();
    } else {
      _colonController.repeat(reverse: true);
    }
  }

  @override
  void dispose() {
    _colonController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final parts = widget.time.split(':');
    final timeParts = List.generate(
      3,
      (index) => index < parts.length ? parts[index] : '00',
    );
    final units = ['時', '分', '秒'];
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    // With the keyboard open the clock gets compact so it stays in view above
    // the fields: the fields' own badges already name the units.
    return KeyboardVisibilityBuilder(
      builder: (context, compact) => TickerMode(
        enabled: !reduceMotion,
        child: NaHeroCard(
          padding:
              EdgeInsets.symmetric(horizontal: 20, vertical: compact ? 10 : 18),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              for (var index = 0; index < timeParts.length; index++) ...[
                if (index > 0)
                  Padding(
                    // Centers the colon's dots on the digits: the glyph sits
                    // low in its line, and the unit labels sit under the
                    // digits.
                    padding: EdgeInsets.only(bottom: compact ? 10 : 38),
                    child: AnimatedBuilder(
                      animation: _colonController,
                      builder: (context, child) => Opacity(
                        opacity: reduceMotion
                            ? 1
                            : 0.35 + _colonController.value * 0.65,
                        child: child,
                      ),
                      child: Text(
                        ':',
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: colors.inversePrimary,
                          fontSize: 44,
                          fontWeight: FontWeight.w900,
                          height: 1,
                          shadows: [
                            Shadow(
                              color:
                                  colors.inversePrimary.withValues(alpha: 0.5),
                              blurRadius: 16,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                Expanded(
                  child: Column(
                    children: [
                      Text(
                        timeParts[index],
                        textAlign: TextAlign.center,
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: colors.inversePrimary,
                          fontSize: 48,
                          height: 1,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(
                              color:
                                  colors.inversePrimary.withValues(alpha: 0.55),
                              blurRadius: 18,
                            ),
                          ],
                        ),
                      ),
                      if (!compact) ...[
                        const SizedBox(height: 8),
                        Text(
                          units[index],
                          style: theme.textTheme.labelLarge?.copyWith(
                            color: colors.onInverseSurface,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
