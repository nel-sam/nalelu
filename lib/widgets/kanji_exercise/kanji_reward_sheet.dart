import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/nal_themes.dart';
import 'package:nalelu/widgets/shared/reward_check_badge.dart';

class KanjiRewardSheet extends StatefulWidget {
  const KanjiRewardSheet({
    super.key,
    required this.masteryCount,
    required this.isLastKanji,
    required this.reduceMotion,
    required this.usedHint,
  });

  final int masteryCount;
  final bool isLastKanji;
  final bool reduceMotion;
  final bool usedHint;

  @override
  State<KanjiRewardSheet> createState() => _KanjiRewardSheetState();
}

class _KanjiRewardSheetState extends State<KanjiRewardSheet> {
  Timer? _niceOneTimer;
  Timer? _masteryMessageTimer;
  bool _showNiceOne = false;
  bool _showMasteryMessage = false;

  @override
  void initState() {
    super.initState();
    if (widget.reduceMotion) {
      _showNiceOne = true;
      _showMasteryMessage = true;
    } else {
      _niceOneTimer = Timer(const Duration(milliseconds: 350), () {
        if (mounted) setState(() => _showNiceOne = true);
      });
      _masteryMessageTimer = Timer(const Duration(milliseconds: 550), () {
        if (mounted) setState(() => _showMasteryMessage = true);
      });
    }
  }

  @override
  void dispose() {
    _niceOneTimer?.cancel();
    _masteryMessageTimer?.cancel();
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
                        NA.t('kanji_nice'),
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
                visible: _showMasteryMessage,
                duration: contentDuration,
                child: Text(
                  NA.t(
                    widget.usedHint
                        ? 'kanji_hint_mastery_message'
                        : 'kanji_mastery_message',
                    inserts: [widget.masteryCount.toString()],
                  ),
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
                  onPressed: () => Navigator.of(context).pop(true),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(
                    NA.t(
                      widget.isLastKanji
                          ? 'kanji_finish_session'
                          : 'kanji_next',
                    ),
                  ),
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
