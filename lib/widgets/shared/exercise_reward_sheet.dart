import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';

import 'reward_check_badge.dart';

Future<bool?> showExerciseRewardSheet({
  required BuildContext context,
  required String message,
  required String actionLabel,
  required bool usedHint,
}) {
  final reduceMotion = MediaQuery.of(context).disableAnimations;
  final colorScheme = Theme.of(context).colorScheme;
  return showModalBottomSheet<bool>(
    context: context,
    useSafeArea: true,
    backgroundColor: usedHint
        ? colorScheme.secondaryContainer
        : colorScheme.tertiaryContainer,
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
      message: message,
      actionLabel: actionLabel,
      onContinue: () => Navigator.of(sheetContext).pop(true),
      reduceMotion: reduceMotion,
      usedHint: usedHint,
    ),
  );
}

class ExerciseRewardSheet extends StatefulWidget {
  const ExerciseRewardSheet({
    super.key,
    required this.message,
    required this.actionLabel,
    required this.onContinue,
    required this.reduceMotion,
    required this.usedHint,
  });

  final String message;
  final String actionLabel;
  final VoidCallback onContinue;
  final bool reduceMotion;
  final bool usedHint;

  @override
  State<ExerciseRewardSheet> createState() => _ExerciseRewardSheetState();
}

class _ExerciseRewardSheetState extends State<ExerciseRewardSheet> {
  Timer? _niceOneTimer;
  Timer? _messageTimer;
  bool _showNiceOne = false;
  bool _showMessage = false;

  @override
  void initState() {
    super.initState();
    if (widget.reduceMotion) {
      _showNiceOne = true;
      _showMessage = true;
    } else {
      _niceOneTimer = Timer(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _showNiceOne = true);
      });
      _messageTimer = Timer(const Duration(milliseconds: 550), () {
        if (mounted) setState(() => _showMessage = true);
      });
    }
  }

  @override
  void dispose() {
    _niceOneTimer?.cancel();
    _messageTimer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final appColors = theme.extension<NaleluThemeColors>();
    final badgeColor = widget.usedHint
        ? appColors?.hintedCorrect ?? colorScheme.secondary
        : colorScheme.tertiary;
    final badgeCheckColor = widget.usedHint
        ? appColors?.onHintedCorrect ?? colorScheme.onSecondary
        : colorScheme.onTertiary;
    final sheetColor = widget.usedHint
        ? colorScheme.secondaryContainer
        : colorScheme.tertiaryContainer;
    final sheetTextColor = widget.usedHint
        ? colorScheme.onSecondaryContainer
        : colorScheme.onTertiaryContainer;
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
                    badgeColor: badgeColor,
                    checkColor: badgeCheckColor,
                    startDelay: widget.reduceMotion
                        ? Duration.zero
                        : const Duration(milliseconds: 200),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: _AnimatedRewardText(
                      visible: _showNiceOne,
                      duration: contentDuration,
                      child: Text(
                        NA.t('nice'),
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
                    backgroundColor: badgeColor,
                    foregroundColor: badgeCheckColor,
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
