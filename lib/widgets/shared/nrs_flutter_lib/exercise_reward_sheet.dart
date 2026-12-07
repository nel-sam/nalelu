import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'reward_check_badge.dart';

/// Shows [ExerciseRewardSheet] as a modal bottom sheet.
///
/// Resolves to `true` when the user taps the continue button, `null` when the
/// sheet is dismissed any other way. Colors default to the tertiary container
/// palette of the current [ColorScheme].
Future<bool?> showExerciseRewardSheet({
  required BuildContext context,
  required String title,
  required String message,
  required String actionLabel,
  Color? backgroundColor,
  Color? foregroundColor,
  Color? badgeColor,
  Color? checkColor,
}) {
  final reduceMotion = MediaQuery.of(context).disableAnimations;
  final colorScheme = Theme.of(context).colorScheme;
  final sheetColor = backgroundColor ?? colorScheme.tertiaryContainer;
  return showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    backgroundColor: sheetColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    sheetAnimationStyle: AnimationStyle(
      duration:
          reduceMotion ? Duration.zero : const Duration(milliseconds: 400),
      reverseDuration:
          reduceMotion ? Duration.zero : const Duration(milliseconds: 250),
    ),
    builder: (sheetContext) => ExerciseRewardSheet(
      title: title,
      message: message,
      actionLabel: actionLabel,
      onContinue: () => Navigator.of(sheetContext).pop(true),
      reduceMotion: reduceMotion,
      backgroundColor: sheetColor,
      foregroundColor: foregroundColor,
      badgeColor: badgeColor,
      checkColor: checkColor,
    ),
  );
}

class ExerciseRewardSheet extends StatefulWidget {
  const ExerciseRewardSheet({
    super.key,
    required this.title,
    required this.message,
    required this.actionLabel,
    required this.onContinue,
    required this.reduceMotion,
    this.backgroundColor,
    this.foregroundColor,
    this.badgeColor,
    this.checkColor,
  });

  final String title;
  final String message;
  final String actionLabel;
  final VoidCallback onContinue;
  final bool reduceMotion;

  /// Sheet background, also used as the continue button's text color.
  final Color? backgroundColor;

  /// Title/message color, also used as the continue button's fill.
  final Color? foregroundColor;
  final Color? badgeColor;
  final Color? checkColor;

  @override
  State<ExerciseRewardSheet> createState() => _ExerciseRewardSheetState();
}

class _ExerciseRewardSheetState extends State<ExerciseRewardSheet> {
  Timer? _titleTimer;
  Timer? _messageTimer;
  bool _showTitle = false;
  bool _showMessage = false;

  @override
  void initState() {
    super.initState();
    if (widget.reduceMotion) {
      _showTitle = true;
      _showMessage = true;
    } else {
      _titleTimer = Timer(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _showTitle = true);
      });
      _messageTimer = Timer(const Duration(milliseconds: 550), () {
        if (mounted) setState(() => _showMessage = true);
      });
    }
  }

  @override
  void dispose() {
    _titleTimer?.cancel();
    _messageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final sheetColor = widget.backgroundColor ?? colorScheme.tertiaryContainer;
    final sheetTextColor =
        widget.foregroundColor ?? colorScheme.onTertiaryContainer;
    final contentDuration =
        widget.reduceMotion ? Duration.zero : const Duration(milliseconds: 400);

    return Material(
      color: sheetColor,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  RewardCheckBadge(
                    size: 52,
                    reduceMotion: widget.reduceMotion,
                    badgeColor: widget.badgeColor,
                    checkColor: widget.checkColor,
                    startDelay: widget.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _AnimatedRewardText(
                      visible: _showTitle,
                      duration: contentDuration,
                      child: Text(
                        widget.title,
                        style: theme.textTheme.headlineSmall?.copyWith(
                          color: sheetTextColor,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              _AnimatedRewardText(
                visible: _showMessage,
                duration: contentDuration,
                child: Text(
                  widget.message,
                  style: theme.textTheme.bodyMedium?.copyWith(
                    color: sheetTextColor,
                    fontWeight: FontWeight.w600,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: widget.onContinue,
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(widget.actionLabel),
                  style: FilledButton.styleFrom(
                    backgroundColor: sheetTextColor,
                    foregroundColor: sheetColor,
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

class _AnimatedRewardText extends StatelessWidget {
  const _AnimatedRewardText({
    required this.visible,
    required this.duration,
    required this.child,
  });

  final bool visible;
  final Duration duration;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return AnimatedOpacity(
      opacity: visible ? 1 : 0,
      duration: duration,
      curve: Curves.easeOut,
      child: AnimatedSlide(
        offset: visible ? Offset.zero : const Offset(0, 0.35),
        duration: duration,
        curve: Curves.easeOut,
        child: child,
      ),
    );
  }
}
