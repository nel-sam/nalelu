import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/kanji/kanji_exercise_state.dart';
import 'package:nalelu/widgets/shared/furigana_text.dart';
import 'package:nalelu/widgets/shared/na_free_form_entry_wrapper.dart';
import 'package:nalelu/widgets/shared/na_kanji_block.dart';
import 'package:nrs_flutter_lib/widgets/n_free_form_entry.dart';
import 'package:shared_preferences/shared_preferences.dart';

class KanjiExerciseStateArea extends StatefulWidget {
  final KanjiExerciseState state;
  final Future<void> Function() onCompleted;

  const KanjiExerciseStateArea({
    super.key,
    required this.state,
    required this.onCompleted,
  });

  @override
  State<KanjiExerciseStateArea> createState() => _KanjiExerciseStateArea();
}

class _KanjiExerciseStateArea extends State<KanjiExerciseStateArea> {
  bool showTranslations = true;
  bool showFurigana = true;
  bool _completionWritePending = false;

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  void loadSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      showTranslations = prefs.getBool('showTranslations') ?? true;
      showFurigana = prefs.getBool('showFurigana') ?? true;
    });
  }

  void saveSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setBool('showTranslations', showTranslations);
    await prefs.setBool('showFurigana', showFurigana);
  }

  void _onCorrectAnswer() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {});

      final isComplete = widget.state.kanji.phraseAnswers.every((answer) {
        final key = answer.phraseParts.map((part) => part.text).join();
        return widget.state.getUserInput(key) == answer.answer;
      });

      if (isComplete &&
          !widget.state.completionRecorded &&
          !_completionWritePending) {
        _completionWritePending = true;
        unawaited(_recordCompletion());
      }
    });
  }

  Future<void> _recordCompletion() async {
    try {
      await widget.onCompleted();
      widget.state.completionRecorded = true;
    } finally {
      _completionWritePending = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 18),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Tooltip(
                      message: NA.t('translation'),
                      child: Icon(
                        Icons.translate,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                    ),
                    Switch(
                        value: showTranslations,
                        onChanged: (value) {
                          setState(() {
                            showTranslations = value;
                            saveSettings();
                          });
                        })
                  ],
                ),
                Row(
                  children: [
                    Tooltip(
                      message: NA.t('showfurigana'),
                      child: FuriganaText(
                        fontSize:
                            Theme.of(context).textTheme.titleMedium!.fontSize!,
                        showFurigana: showFurigana,
                        furiTexts: [
                          FuriText(text: '水', furigana: 'みず', emphasize: true)
                        ],
                      ),
                    ),
                    Switch(
                        value: showFurigana,
                        onChanged: (value) {
                          setState(() {
                            showFurigana = value;
                            saveSettings();
                          });
                        })
                  ],
                ),
              ],
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: const EdgeInsets.only(right: 14),
                child: NAKanjiBlock(
                  kanji: widget.state.kanji.kanji,
                ),
              ),
              ConstrainedBox(
                constraints: BoxConstraints(maxWidth: 190),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Wrap(children: [
                      Text(
                          showTranslations
                              ? widget.state.kanji.translation.toUpperCase()
                              : '',
                          style: TextStyle(fontWeight: FontWeight.bold))
                    ]),
                    Text('Kun yomi'),
                    Wrap(
                      children: [Text(widget.state.kanji.kunYomi)],
                    ),
                    Text('On yomi'),
                    Wrap(
                      children: [Text(widget.state.kanji.onYomi)],
                    ),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 30),
          ...widget.state.kanji.phraseAnswers.map(
            (pa) {
              var inputKey = pa.phraseParts.map((pp) => pp.text).join();

              return Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ConstrainedBox(
                    constraints: BoxConstraints(maxWidth: 320),
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Wrap(children: [
                            FuriganaText(
                                showFurigana: showFurigana,
                                furiTexts: pa.phraseParts,
                                isCorrect: pa.answer ==
                                    widget.state.getUserInput(inputKey),
                                answer: pa.answer),
                          ]),
                          Wrap(children: [
                            Text(
                              showTranslations ? pa.translation : '',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                  color:
                                      Theme.of(context).colorScheme.onSurfaceVariant,
                                  fontSize: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .fontSize),
                            )
                          ]),
                          NaFreeFormEntryWrapper(
                            isAnswerCentered: true,
                            widthType: NFreeFormWidths.full,
                            hintValue: NA.t('kanjiToHiragana'),
                            onChanged: (String newValue) {
                              widget.state.updateUserInput(inputKey, newValue);
                            },
                            initialValue: widget.state.getUserInput(inputKey),
                            correctValues: [pa.answer],
                            onCorrect: () {
                              _onCorrectAnswer();
                            },
                          ),
                        ]),
                  ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}
