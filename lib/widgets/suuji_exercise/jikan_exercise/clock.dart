import 'package:material_ui/material_ui.dart';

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

    return TickerMode(
      enabled: !reduceMotion,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        decoration: BoxDecoration(
          color: colors.scrim,
          borderRadius: BorderRadius.circular(26),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            for (var index = 0; index < timeParts.length; index++) ...[
              if (index > 0)
                Padding(
                  padding: const EdgeInsets.only(bottom: 20),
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
                        color: colors.secondary,
                        fontSize: 44,
                        fontWeight: FontWeight.w900,
                        height: 1,
                        shadows: [
                          Shadow(
                            color: colors.secondary.withValues(alpha: 0.5),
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
                        color: colors.secondary,
                        fontSize: 48,
                        height: 1,
                        fontWeight: FontWeight.w900,
                        shadows: [
                          Shadow(
                            color: colors.secondary.withValues(alpha: 0.55),
                            blurRadius: 18,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      units[index],
                      style: theme.textTheme.labelLarge?.copyWith(
                        color: colors.primaryContainer,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
