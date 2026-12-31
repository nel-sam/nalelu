import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/lang_data/coach/choice_question_furigana.dart';
import 'package:nalelu/widgets/shared/exercise_actions.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question_view.dart';
import 'package:nrs_flutter_lib/widgets/n_progress_bar.dart';

class CoachQuestionPage extends StatelessWidget {
  final NChoiceQuestion question;
  final int? selectedChoice;
  final double progressPercentage;
  final ValueChanged<int> onSelect;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final bool nextEnabled;

  const CoachQuestionPage({
    super.key,
    required this.question,
    required this.selectedChoice,
    required this.progressPercentage,
    required this.onSelect,
    required this.onPrevious,
    required this.onNext,
    this.nextEnabled = true,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 12, bottom: 16),
            child: NProgressBar(progressPercentage: progressPercentage),
          ),
          Expanded(
            child: NChoiceQuestionView(
              question: question,
              selectedChoice: selectedChoice,
              onSelect: onSelect,
              sentence: FuriganaText(
                furiTexts: question.furiSentenceWith(selectedChoice),
              ),
              choiceBuilder: (index) =>
                  FuriganaText(furiTexts: question.furiChoice(index)),
              unknownLabel: NA.t('i_dont_know'),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 8, bottom: 12),
            child: ExerciseActions(
              showHint: false,
              onPrevious: onPrevious,
              onNext: nextEnabled ? onNext : null,
              nextLabel: NA.t('next'),
            ),
          ),
        ],
      ),
    );
  }
}
