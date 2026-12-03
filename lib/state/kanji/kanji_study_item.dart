import 'package:nalelu/state/kanji/kanji_level.dart';
import 'package:nalelu/widgets/kanji.dart';

class KanjiStudyItem {
  const KanjiStudyItem({
    required this.level,
    required this.kanji,
  });

  final KanjiLevel level;
  final Kanji kanji;
}
