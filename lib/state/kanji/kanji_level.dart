import 'package:nalelu/lang_data/N4.dart';
import 'package:nalelu/lang_data/N5.dart';
import 'package:nalelu/widgets/kanji.dart';

enum KanjiLevel { n5, n4, n3, n2, n1 }

extension KanjiLevelDetails on KanjiLevel {
  String get label => name.toUpperCase();

  bool get isAvailable => this == KanjiLevel.n5 || this == KanjiLevel.n4;

  List<Kanji> get bank => switch (this) {
        KanjiLevel.n5 => kanjiN5Bank,
        KanjiLevel.n4 => kanjiN4Bank,
        KanjiLevel.n3 || KanjiLevel.n2 || KanjiLevel.n1 => const [],
      };

  static List<KanjiLevel> get available =>
      KanjiLevel.values.where((level) => level.isAvailable).toList();
}
