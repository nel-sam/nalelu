import 'package:nalelu/lang_data/doushi.dart';

/// Short label for a verb ending, e.g. `-ku`.
String verbEndingLabel(VerbEndingType ending) => switch (ending) {
      VerbEndingType.u => '-u',
      VerbEndingType.tsu => '-tsu',
      VerbEndingType.ku => '-ku',
      VerbEndingType.gu => '-gu',
      VerbEndingType.su => '-su',
      VerbEndingType.bu => '-bu',
      VerbEndingType.mu => '-mu',
      VerbEndingType.aru => '-aru',
      VerbEndingType.uru => '-uru',
      VerbEndingType.oru => '-oru',
      VerbEndingType.iru => '-iru',
      VerbEndingType.eru => '-eru',
      VerbEndingType.nu => '-nu',
      VerbEndingType.iruGodan => '-iru godan',
      VerbEndingType.eruGodan => '-eru godan',
      VerbEndingType.ru => '-ru',
    };
