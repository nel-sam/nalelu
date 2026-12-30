import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nrs_flutter_lib/widgets/n_answer_attempt.dart';
import 'package:nalelu/state/suuji/jikan/jikan_exercise_state.dart';
import 'package:nalelu/widgets/shared/na_universal_text_input_wrapper.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nalelu/widgets/shared/pinned_actions_layout.dart';
import 'package:nrs_flutter_lib/widgets/n_universal_text_input.dart';

class JikanExerciseStateArea extends StatefulWidget {
  const JikanExerciseStateArea({
    super.key,
    required this.header,
    required this.state,
    required this.canGoPrevious,
    required this.onPrevious,
    required this.onNext,
    this.onStateChanged,
    this.chart,
  });

  final JikanExerciseState state;
  final bool canGoPrevious;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final VoidCallback? onStateChanged;

  /// The chart button, for the button row; null while typing.
  final Widget? chart;

  /// What comes above the question and scrolls with it.
  final Widget header;

  @override
  State<JikanExerciseStateArea> createState() => _JikanExerciseStateAreaState();
}

class _JikanExerciseStateAreaState extends State<JikanExerciseStateArea> {
  final Map<String, GlobalKey<NUniversalTextInputState>> _inputKeys = {};
  String? _lastFocusedKey;

  @override
  Widget build(BuildContext context) {
    return PinnedActionsLayout(
      header: widget.header,
      question: Column(
        children: [
          _buildField(
            unit: '時',
            field: widget.state.hourField,
            onChanged: widget.state.updateHour,
          ),
          const SizedBox(height: 10),
          _buildField(
            unit: '分',
            field: widget.state.minuteField,
            onChanged: widget.state.updateMin,
          ),
          const SizedBox(height: 10),
          _buildField(
            unit: '秒',
            field: widget.state.secondField,
            onChanged: widget.state.updateSec,
          ),
        ],
      ),
      actions: _buildActions(),
    );
  }

  Widget _buildField({
    required String unit,
    required NAnswerField field,
    required ValueChanged<String> onChanged,
  }) {
    return Row(
      key: ValueKey('jikan-field-$unit'),
      children: [
        Expanded(
          child: NaUniversalTextInputWrapper(
            attempt: widget.state.attempt,
            inputKey: _inputKey(field.key),
            fieldKey: field.key,
            onFocused: () => _lastFocusedKey = field.key,
            value: field.value,
            correctValues: field.correctValues,
            onChanged: (newValue) {
              onChanged(newValue);
              setState(() {});
              widget.onStateChanged?.call();
            },
            onHintUsed: () => setState(() {}),
            onCorrect: () => setState(() {}),
            showProgressDots: false,
            beckon: field.key == _hintTarget?.key,
          ),
        ),
        const SizedBox(width: 10),
        _buildUnitBadge(unit),
      ],
    );
  }

  Widget _buildUnitBadge(String unit) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    return Container(
      width: 40,
      height: 40,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        unit,
        style: theme.textTheme.titleMedium?.copyWith(
          color: colors.onPrimaryContainer,
          fontWeight: FontWeight.w900,
        ),
      ),
    );
  }

  GlobalKey<NUniversalTextInputState> _inputKey(String fieldKey) =>
      _inputKeys.putIfAbsent(fieldKey, GlobalKey.new);

  NAnswerField? get _hintTarget => widget.state.attempt
      .hintTarget(widget.state.answerFields, _lastFocusedKey);

  void _giveHint() {
    final target = _hintTarget;
    if (target != null) _inputKey(target.key).currentState?.giveHint();
  }

  Widget _buildActions() {
    return ExerciseActions(
      chart: widget.chart,
      onPrevious: widget.canGoPrevious ? widget.onPrevious : null,
      onHint: _hintTarget == null ? null : _giveHint,
      onNext: widget.onNext,
      nextLabel: NA.t('next'),
    );
  }
}
