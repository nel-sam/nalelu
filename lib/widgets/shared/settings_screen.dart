import 'package:material_ui/material_ui.dart';
import 'package:nalelu/furi_text.dart';
import 'package:nalelu/lang_data/doushi.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/state/enums.dart';
import 'package:nalelu/widgets/doushi_exercise/doushi_exercise.dart';
import 'package:nalelu/widgets/manga_exercise/manga_exercise.dart';
import 'package:nalelu/widgets/shared/na_menu_button.dart';
import 'package:nalelu/widgets/suuji_exercise/age/age_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/counting.dart/counting_exercise.dart';
import 'package:nalelu/widgets/suuji_exercise/jikan_exercise/jikan_exercise.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class SettingsScreen extends StatefulWidget {
  final ExerciseType exerciseType;

  const SettingsScreen({super.key, required this.exerciseType});

  @override
  _SettingsScreenState createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  int numberOfAgeExercises = 10;
  int numberOfCountingExercises = 10;
  int numberOfJikanExercises = 10;
  bool selectAllVerbs = true;
  bool verbShuffle = true;
  bool mangaShuffle = true;
  bool isExpandedVerbs = false;
  List<Doushi> selectedVerbs = List<Doushi>.from(doushiBank);

  @override
  void initState() {
    super.initState();
    loadSettings();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text(widget.exerciseType == ExerciseType.doushi
              ? '${NA.t('select')} ${NA.t(widget.exerciseType.name)}'
              : '${NA.t(widget.exerciseType.name)} ${NA.t('settings')}'),
        ),
        body: allSettings(widget.exerciseType));
  }

  Widget allSettings(ExerciseType exerciseType) {
    Widget settings = ListView();
    switch (exerciseType) {
      case ExerciseType.doushi:
        settings = doushiSettings();
        break;
      case ExerciseType.count:
        settings = countingSettings();
        break;
      case ExerciseType.age:
        settings = ageSettings();
        break;
      case ExerciseType.jikan:
        settings = jikanSettings();
        break;
      case ExerciseType.manga:
        settings = mangaSettings();
        break;
      case ExerciseType.kanji:
        settings = const SizedBox.shrink();
        break;
    }
    return settings;
  }

  void loadSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    setState(() {
      numberOfAgeExercises = prefs.getInt('numberOfAgeExercises') ?? 10;
      numberOfCountingExercises =
          prefs.getInt('numberOfCountingExercises') ?? 10;
      numberOfJikanExercises = prefs.getInt('numberOfJikanExercises') ?? 10;
      selectAllVerbs = prefs.getBool('selectAllVerbs') ?? true;
      verbShuffle = prefs.getBool('verbShuffle') ?? true;
      mangaShuffle = prefs.getBool('mangaShuffle') ?? true;
      isExpandedVerbs = prefs.getBool('isExpandedVerbs') ?? false;

      String jsonVerbs = prefs.getString('verbs') ?? '';
      List<dynamic> jsonVerbList =
          jsonVerbs.isNotEmpty ? jsonDecode(jsonVerbs) : [];
      selectedVerbs = jsonVerbList.isNotEmpty
          ? jsonVerbList.map((e) => Doushi.fromJson(e)).toList()
          : [...doushiBank];
    });
  }

  void saveSettings() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setInt('numberOfAgeExercises', numberOfAgeExercises);
    await prefs.setInt('numberOfCountingExercises', numberOfCountingExercises);
    await prefs.setInt('numberOfJikanExercises', numberOfJikanExercises);
    await prefs.setBool('selectAllVerbs', selectAllVerbs);
    await prefs.setBool('verbShuffle', verbShuffle);
    await prefs.setBool('mangaShuffle', mangaShuffle);
    await prefs.setBool('isExpandedVerbs', isExpandedVerbs);
    String jsonVerbs =
        jsonEncode(selectedVerbs.map((e) => e.toJson()).toList());
    await prefs.setString('verbs', jsonVerbs);
  }

  Widget doushiSettings() {
    bool hasSelectedIItems = selectedVerbs.length == 1;

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              GestureDetector(
                onTap: () {
                  setState(() {
                    selectAllVerbs = !selectAllVerbs;
                    if (selectAllVerbs) {
                      selectedVerbs = List<Doushi>.from(doushiBank);
                    } else {
                      selectedVerbs.clear();
                      selectedVerbs.add(doushiBank.first);
                      isExpandedVerbs = true;
                    }
                    saveSettings();
                  });
                },
                child: Row(
                  children: [
                    Icon(
                      selectAllVerbs ? Icons.deselect : Icons.select_all,
                      color: Theme.of(context).colorScheme.primary,
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Text(
                        selectAllVerbs ? NA.t('clearall') : NA.t('selectall'),
                        style: TextStyle(
                          fontSize: Theme.of(context)
                              .textTheme
                              .titleMedium!
                              .fontSize!,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Row(
                children: [
                  Column(
                    children: [
                      Text(
                        NA.t('shuffle'),
                        style: TextStyle(
                            color: Theme.of(context).colorScheme.primary,
                            fontSize: Theme.of(context)
                                .textTheme
                                .titleSmall!
                                .fontSize!),
                      ),
                      Tooltip(
                        message: NA.t('shuffle'),
                        child: Icon(
                          Icons.shuffle,
                          color: Theme.of(context).colorScheme.primary,
                        ),
                      ),
                    ],
                  ),
                  Switch(
                      value: verbShuffle,
                      onChanged: (value) {
                        setState(() {
                          verbShuffle = value;
                          saveSettings();
                        });
                      })
                ],
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(left: 16.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              IconButton(
                icon: Icon(
                  isExpandedVerbs ? Icons.expand_less : Icons.expand_more,
                  color: Theme.of(context).colorScheme.primary,
                ),
                onPressed: () {
                  setState(() {
                    isExpandedVerbs = !isExpandedVerbs;
                  });
                  saveSettings();
                },
              ),
              Text(
                selectedVerbs.length == doushiBank.length
                    ? '${NA.t('selectedverbs')} (all)'
                    : '${NA.t('selectedverbs')} (${selectedVerbs.length})',
                style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize:
                        Theme.of(context).textTheme.titleMedium!.fontSize!),
              )
            ],
          ),
        ),
        if (isExpandedVerbs)
          Expanded(
            child: GridView.builder(
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 5,
                childAspectRatio: 1,
              ),
              itemCount: doushiBank.length,
              itemBuilder: (BuildContext context, int index) {
                final item = doushiBank[index];
                int i = selectedVerbs.indexWhere(
                    (element) => element.infinitive == item.infinitive);
                bool isSelected = i != -1;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      if (isSelected) {
                        if (!hasSelectedIItems) {
                          selectedVerbs.removeWhere((element) =>
                              element.infinitive == item.infinitive);
                        }
                      } else {
                        selectedVerbs.add(item);
                      }
                      saveSettings();
                    });
                  },
                  child: Container(
                    margin: EdgeInsets.all(4),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Theme.of(context).colorScheme.primary
                          : null,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Text(
                            item.infinitive,
                            style: TextStyle(
                                fontSize: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .fontSize!),
                          ),
                        ),
                        Positioned(
                          top: 0,
                          right: 0,
                          child: Container(
                              padding: EdgeInsets.all(4),
                              child: isSelected
                                  ? Text(
                                      (1 + i).toString(),
                                      style: TextStyle(
                                          fontSize: Theme.of(context)
                                              .textTheme
                                              .labelSmall!
                                              .fontSize!,
                                          color: Colors.white),
                                    )
                                  : Container()),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        SizedBox(height: 20),
        NAMenuButton(
          destination: DoushiExerciseLevel(
              selectedVerbs: selectedVerbs, verbShuffle: verbShuffle),
          label: NA.t('start'),
          translabel: [
            FuriText(text: '始', furigana: 'はじ'),
            FuriText(text: 'める')
          ],
        ),
      ],
    );
  }

  Widget ageSettings() {
    return ListView(children: [
      ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              NA.t('iwanttodo'),
              style: TextStyle(
                  fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<int>(
                value: numberOfAgeExercises,
                onChanged: (value) {
                  setState(() {
                    numberOfAgeExercises = value!;
                  });
                  saveSettings();
                },
                items: [
                  DropdownMenuItem<int>(
                    value: 10,
                    child: Text(
                      NA.t('10'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  DropdownMenuItem<int>(
                    value: 25,
                    child: Text(
                      NA.t('25'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ].toList(),
              ),
            ),
            Text(
              NA.t('exercises'),
              style: TextStyle(
                fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!,
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 20),
      NAMenuButton(
        destination: AgeExercise(
          numberOfAgeExercises: numberOfAgeExercises - 1,
        ),
        label: NA.t('start'),
        translabel: [FuriText(text: '始', furigana: 'はじ'), FuriText(text: 'める')],
      ),
    ]);
  }

  Widget mangaSettings() {
    return ListView(
      children: [
        ListTile(
          title: Text(
            NA.t('shuffle'),
            style: TextStyle(
                fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!),
          ),
          trailing: Switch(
            value: mangaShuffle,
            onChanged: (bool value) {
              setState(() {
                mangaShuffle = value;
              });
              saveSettings();
            },
          ),
        ),
        SizedBox(height: 20),
        NAMenuButton(
          destination: MangaExercise(mangaShuffle: mangaShuffle),
          label: NA.t('start'),
          translabel: [
            FuriText(text: '始', furigana: 'はじ'),
            FuriText(text: 'める')
          ],
        ),
      ],
    );
  }

  Widget countingSettings() {
    return ListView(children: [
      ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              NA.t('iwanttodo'),
              style: TextStyle(
                  fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<int>(
                value: numberOfCountingExercises,
                onChanged: (value) {
                  setState(() {
                    numberOfCountingExercises = value!;
                  });
                  saveSettings();
                },
                items: [
                  DropdownMenuItem<int>(
                    value: 10,
                    child: Text(
                      NA.t('10'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  DropdownMenuItem<int>(
                    value: 25,
                    child: Text(
                      NA.t('25'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ].toList(),
              ),
            ),
            Text(
              NA.t('exercises'),
              style: TextStyle(
                fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!,
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 20),
      NAMenuButton(
        destination: CountingExercise(
          numberOfCountingExercises: numberOfCountingExercises - 1,
        ),
        label: NA.t('start'),
        translabel: [FuriText(text: '始', furigana: 'はじ'), FuriText(text: 'める')],
      ),
    ]);
  }

  Widget jikanSettings() {
    return ListView(children: [
      ListTile(
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              NA.t('iwanttodo'),
              style: TextStyle(
                  fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: DropdownButton<int>(
                value: numberOfJikanExercises,
                onChanged: (value) {
                  setState(() {
                    numberOfJikanExercises = value!;
                  });
                  saveSettings();
                },
                items: [
                  DropdownMenuItem<int>(
                    value: 10,
                    child: Text(
                      NA.t('10'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                  DropdownMenuItem<int>(
                    value: 25,
                    child: Text(
                      NA.t('25'),
                      style: TextStyle(
                          fontSize:
                              Theme.of(context).textTheme.bodyMedium!.fontSize!,
                          color: Theme.of(context).colorScheme.primary),
                    ),
                  ),
                ].toList(),
              ),
            ),
            Text(
              NA.t('exercises'),
              style: TextStyle(
                fontSize: Theme.of(context).textTheme.bodyMedium!.fontSize!,
              ),
            ),
          ],
        ),
      ),
      SizedBox(height: 20),
      NAMenuButton(
        destination: JikanExercise(
          numberOfJikanExercises: numberOfJikanExercises - 1,
        ),
        label: NA.t('start'),
        translabel: [FuriText(text: '始', furigana: 'はじ'), FuriText(text: 'める')],
      ),
    ]);
  }
}
