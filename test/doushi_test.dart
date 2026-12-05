import 'package:flutter_test/flutter_test.dart';
import 'package:nalelu/lang_data/doushi.dart';

void main() {
  test('classifies the supplied verb ending patterns', () {
    VerbEndingType endingOf(String infinitive) => doushiBank
        .firstWhere((verb) => verb.infinitive == infinitive)
        .verbEndingType;

    const expectedEndings = {
      '買う': VerbEndingType.u,
      '座る': VerbEndingType.aru,
      '作る': VerbEndingType.uru,
      '登る': VerbEndingType.oru,
      '待つ': VerbEndingType.tsu,
      '聞く': VerbEndingType.ku,
      '話す': VerbEndingType.su,
      '飛ぶ': VerbEndingType.bu,
      '読む': VerbEndingType.mu,
      '泳ぐ': VerbEndingType.gu,
      '見る': VerbEndingType.iru,
      '食べる': VerbEndingType.eru,
      '知る': VerbEndingType.iruGodan,
      '切る': VerbEndingType.iruGodan,
      '帰る': VerbEndingType.eruGodan,
      'する': VerbEndingType.suru,
      '来る': VerbEndingType.kuru,
    };

    for (final entry in expectedEndings.entries) {
      expect(endingOf(entry.key), entry.value, reason: entry.key);
    }
  });

  test('serializes only the infinitive and resolves it to the bank object', () {
    final verb = doushiBank.first;
    final savedJson = verb.toJson();

    expect(savedJson, {'infinitive': verb.infinitive});
    expect(identical(Doushi.fromJson(savedJson), verb), isTrue);

    final oldSavedJson = {...savedJson, 'root': verb.root};
    expect(identical(Doushi.fromJson(oldSavedJson), verb), isTrue);
  });
}
