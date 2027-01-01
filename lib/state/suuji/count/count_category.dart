import 'package:nalelu/lang_data/tested_ability.dart';

/// The counting categories, in the order the categories screen shows them.
///
/// [key] is the translation key for the name and what saved data uses;
/// [symbol] is the counter shown on the category's tile.
enum CountCategory {
  people('people', '人', TestedAbility.counterPeople),
  smallAnimals('small_animals', '匹', TestedAbility.counterSmallAnimals),
  bigAnimals('big_animals', '頭', TestedAbility.counterBigAnimals),
  fishes('fishes', '尾', TestedAbility.counterFishes),
  birdsRabbits('birds_rabbits', '羽', TestedAbility.counterBirdsRabbits),
  generalThings('general_things', 'つ', TestedAbility.counterGeneralThings),
  longThings('long_things', '本', TestedAbility.counterLongThings),
  books('books', '冊', TestedAbility.counterBooks),
  slices('slices', '枚', TestedAbility.counterSlices),
  machinesFurniture(
      'machines_furniture', '台', TestedAbility.counterMachinesFurniture),
  months('months', '月', TestedAbility.counterMonths),
  days('days', '日', TestedAbility.counterDays),
  years('years', '年', TestedAbility.counterYears);

  const CountCategory(this.key, this.symbol, this.ability);

  /// Part of the saved progress, so don't change it.
  final String key;
  final String symbol;
  final TestedAbility ability;

  static CountCategory? fromKey(String key) {
    for (final category in values) {
      if (category.key == key) return category;
    }
    return null;
  }
}
