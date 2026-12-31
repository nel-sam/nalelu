import 'package:material_ui/material_ui.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/services/coach_result.dart';
import 'package:nalelu/services/lang_coach_service.dart';
import 'package:nalelu/widgets/coach/coach_error.dart';
import 'package:nalelu/widgets/coach/coach_intro.dart';
import 'package:nalelu/widgets/coach/coach_question_page.dart';
import 'package:nalelu/widgets/coach/coach_results_page.dart';
import 'package:nalelu/widgets/shared/na_page_header.dart';
import 'package:nrs_flutter_lib/choice/n_choice_question.dart';
import 'package:nrs_flutter_lib/choice/n_choice_session.dart';
import 'package:nrs_flutter_lib/widgets/n_spinner.dart';
import 'package:flutter/services.dart' show rootBundle;

enum _CoachPage { intro, question, results }

class Coach extends StatefulWidget {
  final String? questionJsonStr;

  /// Created, and disposed, by the Coach when not given.
  final LangCoachService? service;

  const Coach({super.key, this.questionJsonStr, this.service});

  static const questionAsset = 'lib/lang_data/coach/question-data.json';

  @override
  State<Coach> createState() => _CoachState();
}

class _CoachState extends State<Coach> {
  late final LangCoachService _service = widget.service ?? LangCoachService();

  NChoiceSession? _session;
  Object? _loadError;

  _CoachPage _page = _CoachPage.intro;
  List<CoachAnswer> _answers = [];
  Future<CoachFeedback>? _feedbackFuture;

  @override
  void initState() {
    super.initState();
    _loadQuestions();
  }

  @override
  void dispose() {
    if (widget.service == null) _service.dispose();
    super.dispose();
  }

  Future<void> _loadQuestions() async {
    setState(() {
      _session = null;
      _loadError = null;
    });
    try {
      final json = widget.questionJsonStr ??
          await rootBundle.loadString(Coach.questionAsset);
      final bank = NChoiceQuestion.parseList(json);
      if (!mounted) return;
      setState(() => _session = NChoiceSession.levelCheck(bank));
    } on Exception catch (error) {
      if (mounted) setState(() => _loadError = error);
    }
  }

  void _start() => setState(() => _page = _CoachPage.question);

  void _previous(NChoiceSession session) {
    setState(() {
      if (session.isFirst) {
        _page = _CoachPage.intro;
      } else {
        session.previous();
      }
    });
  }

  void _next(NChoiceSession session) {
    setState(() {
      if (session.isLast) {
        _page = _CoachPage.results;
        _submitResults(session);
      } else {
        session.next();
      }
    });
  }

  void _submitResults(NChoiceSession session) {
    _answers = [
      for (final (question, choice) in session.answers)
        CoachAnswer.fromChoice(question, choice),
    ];

    // The locale Flutter resolved against supportedLocales ('en' or 'es'),
    // i.e. the language the user is reading the app in right now.
    final nativeLanguage =
        Localizations.localeOf(context).languageCode.toUpperCase();

    final feedback =
        _service.postResults(_answers, nativeLanguage: nativeLanguage);
    // A fast failure can land before the results page listens; the page
    // still gets the error and shows it.
    feedback.ignore();
    _feedbackFuture = feedback;
  }

  double _progressPercentage(NChoiceSession session) {
    final last = session.questions.length - 1;
    return last == 0 ? 100 : (session.index / last) * 100;
  }

  Widget _buildContent() {
    if (_loadError != null) {
      return CoachError(
        message: NA.t('coach_load_error'),
        error: _loadError,
        onRetry: _loadQuestions,
      );
    }
    final session = _session;
    if (session == null) {
      return const NSpinner();
    }

    switch (_page) {
      case _CoachPage.intro:
        return CoachIntro(onNext: _start);
      case _CoachPage.question:
        return CoachQuestionPage(
          question: session.question,
          selectedChoice: session.selectedChoice,
          progressPercentage: _progressPercentage(session),
          onSelect: (choice) => setState(() => session.select(choice)),
          onPrevious: () => _previous(session),
          onNext: () => _next(session),
          nextEnabled: session.selectedChoice != null,
        );
      case _CoachPage.results:
        return CoachResultsPage(
          answers: _answers,
          feedbackFuture: _feedbackFuture!,
          onRetry: () => setState(() => _submitResults(session)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 8),
              child: NaPageHeader(title: NA.t('coach')),
            ),
            Expanded(child: _buildContent()),
          ],
        ),
      ),
    );
  }
}
