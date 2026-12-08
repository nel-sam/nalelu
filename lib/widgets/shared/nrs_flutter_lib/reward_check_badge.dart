import 'dart:async';

import 'package:material_ui/material_ui.dart';

class RewardCheckBadge extends StatefulWidget {
  const RewardCheckBadge({
    super.key,
    required this.size,
    required this.reduceMotion,
    this.startDelay = Duration.zero,
    this.badgeColor,
    this.checkColor,
  });

  final double size;
  final bool reduceMotion;
  final Duration startDelay;
  final Color? badgeColor;
  final Color? checkColor;

  @override
  State<RewardCheckBadge> createState() => _RewardCheckBadgeState();
}

class _RewardCheckBadgeState extends State<RewardCheckBadge>
    with TickerProviderStateMixin {
  late final AnimationController _badgeController;
  late final AnimationController _checkController;
  Timer? _badgeTimer;
  Timer? _checkTimer;

  @override
  void initState() {
    super.initState();
    _badgeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _checkController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 350),
    );

    if (widget.reduceMotion) {
      _showFinalState();
    } else {
      _badgeTimer = Timer(widget.startDelay, _badgeController.forward);
      _checkTimer = Timer(
        widget.startDelay + const Duration(milliseconds: 250),
        _checkController.forward,
      );
    }
  }

  @override
  void didUpdateWidget(RewardCheckBadge oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.reduceMotion && !oldWidget.reduceMotion) {
      _badgeTimer?.cancel();
      _checkTimer?.cancel();
      _showFinalState();
    }
  }

  void _showFinalState() {
    _badgeController.value = 1;
    _checkController.value = 1;
  }

  @override
  void dispose() {
    _badgeTimer?.cancel();
    _checkTimer?.cancel();
    _badgeController.dispose();
    _checkController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return ScaleTransition(
      scale: CurvedAnimation(
        parent: _badgeController,
        curve: Curves.easeOutBack,
      ),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.badgeColor ?? colorScheme.tertiary,
          shape: BoxShape.circle,
        ),
        child: Center(
          child: CustomPaint(
            size: Size.square(widget.size * 0.52),
            painter: _CheckMarkPainter(
              progress: _checkController,
              color: widget.checkColor ?? colorScheme.onTertiary,
            ),
          ),
        ),
      ),
    );
  }
}

class _CheckMarkPainter extends CustomPainter {
  const _CheckMarkPainter({
    required this.progress,
    required this.color,
  }) : super(repaint: progress);

  final Animation<double> progress;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(size.width * 0.16, size.height * 0.52)
      ..lineTo(size.width * 0.42, size.height * 0.76)
      ..lineTo(size.width * 0.86, size.height * 0.24);
    final metric = path.computeMetrics().first;
    final visiblePath = metric.extractPath(0, metric.length * progress.value);
    canvas.drawPath(
      visiblePath,
      Paint()
        ..color = color
        ..strokeWidth = size.width * 0.14
        ..strokeCap = StrokeCap.round
        ..strokeJoin = StrokeJoin.round
        ..style = PaintingStyle.stroke,
    );
  }

  @override
  bool shouldRepaint(_CheckMarkPainter oldDelegate) =>
      oldDelegate.progress != progress || oldDelegate.color != color;
}
