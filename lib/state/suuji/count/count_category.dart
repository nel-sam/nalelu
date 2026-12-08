/// The counting categories, in the order the categories screen shows them.
///
/// [key] is the translation key for the name and what saved data uses;
/// [symbol] is the counter shown on the category's tile.
enum CountCategory {
  people('people', '人'),
  smallAnimals('small_animals', '匹'),
  bigAnimals('big_animals', '頭'),
  fishes('fishes', '尾'),
  birdsRabbits('birds_rabbits', '羽'),
  generalThings('general_things', 'つ'),
  longThings('long_things', '本'),
  books('books', '冊'),
  slices('slices', '枚'),
  machinesFurniture('machines_furniture', '台'),
  months('months', '月'),
  days('days', '日'),
  years('years', '年');

  const CountCategory(this.key, this.symbol);

  final String key;
  final String symbol;

  static CountCategory? fromKey(String key) {
    for (final category in values) {
      if (category.key == key) return category;
    }
    return null;
  }
}
