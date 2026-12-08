import 'package:nalelu/lang_data/numbers.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/shared/nrs_flutter_lib/n_coach_tip_sheet.dart';

/// Which numbers a coach tip shows as examples. The heading and the cards
/// come from the same value, so they can't disagree.
enum CoachTipNumbers {
  sino('sinoNumbersShort'),
  native('nativeNumbers');

  const CoachTipNumbers(this._titleKey);

  final String _titleKey;

  String get title => NA.t(_titleKey);

  /// 1, 2 and 3 from the number bank: いち, に, さん or ひとつ, ふたつ, みっつ.
  List<NCoachTipExample> get examples => [
        for (final number in switch (this) {
          CoachTipNumbers.sino => sinoNumberBank,
          CoachTipNumbers.native => nativeNumberBank,
        })
          if (number.digit >= 1 && number.digit <= 3)
            NCoachTipExample(
              number: '${number.digit}',
              reading: number.written,
            ),
      ];
}
