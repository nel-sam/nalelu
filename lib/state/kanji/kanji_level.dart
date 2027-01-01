import 'package:nalelu/lang_data/N1.dart';
import 'package:nalelu/lang_data/N2.dart';
import 'package:nalelu/lang_data/N3.dart';
import 'package:nalelu/lang_data/N4.dart';
import 'package:nalelu/lang_data/N5.dart';
import 'package:nalelu/widgets/kanji.dart';

/// Careful: don't rename a level. The turned-on levels are saved by name, and
/// loading a name that no longer exists throws.
enum KanjiLevel { n5, n4, n3, n2, n1 }

extension KanjiLevelDetails on KanjiLevel {
  String get label => name.toUpperCase();

  /// Only for premium users, see Config.enablePremiumLevels.
  bool get isPremium => switch (this) {
        KanjiLevel.n5 || KanjiLevel.n4 => false,
        KanjiLevel.n3 || KanjiLevel.n2 || KanjiLevel.n1 => true,
      };

  List<Kanji> get bank => switch (this) {
        KanjiLevel.n5 => kanjiN5Bank,
        KanjiLevel.n4 => kanjiN4Bank,
        KanjiLevel.n3 => kanjiN3Bank,
        KanjiLevel.n2 => kanjiN2Bank,
        KanjiLevel.n1 => kanjiN1Bank,
      };
}
