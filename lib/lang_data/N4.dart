import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/kanji.dart';

List<Kanji> kanjiN4Bank = [
  Kanji(
      translation: NA.t('夕'),
      kanji: '夕',
      onYomi: 'セキ',
      kunYomi: 'ゆう',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yuugataniamegafutta'),
            phraseParts: [
              FuriText(text: '夕', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'がた', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: 'ふ'),
              FuriText(text: 'った'),
            ],
            answer: 'ゆうがた'),
        PhraseAnswer(
            translation: NA.t('yuushokuhananjidesuka'),
            phraseParts: [
              FuriText(text: '夕', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ゆうしょく'),
        PhraseAnswer(
            translation: NA.t('yuuhigakireidesune'),
            phraseParts: [
              FuriText(text: '夕', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'ひ', emphasize: true),
              FuriText(text: 'がきれいですね'),
            ],
            answer: 'ゆうひ'),
      ]),
  Kanji(
      translation: NA.t('始'),
      kanji: '始',
      onYomi: 'シ',
      kunYomi: 'はじ(める), -はじ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jugyougahajimaru'),
            phraseParts: [
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'が'),
              FuriText(text: '始', furigana: '？', emphasize: true),
              FuriText(text: 'まる', emphasize: true),
            ],
            answer: 'はじまる'),
        PhraseAnswer(
            translation: NA.t('raishuukarahajimemasu'),
            phraseParts: [
              FuriText(text: '来週', furigana: 'らいしゅう'),
              FuriText(text: 'から'),
              FuriText(text: '始', furigana: '？', emphasize: true),
              FuriText(text: 'めます', emphasize: true),
            ],
            answer: 'はじめます'),
        PhraseAnswer(
            translation: NA.t('shikenwokaishishimasu'),
            phraseParts: [
              FuriText(text: '試験', furigana: 'しけん'),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'かい', emphasize: true),
              FuriText(text: '始', furigana: '？', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'かいし'),
      ]),
  Kanji(
      translation: NA.t('字'),
      kanji: '字',
      onYomi: 'ジ',
      kunYomi: 'あざ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jigakireidesune'),
            phraseParts: [
              FuriText(text: '字', furigana: '？', emphasize: true),
              FuriText(text: 'がきれいですね'),
            ],
            answer: 'じ'),
        PhraseAnswer(
            translation: NA.t('kanjiworenshuusuru'),
            phraseParts: [
              FuriText(text: '漢', furigana: 'かん', emphasize: true),
              FuriText(text: '字', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '練習', furigana: 'れんしゅう'),
              FuriText(text: 'する'),
            ],
            answer: 'かんじ'),
        PhraseAnswer(
            translation: NA.t('mojigachiisakuteyomenai'),
            phraseParts: [
              FuriText(text: '文', furigana: 'も', emphasize: true),
              FuriText(text: '字', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '小', furigana: 'ちい'),
              FuriText(text: 'さくて'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'めない'),
            ],
            answer: 'もじ'),
      ]),
  Kanji(
      translation: NA.t('室'),
      kanji: '室',
      onYomi: 'シツ',
      kunYomi: 'むろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoushitsudematteimasu'),
            phraseParts: [
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: '室', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'っています'),
            ],
            answer: 'きょうしつ'),
        PhraseAnswer(
            translation: NA.t('kaigishitsuhadokodesuka'),
            phraseParts: [
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: '議', furigana: 'ぎ', emphasize: true),
              FuriText(text: '室', furigana: '？', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'かいぎしつ'),
        PhraseAnswer(
            translation: NA.t('shitsunaihakinendesu'),
            phraseParts: [
              FuriText(text: '室', furigana: '？', emphasize: true),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '禁煙', furigana: 'きんえん'),
              FuriText(text: 'です'),
            ],
            answer: 'しつない'),
      ]),
  Kanji(
      translation: NA.t('屋'),
      kanji: '屋',
      onYomi: 'オク',
      kunYomi: 'や',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heyawosoujisuru'),
            phraseParts: [
              FuriText(text: '部', furigana: 'へ', emphasize: true),
              FuriText(text: '屋', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '掃除', furigana: 'そうじ'),
              FuriText(text: 'する'),
            ],
            answer: 'へや'),
        PhraseAnswer(
            translation: NA.t('okujoukarahanabigamieru'),
            phraseParts: [
              FuriText(text: '屋', furigana: '？', emphasize: true),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: 'から'),
              FuriText(text: '花火', furigana: 'はなび'),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'おくじょう'),
        PhraseAnswer(
            translation: NA.t('honyaniyottekaeru'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '屋', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '寄', furigana: 'よ'),
              FuriText(text: 'って'),
              FuriText(text: '帰', furigana: 'かえ'),
              FuriText(text: 'る'),
            ],
            answer: 'ほんや'),
      ]),
  Kanji(
      translation: NA.t('工'),
      kanji: '工',
      onYomi: 'コウ, ク',
      kunYomi: 'たくみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokohakoujichuudesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '工', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'こうじちゅう'),
        PhraseAnswer(
            translation: NA.t('chichihadaikudesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '工', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'だいく'),
        PhraseAnswer(
            translation: NA.t('koujoukengakuniitta'),
            phraseParts: [
              FuriText(text: '工', furigana: '？', emphasize: true),
              FuriText(text: '場', furigana: 'じょう', emphasize: true),
              FuriText(text: '見学', furigana: 'けんがく'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'った'),
            ],
            answer: 'こうじょう'),
      ]),
  Kanji(
      translation: NA.t('度'),
      kanji: '度',
      onYomi: 'ド, ト',
      kunYomi: 'たび',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kondoisshoniikimashou'),
            phraseParts: [
              FuriText(text: '今', furigana: 'こん', emphasize: true),
              FuriText(text: '度', furigana: '？', emphasize: true),
              FuriText(text: '一緒', furigana: 'いっしょ'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きましょう'),
            ],
            answer: 'こんど'),
        PhraseAnswer(
            translation: NA.t('mouichidoittekudasai'),
            phraseParts: [
              FuriText(text: 'もう'),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '度', furigana: '？', emphasize: true),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'ってください'),
            ],
            answer: 'いちど'),
        PhraseAnswer(
            translation: NA.t('shashinwomirutabiniomoidasu'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
              FuriText(text: '度', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '思', furigana: 'おも'),
              FuriText(text: 'い'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'す'),
            ],
            answer: 'たび'),
      ]),
  Kanji(
      translation: NA.t('建'),
      kanji: '建',
      onYomi: 'ケン, コン',
      kunYomi: 'た(てる), た(て), -だ(て), たて',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iewotateru'),
            phraseParts: [
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'を'),
              FuriText(text: '建', furigana: '？', emphasize: true),
              FuriText(text: 'てる', emphasize: true),
            ],
            answer: 'たてる'),
        PhraseAnswer(
            translation: NA.t('anotatemonohanandesuka'),
            phraseParts: [
              FuriText(text: 'あの'),
              FuriText(text: '建', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'たてもの'),
        PhraseAnswer(
            translation: NA.t('daigakudekenchikuwobenkyoushiteiru'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'で'),
              FuriText(text: '建', furigana: '？', emphasize: true),
              FuriText(text: '築', furigana: 'ちく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'している'),
            ],
            answer: 'けんちく'),
      ]),
  Kanji(
      translation: NA.t('弟'),
      kanji: '弟',
      onYomi: 'テイ, ダイ',
      kunYomi: 'おとうと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('otoutohakoukouseidesu'),
            phraseParts: [
              FuriText(text: '弟', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '高校生', furigana: 'こうこうせい'),
              FuriText(text: 'です'),
            ],
            answer: 'おとうと'),
        PhraseAnswer(
            translation: NA.t('kyoudaihaimasuka'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'きょう', emphasize: true),
              FuriText(text: '弟', furigana: '？', emphasize: true),
              FuriText(text: 'はいますか？'),
            ],
            answer: 'きょうだい'),
        PhraseAnswer(
            translation: NA.t('otoutosanhanansaidesuka'),
            phraseParts: [
              FuriText(text: '弟', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何歳', furigana: 'なんさい'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おとうとさん'),
      ]),
  Kanji(
      translation: NA.t('待'),
      kanji: '待',
      onYomi: 'タイ',
      kunYomi: 'ま(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chottomattekudasai'),
            phraseParts: [
              FuriText(text: 'ちょっと'),
              FuriText(text: '待', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'まって'),
        PhraseAnswer(
            translation: NA.t('ekidetomodachiwomatsu'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'を'),
              FuriText(text: '待', furigana: '？', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
            ],
            answer: 'まつ'),
        PhraseAnswer(
            translation: NA.t('paatiinishoutaisareta'),
            phraseParts: [
              FuriText(text: 'パーティー', furigana: 'party'),
              FuriText(text: 'に'),
              FuriText(text: '招', furigana: 'しょう', emphasize: true),
              FuriText(text: '待', furigana: '？', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'しょうたい'),
      ]),
  Kanji(
      translation: NA.t('意'),
      kanji: '意',
      onYomi: 'イ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokotobanoimihanandesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '言葉', furigana: 'ことば'),
              FuriText(text: 'の'),
              FuriText(text: '意', furigana: '？', emphasize: true),
              FuriText(text: '味', furigana: 'み', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'いみ'),
        PhraseAnswer(
            translation: NA.t('kurumanichuuishitekudasai'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'に'),
              FuriText(text: '注', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '意', furigana: '？', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'ちゅうい'),
        PhraseAnswer(
            translation: NA.t('iiikendesune'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '意', furigana: '？', emphasize: true),
              FuriText(text: '見', furigana: 'けん', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'いけん'),
      ]),
  Kanji(
      translation: NA.t('手'),
      kanji: '手',
      onYomi: 'シュ',
      kunYomi: 'て',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tewoarau'),
            phraseParts: [
              FuriText(text: '手', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '洗', furigana: 'あら'),
              FuriText(text: 'う'),
            ],
            answer: 'て'),
        PhraseAnswer(
            translation: NA.t('tegamiwokaku'),
            phraseParts: [
              FuriText(text: '手', furigana: '？', emphasize: true),
              FuriText(text: '紙', furigana: 'がみ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'てがみ'),
        PhraseAnswer(
            translation: NA.t('kashuninaritai'),
            phraseParts: [
              FuriText(text: '歌', furigana: 'か', emphasize: true),
              FuriText(text: '手', furigana: '？', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'かしゅ'),
      ]),
  Kanji(
      translation: NA.t('不'),
      kanji: '不',
      onYomi: 'フ, ブ',
      kunYomi: '-',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoekihafubendesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'は'),
              FuriText(text: '不', furigana: '？', emphasize: true),
              FuriText(text: '便', furigana: 'べん', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ふべん'),
        PhraseAnswer(
            translation: NA.t('hitorideikunohafuanda'),
            phraseParts: [
              FuriText(text: '一人', furigana: 'ひとり'),
              FuriText(text: 'で'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'くのは'),
              FuriText(text: '不', furigana: '？', emphasize: true),
              FuriText(text: '安', furigana: 'あん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ふあん'),
        PhraseAnswer(
            translation: NA.t('saikinundoubusokudesu'),
            phraseParts: [
              FuriText(text: '最近', furigana: 'さいきん'),
              FuriText(text: '運', furigana: 'うん', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '不', furigana: '？', emphasize: true),
              FuriText(text: '足', furigana: 'そく', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'うんどうぶそく'),
      ]),
  Kanji(
      translation: NA.t('世'),
      kanji: '世',
      onYomi: 'セイ, セ',
      kunYomi: 'よ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sekaideichibantakaiyama'),
            phraseParts: [
              FuriText(text: '世', furigana: '？', emphasize: true),
              FuriText(text: '界', furigana: 'かい', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '一番', furigana: 'いちばん'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
              FuriText(text: '山', furigana: 'やま'),
            ],
            answer: 'せかい'),
        PhraseAnswer(
            translation: NA.t('osewaninarimashita'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '世', furigana: '？', emphasize: true),
              FuriText(text: '話', furigana: 'わ', emphasize: true),
              FuriText(text: 'になりました'),
            ],
            answer: 'せわ'),
        PhraseAnswer(
            translation: NA.t('imahanijuuisseikidesu'),
            phraseParts: [
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: 'は'),
              FuriText(text: '21', furigana: 'にじゅういっ', emphasize: true),
              FuriText(text: '世', furigana: '？', emphasize: true),
              FuriText(text: '紀', furigana: 'き', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'にじゅういっせいき'),
        PhraseAnswer(
            translation: NA.t('yononakaokanegasubetejanai'),
            phraseParts: [
              FuriText(text: '世', furigana: '？', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '中', furigana: 'なか', emphasize: true),
              FuriText(text: '、お'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'がすべてじゃない'),
            ],
            answer: 'よのなか'),
      ]),
  Kanji(
      translation: NA.t('主'),
      kanji: '主',
      onYomi: 'シュ',
      kunYomi: 'ぬし, おも',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('goshujinhaogenkidesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '主', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '元気', furigana: 'げんき'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'しゅじん'),
        PhraseAnswer(
            translation: NA.t('omonariyuuhanandesuka'),
            phraseParts: [
              FuriText(text: '主', furigana: '？', emphasize: true),
              FuriText(text: 'な', emphasize: true),
              FuriText(text: '理由', furigana: 'りゆう'),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おもな'),
        PhraseAnswer(
            translation: NA.t('mochinushiwosagashiteimasu'),
            phraseParts: [
              FuriText(text: '持', furigana: 'も', emphasize: true),
              FuriText(text: 'ち', emphasize: true),
              FuriText(text: '主', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'しています'),
            ],
            answer: 'もちぬし'),
      ]),
  Kanji(
      translation: NA.t('京'),
      kanji: '京',
      onYomi: 'キョウ, ケイ',
      kunYomi: 'みやこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toukyounisundeimasu'),
            phraseParts: [
              FuriText(text: '東', furigana: 'とう', emphasize: true),
              FuriText(text: '京', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'とうきょう'),
        PhraseAnswer(
            translation: NA.t('kyoutonooterawominiiku'),
            phraseParts: [
              FuriText(text: '京', furigana: '？', emphasize: true),
              FuriText(text: '都', furigana: 'と', emphasize: true),
              FuriText(text: 'のお'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'きょうと'),
        PhraseAnswer(
            translation: NA.t('daigakunihairutamenijoukyoushita'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'るために'),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: '京', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'じょうきょう'),
      ]),
  Kanji(
      translation: NA.t('仕'),
      kanji: '仕',
      onYomi: 'シ, ジ',
      kunYomi: 'つか(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shigotogaisogashii'),
            phraseParts: [
              FuriText(text: '仕', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'ごと', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '忙', furigana: 'いそが'),
              FuriText(text: 'しい'),
            ],
            answer: 'しごと'),
        PhraseAnswer(
            translation: NA.t('shikataganai'),
            phraseParts: [
              FuriText(text: '仕', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'かた', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'しかた'),
        PhraseAnswer(
            translation: NA.t('konokikainoshikumigawakaranai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '機械', furigana: 'きかい'),
              FuriText(text: 'の'),
              FuriText(text: '仕', furigana: '？', emphasize: true),
              FuriText(text: '組', furigana: 'く', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'がわからない'),
            ],
            answer: 'しくみ'),
      ]),
  Kanji(
      translation: NA.t('代'),
      kanji: '代',
      onYomi: 'ダイ, タイ',
      kunYomi: 'か(わる), か(わり)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jidaigakawatta'),
            phraseParts: [
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: '代', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'わった'),
            ],
            answer: 'じだい'),
        PhraseAnswer(
            translation: NA.t('hahanokawariniiku'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'の'),
              FuriText(text: '代', furigana: '？', emphasize: true),
              FuriText(text: 'わり', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'かわり'),
        PhraseAnswer(
            translation: NA.t('untenwokoutaishiyou'),
            phraseParts: [
              FuriText(text: '運転', furigana: 'うんてん'),
              FuriText(text: 'を'),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '代', furigana: '？', emphasize: true),
              FuriText(text: 'しよう'),
            ],
            answer: 'こうたい'),
      ]),
  Kanji(
      translation: NA.t('以'),
      kanji: '以',
      onYomi: 'イ',
      kunYomi: 'もっ(て)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ijoudesu'),
            phraseParts: [
              FuriText(text: '以', furigana: '？', emphasize: true),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'いじょう'),
        PhraseAnswer(
            translation: NA.t('gosaiikahamuryoudesu'),
            phraseParts: [
              FuriText(text: '五歳', furigana: 'ごさい'),
              FuriText(text: '以', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '無料', furigana: 'むりょう'),
              FuriText(text: 'です'),
            ],
            answer: 'いか'),
        PhraseAnswer(
            translation: NA.t('nihongoigaimohanasemasuka'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: '以', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: 'も'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'せますか？'),
            ],
            answer: 'いがい'),
      ]),
  Kanji(
      translation: NA.t('借'),
      kanji: '借',
      onYomi: 'シャク',
      kunYomi: 'か(りる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toshokandehonwokariru'),
            phraseParts: [
              FuriText(text: '図書館', furigana: 'としょかん'),
              FuriText(text: 'で'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '借', furigana: '？', emphasize: true),
              FuriText(text: 'りる', emphasize: true),
            ],
            answer: 'かりる'),
        PhraseAnswer(
            translation: NA.t('penwokaritemoiidesuka'),
            phraseParts: [
              FuriText(text: 'ペン', furigana: 'pen'),
              FuriText(text: 'を'),
              FuriText(text: '借', furigana: '？', emphasize: true),
              FuriText(text: 'りても', emphasize: true),
              FuriText(text: 'いいですか？'),
            ],
            answer: 'かりても'),
        PhraseAnswer(
            translation: NA.t('shakkingaaru'),
            phraseParts: [
              FuriText(text: '借', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'しゃっきん'),
      ]),
  Kanji(
      translation: NA.t('公'),
      kanji: '公',
      onYomi: 'コウ',
      kunYomi: 'おおやけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kouendeasobu'),
            phraseParts: [
              FuriText(text: '公', furigana: '？', emphasize: true),
              FuriText(text: '園', furigana: 'えん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'こうえん'),
        PhraseAnswer(
            translation: NA.t('koumuinninaritai'),
            phraseParts: [
              FuriText(text: '公', furigana: '？', emphasize: true),
              FuriText(text: '務', furigana: 'む', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'こうむいん'),
        PhraseAnswer(
            translation: NA.t('konoeiganoshujinkouhadaredesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'の'),
              FuriText(text: '主', furigana: 'しゅ', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '公', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'しゅじんこう'),
      ]),
  Kanji(
      translation: NA.t('写'),
      kanji: '写',
      onYomi: 'シャ',
      kunYomi: 'うつ(す), うつ(る), うつ-',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shashinwotorimashou'),
            phraseParts: [
              FuriText(text: '写', furigana: '？', emphasize: true),
              FuriText(text: '真', furigana: 'しん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '撮', furigana: 'と'),
              FuriText(text: 'りましょう'),
            ],
            answer: 'しゃしん'),
        PhraseAnswer(
            translation: NA.t('tomodachinonootowoutsusu'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: 'ノート', furigana: 'notebook'),
              FuriText(text: 'を'),
              FuriText(text: '写', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'うつす'),
        PhraseAnswer(
            translation: NA.t('kireiniutsutteimasune'),
            phraseParts: [
              FuriText(text: 'きれいに'),
              FuriText(text: '写', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いますね'),
            ],
            answer: 'うつって'),
      ]),
  Kanji(
      translation: NA.t('冬'),
      kanji: '冬',
      onYomi: 'トウ',
      kunYomi: 'ふゆ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fuyuhasamui'),
            phraseParts: [
              FuriText(text: '冬', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'い'),
            ],
            answer: 'ふゆ'),
        PhraseAnswer(
            translation: NA.t('fuyuyasuminikunihekaeru'),
            phraseParts: [
              FuriText(text: '冬', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'やす', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '国', furigana: 'くに'),
              FuriText(text: 'へ'),
              FuriText(text: '帰', furigana: 'かえ'),
              FuriText(text: 'る'),
            ],
            answer: 'ふゆやすみ'),
        PhraseAnswer(
            translation: NA.t('kumahatouminsuru'),
            phraseParts: [
              FuriText(text: '熊', furigana: 'くま'),
              FuriText(text: 'は'),
              FuriText(text: '冬', furigana: '？', emphasize: true),
              FuriText(text: '眠', furigana: 'みん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'とうみん'),
      ]),
  Kanji(
      translation: NA.t('切'),
      kanji: '切',
      onYomi: 'セツ, サイ',
      kunYomi: 'き(る), -き(る), き(り), -き(り), き(れる), -き(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamiwokiru'),
            phraseParts: [
              FuriText(text: '紙', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '切', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'きる'),
        PhraseAnswer(
            translation: NA.t('shinsetsunahitodesune'),
            phraseParts: [
              FuriText(text: '親', furigana: 'しん', emphasize: true),
              FuriText(text: '切', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'ですね'),
            ],
            answer: 'しんせつ'),
        PhraseAnswer(
            translation: NA.t('yuubinkyokudekittewokau'),
            phraseParts: [
              FuriText(text: '郵便局', furigana: 'ゆうびんきょく'),
              FuriText(text: 'で'),
              FuriText(text: '切', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'きって'),
      ]),
  Kanji(
      translation: NA.t('別'),
      kanji: '別',
      onYomi: 'ベツ',
      kunYomi: 'わか(れる), わ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekidetomodachitowakareta'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'と'),
              FuriText(text: '別', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'わかれた'),
        PhraseAnswer(
            translation: NA.t('kyouhatokubetsunahidesu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '特', furigana: 'とく', emphasize: true),
              FuriText(text: '別', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'です'),
            ],
            answer: 'とくべつ'),
        PhraseAnswer(
            translation: NA.t('betsunomiseniikou'),
            phraseParts: [
              FuriText(text: '別', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'べつ'),
      ]),
  Kanji(
      translation: NA.t('力'),
      kanji: '力',
      onYomi: 'リョク, リキ, リイ',
      kunYomi: 'ちから',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('karehachikaragatsuyoi'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '力', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '強', furigana: 'つよ'),
              FuriText(text: 'い'),
            ],
            answer: 'ちから'),
        PhraseAnswer(
            translation: NA.t('doryokugataisetsudesu'),
            phraseParts: [
              FuriText(text: '努', furigana: 'ど', emphasize: true),
              FuriText(text: '力', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'です'),
            ],
            answer: 'どりょく'),
        PhraseAnswer(
            translation: NA.t('rikishihakaradagaookii'),
            phraseParts: [
              FuriText(text: '力', furigana: '？', emphasize: true),
              FuriText(text: '士', furigana: 'し', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'りきし'),
      ]),
  Kanji(
      translation: NA.t('勉'),
      kanji: '勉',
      onYomi: 'ベン',
      kunYomi: 'つと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maibanbenkyousuru'),
            phraseParts: [
              FuriText(text: '毎晩', furigana: 'まいばん'),
              FuriText(text: '勉', furigana: '？', emphasize: true),
              FuriText(text: '強', furigana: 'きょう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'べんきょう'),
        PhraseAnswer(
            translation: NA.t('nannobenkyouwoshiteimasuka'),
            phraseParts: [
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'の'),
              FuriText(text: '勉', furigana: '？', emphasize: true),
              FuriText(text: '強', furigana: 'きょう', emphasize: true),
              FuriText(text: 'をしていますか？'),
            ],
            answer: 'べんきょう'),
        PhraseAnswer(
            translation: NA.t('karehakinbennahitodesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '勤', furigana: 'きん', emphasize: true),
              FuriText(text: '勉', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'きんべん'),
      ]),
  Kanji(
      translation: NA.t('動'),
      kanji: '動',
      onYomi: 'ドウ',
      kunYomi: 'うご(く), うご(かす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kurumagaugokanai'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'が'),
              FuriText(text: '動', furigana: '？', emphasize: true),
              FuriText(text: 'かない', emphasize: true),
            ],
            answer: 'うごかない'),
        PhraseAnswer(
            translation: NA.t('tsukuewougokasu'),
            phraseParts: [
              FuriText(text: '机', furigana: 'つくえ'),
              FuriText(text: 'を'),
              FuriText(text: '動', furigana: '？', emphasize: true),
              FuriText(text: 'かす', emphasize: true),
            ],
            answer: 'うごかす'),
        PhraseAnswer(
            translation: NA.t('doubutsugasukidesu'),
            phraseParts: [
              FuriText(text: '動', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'どうぶつ'),
      ]),
  Kanji(
      translation: NA.t('医'),
      kanji: '医',
      onYomi: 'イ',
      kunYomi: 'い(やす), い(する), くすし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ishaninaritai'),
            phraseParts: [
              FuriText(text: '医', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'いしゃ'),
        PhraseAnswer(
            translation: NA.t('ashitahaishaniiku'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: '歯', furigana: 'は', emphasize: true),
              FuriText(text: '医', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'はいしゃ'),
        PhraseAnswer(
            translation: NA.t('daigakudeigakuwomanabu'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'で'),
              FuriText(text: '医', furigana: '？', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'いがく'),
      ]),
  Kanji(
      translation: NA.t('去'),
      kanji: '去',
      onYomi: 'キョ, コ',
      kunYomi: 'さ(る), -さ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyonennihonnikimashita'),
            phraseParts: [
              FuriText(text: '去', furigana: '？', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'に'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ました'),
            ],
            answer: 'きょねん'),
        PhraseAnswer(
            translation: NA.t('kakonokotohawasureyou'),
            phraseParts: [
              FuriText(text: '過', furigana: 'か', emphasize: true),
              FuriText(text: '去', furigana: '？', emphasize: true),
              FuriText(text: 'のことは'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れよう'),
            ],
            answer: 'かこ'),
        PhraseAnswer(
            translation: NA.t('taifuugasatta'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'が'),
              FuriText(text: '去', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'さった'),
      ]),
  Kanji(
      translation: NA.t('口'),
      kanji: '口',
      onYomi: 'コウ, ク',
      kunYomi: 'くち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kuchiwoookikuaketekudasai'),
            phraseParts: [
              FuriText(text: '口', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きく'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'けてください'),
            ],
            answer: 'くち'),
        PhraseAnswer(
            translation: NA.t('deguchihadokodesuka'),
            phraseParts: [
              FuriText(text: '出', furigana: 'で', emphasize: true),
              FuriText(text: '口', furigana: '？', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'でぐち'),
        PhraseAnswer(
            translation: NA.t('jinkougahetteiru'),
            phraseParts: [
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '口', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '減', furigana: 'へ'),
              FuriText(text: 'っている'),
            ],
            answer: 'じんこう'),
        PhraseAnswer(
            translation: NA.t('yasashiikuchoudehanasu'),
            phraseParts: [
              FuriText(text: '優', furigana: 'やさ'),
              FuriText(text: 'しい'),
              FuriText(text: '口', furigana: '？', emphasize: true),
              FuriText(text: '調', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'くちょう'),
      ]),
  Kanji(
      translation: NA.t('台'),
      kanji: '台',
      onYomi: 'ダイ, タイ',
      kunYomi: 'うてな, われ, つかさ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taifuugakimasu'),
            phraseParts: [
              FuriText(text: '台', furigana: '？', emphasize: true),
              FuriText(text: '風', furigana: 'ふう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ます'),
            ],
            answer: 'たいふう'),
        PhraseAnswer(
            translation: NA.t('daidokoroderyouriwosuru'),
            phraseParts: [
              FuriText(text: '台', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'どころ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'をする'),
            ],
            answer: 'だいどころ'),
        PhraseAnswer(
            translation: NA.t('kurumaganidaiarimasu'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'が'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '台', furigana: '？', emphasize: true),
              FuriText(text: 'あります'),
            ],
            answer: 'にだい'),
      ]),
  Kanji(
      translation: NA.t('同'),
      kanji: '同',
      onYomi: 'ドウ',
      kunYomi: 'おな(じ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashitachihaonajikurasudesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'たちは'),
              FuriText(text: '同', furigana: '？', emphasize: true),
              FuriText(text: 'じ', emphasize: true),
              FuriText(text: 'クラス', furigana: 'class'),
              FuriText(text: 'です'),
            ],
            answer: 'おなじ'),
        PhraseAnswer(
            translation: NA.t('futarigadoujinikotaeta'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'が'),
              FuriText(text: '同', furigana: '？', emphasize: true),
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えた'),
            ],
            answer: 'どうじ'),
        PhraseAnswer(
            translation: NA.t('douryoutohirugohanwotaberu'),
            phraseParts: [
              FuriText(text: '同', furigana: '？', emphasize: true),
              FuriText(text: '僚', furigana: 'りょう', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '昼', furigana: 'ひる'),
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'どうりょう'),
      ]),
  Kanji(
      translation: NA.t('味'),
      kanji: '味',
      onYomi: 'ミ',
      kunYomi: 'あじ, あじわ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ajihadoudesuka'),
            phraseParts: [
              FuriText(text: '味', furigana: '？', emphasize: true),
              FuriText(text: 'はどうですか？'),
            ],
            answer: 'あじ'),
        PhraseAnswer(
            translation: NA.t('nihonnobunkanikyoumigaaru'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '文化', furigana: 'ぶんか'),
              FuriText(text: 'に'),
              FuriText(text: '興', furigana: 'きょう', emphasize: true),
              FuriText(text: '味', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'きょうみ'),
        PhraseAnswer(
            translation: NA.t('yokuajiwattetabetekudasai'),
            phraseParts: [
              FuriText(text: 'よく'),
              FuriText(text: '味', furigana: '？', emphasize: true),
              FuriText(text: 'わって', emphasize: true),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べてください'),
            ],
            answer: 'あじわって'),
      ]),
  Kanji(
      translation: NA.t('品'),
      kanji: '品',
      onYomi: 'ヒン',
      kunYomi: 'しな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoshouhinhaninkidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '商', furigana: 'しょう', emphasize: true),
              FuriText(text: '品', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '人気', furigana: 'にんき'),
              FuriText(text: 'です'),
            ],
            answer: 'しょうひん'),
        PhraseAnswer(
            translation: NA.t('sumimasenshinagiredesu'),
            phraseParts: [
              FuriText(text: 'すみません、'),
              FuriText(text: '品', furigana: '？', emphasize: true),
              FuriText(text: '切', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しなぎれ'),
        PhraseAnswer(
            translation: NA.t('yuumeinasakuhindesu'),
            phraseParts: [
              FuriText(text: '有名', furigana: 'ゆうめい'),
              FuriText(text: 'な'),
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: '品', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'さくひん'),
      ]),
  Kanji(
      translation: NA.t('員'),
      kanji: '員',
      onYomi: 'イン',
      kunYomi: '-',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('teninsannikiku'),
            phraseParts: [
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: '員', furigana: '？', emphasize: true),
              FuriText(text: 'さんに'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'てんいん'),
        PhraseAnswer(
            translation: NA.t('anihakaishaindesu'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'あに'),
              FuriText(text: 'は'),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: '社', furigana: 'しゃ', emphasize: true),
              FuriText(text: '員', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'かいしゃいん'),
        PhraseAnswer(
            translation: NA.t('zeninkimashita'),
            phraseParts: [
              FuriText(text: '全', furigana: 'ぜん', emphasize: true),
              FuriText(text: '員', furigana: '？', emphasize: true),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ました'),
            ],
            answer: 'ぜんいん'),
      ]),
  Kanji(
      translation: NA.t('問'),
      kanji: '問',
      onYomi: 'モン',
      kunYomi: 'と(う), と(い), -と(い), とん',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shitsumonhaarimasuka'),
            phraseParts: [
              FuriText(text: '質', furigana: 'しつ', emphasize: true),
              FuriText(text: '問', furigana: '？', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'しつもん'),
        PhraseAnswer(
            translation: NA.t('konomondaihamuzukashii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '問', furigana: '？', emphasize: true),
              FuriText(text: '題', furigana: 'だい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しい'),
            ],
            answer: 'もんだい'),
        PhraseAnswer(
            translation: NA.t('otoiawasehakochira'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '問', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '合', furigana: 'あ', emphasize: true),
              FuriText(text: 'わせ', emphasize: true),
              FuriText(text: 'はこちら'),
            ],
            answer: 'といあわせ'),
      ]),
  Kanji(
      translation: NA.t('地'),
      kanji: '地',
      onYomi: 'チ, ジ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chikatetsudeikimasu'),
            phraseParts: [
              FuriText(text: '地', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: '鉄', furigana: 'てつ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きます'),
            ],
            answer: 'ちかてつ'),
        PhraseAnswer(
            translation: NA.t('sakkijishingaatta'),
            phraseParts: [
              FuriText(text: 'さっき'),
              FuriText(text: '地', furigana: '？', emphasize: true),
              FuriText(text: '震', furigana: 'しん', emphasize: true),
              FuriText(text: 'があった'),
            ],
            answer: 'じしん'),
        PhraseAnswer(
            translation: NA.t('konotochihatakai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '土', furigana: 'と', emphasize: true),
              FuriText(text: '地', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'とち'),
      ]),
  Kanji(
      translation: NA.t('堂'),
      kanji: '堂',
      onYomi: 'ドウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shokudoudehirugohanwotaberu'),
            phraseParts: [
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: '堂', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '昼', furigana: 'ひる'),
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'しょくどう'),
        PhraseAnswer(
            translation: NA.t('koudouniatsumattekudasai'),
            phraseParts: [
              FuriText(text: '講', furigana: 'こう', emphasize: true),
              FuriText(text: '堂', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'まってください'),
            ],
            answer: 'こうどう'),
        PhraseAnswer(
            translation: NA.t('oteranohondounihairu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'の'),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '堂', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'ほんどう'),
      ]),
  Kanji(
      translation: NA.t('場'),
      kanji: '場',
      onYomi: 'ジョウ, チョウ',
      kunYomi: 'ば',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bashowooshietekudasai'),
            phraseParts: [
              FuriText(text: '場', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'ばしょ'),
        PhraseAnswer(
            translation: NA.t('chuushajouhaarimasuka'),
            phraseParts: [
              FuriText(text: '駐', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: '場', furigana: '？', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'ちゅうしゃじょう'),
        PhraseAnswer(
            translation: NA.t('sonobaaiharenrakushitekudasai'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '場', furigana: '？', emphasize: true),
              FuriText(text: '合', furigana: 'あい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '連絡', furigana: 'れんらく'),
              FuriText(text: 'してください'),
            ],
            answer: 'ばあい'),
      ]),
  Kanji(
      translation: NA.t('売'),
      kanji: '売',
      onYomi: 'バイ',
      kunYomi: 'う(る), う(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chikettohaurikiredesu'),
            phraseParts: [
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'は'),
              FuriText(text: '売', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '切', furigana: 'き', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'うりきれ'),
        PhraseAnswer(
            translation: NA.t('konomisehayasaiwoutteiru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'は'),
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'を'),
              FuriText(text: '売', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'うって'),
        PhraseAnswer(
            translation: NA.t('chikakunijidouhanbaikihaarimasuka'),
            phraseParts: [
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'くに'),
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '販', furigana: 'はん', emphasize: true),
              FuriText(text: '売', furigana: '？', emphasize: true),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'じどうはんばいき'),
      ]),
  Kanji(
      translation: NA.t('夏'),
      kanji: '夏',
      onYomi: 'カ, ガ',
      kunYomi: 'なつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihonnonatsuhaatsui'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '夏', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'い'),
            ],
            answer: 'なつ'),
        PhraseAnswer(
            translation: NA.t('natsuyasuminiuminiiku'),
            phraseParts: [
              FuriText(text: '夏', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'やす', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'なつやすみ'),
        PhraseAnswer(
            translation: NA.t('kakikyuugyounooshirase'),
            phraseParts: [
              FuriText(text: '夏', furigana: '？', emphasize: true),
              FuriText(text: '季', furigana: 'き', emphasize: true),
              FuriText(text: '休', furigana: 'きゅう', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'のお'),
              FuriText(text: '知', furigana: 'し'),
              FuriText(text: 'らせ'),
            ],
            answer: 'かききゅうぎょう'),
      ]),
  Kanji(
      translation: NA.t('夜'),
      kanji: '夜',
      onYomi: 'ヤ',
      kunYomi: 'よ, よる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konomachinoyoruhashizukadesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'の'),
              FuriText(text: '夜', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '静', furigana: 'しず'),
              FuriText(text: 'かです'),
            ],
            answer: 'よる'),
        PhraseAnswer(
            translation: NA.t('konyahatsukigakireidesu'),
            phraseParts: [
              FuriText(text: '今', furigana: 'こん', emphasize: true),
              FuriText(text: '夜', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '月', furigana: 'つき'),
              FuriText(text: 'がきれいです'),
            ],
            answer: 'こんや'),
        PhraseAnswer(
            translation: NA.t('yonakanimegasameta'),
            phraseParts: [
              FuriText(text: '夜', furigana: '？', emphasize: true),
              FuriText(text: '中', furigana: 'なか', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'が'),
              FuriText(text: '覚', furigana: 'さ'),
              FuriText(text: 'めた'),
            ],
            answer: 'よなか'),
      ]),
  Kanji(
      translation: NA.t('妹'),
      kanji: '妹',
      onYomi: 'マイ',
      kunYomi: 'いもうと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kouendeimoutotoasobu'),
            phraseParts: [
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'で'),
              FuriText(text: '妹', furigana: '？', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'いもうと'),
        PhraseAnswer(
            translation: NA.t('imoutosanhanansaidesuka'),
            phraseParts: [
              FuriText(text: '妹', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何歳', furigana: 'なんさい'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'いもうとさん'),
        PhraseAnswer(
            translation: NA.t('watashitachihasanninshimaidesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'たちは'),
              FuriText(text: '三人', furigana: 'さんにん'),
              FuriText(text: '姉', furigana: 'し', emphasize: true),
              FuriText(text: '妹', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しまい'),
      ]),
  Kanji(
      translation: NA.t('姉'),
      kanji: '姉',
      onYomi: 'シ',
      kunYomi: 'あね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anehatoukyounisundeiru'),
            phraseParts: [
              FuriText(text: '姉', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'あね'),
        PhraseAnswer(
            translation: NA.t('oneesanhaogenkidesuka'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '姉', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '元気', furigana: 'げんき'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おねえさん'),
        PhraseAnswer(
            translation: NA.t('nakanoiishimaidesune'),
            phraseParts: [
              FuriText(text: '仲', furigana: 'なか'),
              FuriText(text: 'のいい'),
              FuriText(text: '姉', furigana: '？', emphasize: true),
              FuriText(text: '妹', furigana: 'まい', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'しまい'),
      ]),
  Kanji(
      translation: NA.t('家'),
      kanji: '家',
      onYomi: 'カ, ケ',
      kunYomi: 'いえ, や',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iewotatetai'),
            phraseParts: [
              FuriText(text: '家', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '建', furigana: 'た'),
              FuriText(text: 'てたい'),
            ],
            answer: 'いえ'),
        PhraseAnswer(
            translation: NA.t('gokazokuhanannindesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '家', furigana: '？', emphasize: true),
              FuriText(text: '族', furigana: 'ぞく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何人', furigana: 'なんにん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'かぞく'),
        PhraseAnswer(
            translation: NA.t('toukyouhayachingatakai'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'は'),
              FuriText(text: '家', furigana: '？', emphasize: true),
              FuriText(text: '賃', furigana: 'ちん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'やちん'),
      ]),
  Kanji(
      translation: NA.t('広'),
      kanji: '広',
      onYomi: 'コウ',
      kunYomi: 'ひろ(い), ひろ(まる), ひろ(める), ひろ(がる), ひろ(げる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hiroiheyanisumitai'),
            phraseParts: [
              FuriText(text: '広', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'みたい'),
            ],
            answer: 'ひろい'),
        PhraseAnswer(
            translation: NA.t('uwasagahirogatta'),
            phraseParts: [
              FuriText(text: 'うわさが'),
              FuriText(text: '広', furigana: '？', emphasize: true),
              FuriText(text: 'がった', emphasize: true),
            ],
            answer: 'ひろがった'),
        PhraseAnswer(
            translation: NA.t('koukokuwomitekimashita'),
            phraseParts: [
              FuriText(text: '広', furigana: '？', emphasize: true),
              FuriText(text: '告', furigana: 'こく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'て'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ました'),
            ],
            answer: 'こうこく'),
      ]),
  Kanji(
      translation: NA.t('思'),
      kanji: '思',
      onYomi: 'シ',
      kunYomi: 'おも(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashimosouomoimasu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'もそう'),
              FuriText(text: '思', furigana: '？', emphasize: true),
              FuriText(text: 'います', emphasize: true),
            ],
            answer: 'おもいます'),
        PhraseAnswer(
            translation: NA.t('iiomoideninarimashita'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '思', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '出', furigana: 'で', emphasize: true),
              FuriText(text: 'になりました'),
            ],
            answer: 'おもいで'),
        PhraseAnswer(
            translation: NA.t('fushiginahanashidesune'),
            phraseParts: [
              FuriText(text: '不', furigana: 'ふ', emphasize: true),
              FuriText(text: '思', furigana: '？', emphasize: true),
              FuriText(text: '議', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '話', furigana: 'はなし'),
              FuriText(text: 'ですね'),
            ],
            answer: 'ふしぎ'),
      ]),
  Kanji(
      translation: NA.t('急'),
      kanji: '急',
      onYomi: 'キュウ',
      kunYomi: 'いそ(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('isoidekudasai'),
            phraseParts: [
              FuriText(text: '急', furigana: '？', emphasize: true),
              FuriText(text: 'いで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'いそいで'),
        PhraseAnswer(
            translation: NA.t('kyuuniamegafuttekita'),
            phraseParts: [
              FuriText(text: '急', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: 'ふ'),
              FuriText(text: 'ってきた'),
            ],
            answer: 'きゅうに'),
        PhraseAnswer(
            translation: NA.t('kyuukouhakonoekinitomarimasen'),
            phraseParts: [
              FuriText(text: '急', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: 'はこの'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'に'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まりません'),
            ],
            answer: 'きゅうこう'),
      ]),
  Kanji(
      translation: NA.t('悪'),
      kanji: '悪',
      onYomi: 'アク, オ',
      kunYomi: 'わる(い), わる-, あ(し), にく(い), -にく(い), ああ, いずくに, いずくんぞ, にく(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhatenkigawarui'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '天気', furigana: 'てんき'),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'わるい'),
        PhraseAnswer(
            translation: NA.t('saiakunoichinichidatta'),
            phraseParts: [
              FuriText(text: '最', furigana: 'さい', emphasize: true),
              FuriText(text: '悪', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '一日', furigana: 'いちにち'),
              FuriText(text: 'だった'),
            ],
            answer: 'さいあく'),
        PhraseAnswer(
            translation: NA.t('akumuwomita'),
            phraseParts: [
              FuriText(text: '悪', furigana: '？', emphasize: true),
              FuriText(text: '夢', furigana: 'む', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'あくむ'),
      ]),
  Kanji(
      translation: NA.t('銀'),
      kanji: '銀',
      onYomi: 'ギン',
      kunYomi: 'しろがね, ぎん',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ginkouhananjimadedesuka'),
            phraseParts: [
              FuriText(text: '銀', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'までですか？'),
            ],
            answer: 'ぎんこう'),
        PhraseAnswer(
            translation: NA.t('ginironokurumawokatta'),
            phraseParts: [
              FuriText(text: '銀', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'ぎんいろ'),
        PhraseAnswer(
            translation: NA.t('ginmedaruwototta'),
            phraseParts: [
              FuriText(text: '銀', furigana: '？', emphasize: true),
              FuriText(text: 'メダル', furigana: 'medal'),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'った'),
            ],
            answer: 'ぎん'),
      ]),
  Kanji(
      translation: NA.t('持'),
      kanji: '持',
      onYomi: 'ジ',
      kunYomi: 'もつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kasawomotteimasuka'),
            phraseParts: [
              FuriText(text: '傘', furigana: 'かさ'),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いますか？'),
            ],
            answer: 'もって'),
        PhraseAnswer(
            translation: NA.t('nimotsuwomochimashouka'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: '？', emphasize: true),
              FuriText(text: 'ちましょう', emphasize: true),
              FuriText(text: 'か？'),
            ],
            answer: 'もちましょう'),
        PhraseAnswer(
            translation: NA.t('nomimonohakakujijisanshitekudasai'),
            phraseParts: [
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'み'),
              FuriText(text: '物', furigana: 'もの'),
              FuriText(text: 'は'),
              FuriText(text: '各自', furigana: 'かくじ'),
              FuriText(text: '持', furigana: '？', emphasize: true),
              FuriText(text: '参', furigana: 'さん', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'じさん'),
      ]),
  Kanji(
      translation: NA.t('教'),
      kanji: '教',
      onYomi: 'キョウ',
      kunYomi: 'おしえる, おそわる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihongowooshietekudasai'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: '？', emphasize: true),
              FuriText(text: 'えて', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'おしえて'),
        PhraseAnswer(
            translation: NA.t('hahaniryouriwoosowatta'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'に'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: '？', emphasize: true),
              FuriText(text: 'わった', emphasize: true),
            ],
            answer: 'おそわった'),
        PhraseAnswer(
            translation: NA.t('kyoushitsuhanikaidesu'),
            phraseParts: [
              FuriText(text: '教', furigana: '？', emphasize: true),
              FuriText(text: '室', furigana: 'しつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '二階', furigana: 'にかい'),
              FuriText(text: 'です'),
            ],
            answer: 'きょうしつ'),
      ]),
  Kanji(
      translation: NA.t('文'),
      kanji: '文',
      onYomi: 'ブン, モン',
      kunYomi: 'ふみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakubunwokaku'),
            phraseParts: [
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: '文', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'さくぶん'),
        PhraseAnswer(
            translation: NA.t('gochuumonhaokimaridesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '注', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '文', furigana: '？', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'まりですか？'),
            ],
            answer: 'ちゅうもん'),
        PhraseAnswer(
            translation: NA.t('monkuwoiwanaide'),
            phraseParts: [
              FuriText(text: '文', furigana: '？', emphasize: true),
              FuriText(text: '句', furigana: 'く', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないで'),
            ],
            answer: 'もんく'),
      ]),
  Kanji(
      translation: NA.t('料'),
      kanji: '料',
      onYomi: 'リョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hahanoryourihaoishii'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'の'),
              FuriText(text: '料', furigana: '？', emphasize: true),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: 'はおいしい'),
            ],
            answer: 'りょうり'),
        PhraseAnswer(
            translation: NA.t('chuushajouhamuryoudesu'),
            phraseParts: [
              FuriText(text: '駐車場', furigana: 'ちゅうしゃじょう'),
              FuriText(text: 'は'),
              FuriText(text: '無', furigana: 'む', emphasize: true),
              FuriText(text: '料', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'むりょう'),
        PhraseAnswer(
            translation: NA.t('ryoukinhaikuradesuka'),
            phraseParts: [
              FuriText(text: '料', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'はいくらですか？'),
            ],
            answer: 'りょうきん'),
      ]),
  Kanji(
      translation: NA.t('方'),
      kanji: '方',
      onYomi: 'ホウ',
      kunYomi: 'かた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anokatahadonatadesuka'),
            phraseParts: [
              FuriText(text: 'あの'),
              FuriText(text: '方', furigana: '？', emphasize: true),
              FuriText(text: 'はどなたですか？'),
            ],
            answer: 'かた'),
        PhraseAnswer(
            translation: NA.t('konokanjinoyomikatahanandesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '漢字', furigana: 'かんじ'),
              FuriText(text: 'の'),
              FuriText(text: '読', furigana: 'よ', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '方', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'よみかた'),
        PhraseAnswer(
            translation: NA.t('ryouhoukudasai'),
            phraseParts: [
              FuriText(text: '両', furigana: 'りょう', emphasize: true),
              FuriText(text: '方', furigana: '？', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'りょうほう'),
      ]),
  Kanji(
      translation: NA.t('旅'),
      kanji: '旅',
      onYomi: 'リョ',
      kunYomi: 'たび',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kazokutoryokouniikitai'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'と'),
              FuriText(text: '旅', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'りょこう'),
        PhraseAnswer(
            translation: NA.t('hitoritabigasukidesu'),
            phraseParts: [
              FuriText(text: '一', furigana: 'ひと', emphasize: true),
              FuriText(text: '人', furigana: 'り', emphasize: true),
              FuriText(text: '旅', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'ひとりたび'),
        PhraseAnswer(
            translation: NA.t('ryokannitomaru'),
            phraseParts: [
              FuriText(text: '旅', furigana: '？', emphasize: true),
              FuriText(text: '館', furigana: 'かん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '泊', furigana: 'と'),
              FuriText(text: 'まる'),
            ],
            answer: 'りょかん'),
      ]),
  Kanji(
      translation: NA.t('族'),
      kanji: '族',
      onYomi: 'ゾク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shuumatsuhakazokutosugosu'),
            phraseParts: [
              FuriText(text: '週末', furigana: 'しゅうまつ'),
              FuriText(text: 'は'),
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: '族', furigana: '？', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '過', furigana: 'す'),
              FuriText(text: 'ごす'),
            ],
            answer: 'かぞく'),
        PhraseAnswer(
            translation: NA.t('suizokukanniikitai'),
            phraseParts: [
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '族', furigana: '？', emphasize: true),
              FuriText(text: '館', furigana: 'かん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'すいぞくかん'),
        PhraseAnswer(
            translation: NA.t('kireinaminzokuishoudesune'),
            phraseParts: [
              FuriText(text: 'きれいな'),
              FuriText(text: '民', furigana: 'みん', emphasize: true),
              FuriText(text: '族', furigana: '？', emphasize: true),
              FuriText(text: '衣装', furigana: 'いしょう'),
              FuriText(text: 'ですね'),
            ],
            answer: 'みんぞく'),
      ]),
  Kanji(
      translation: NA.t('早'),
      kanji: '早',
      onYomi: 'ソウ, サッ',
      kunYomi: 'はやい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahahayakuokiru'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '早', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '起', furigana: 'お'),
              FuriText(text: 'きる'),
            ],
            answer: 'はやく'),
        PhraseAnswer(
            translation: NA.t('souchounishuppatsusuru'),
            phraseParts: [
              FuriText(text: '早', furigana: '？', emphasize: true),
              FuriText(text: '朝', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '出発', furigana: 'しゅっぱつ'),
              FuriText(text: 'する'),
            ],
            answer: 'そうちょう'),
        PhraseAnswer(
            translation: NA.t('sassokuhajimemashou'),
            phraseParts: [
              FuriText(text: '早', furigana: '？', emphasize: true),
              FuriText(text: '速', furigana: 'そく', emphasize: true),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'めましょう'),
            ],
            answer: 'さっそく'),
      ]),
  Kanji(
      translation: NA.t('映'),
      kanji: '映',
      onYomi: 'エイ',
      kunYomi: 'うつる, はえる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kinoueigawomita'),
            phraseParts: [
              FuriText(text: '昨日', furigana: 'きのう'),
              FuriText(text: '映', furigana: '？', emphasize: true),
              FuriText(text: '画', furigana: 'が', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'えいが'),
        PhraseAnswer(
            translation: NA.t('yamagamizuuminiutsutteiru'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'が'),
              FuriText(text: '湖', furigana: 'みずうみ'),
              FuriText(text: 'に'),
              FuriText(text: '映', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'うつって'),
        PhraseAnswer(
            translation: NA.t('konoeizouhakireidesune'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '映', furigana: '？', emphasize: true),
              FuriText(text: '像', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'はきれいですね'),
            ],
            answer: 'えいぞう'),
      ]),
  Kanji(
      translation: NA.t('春'),
      kanji: '春',
      onYomi: 'シュン',
      kunYomi: 'はる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('harugakita'),
            phraseParts: [
              FuriText(text: '春', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'はる'),
        PhraseAnswer(
            translation: NA.t('haruyasumihaitsukaradesuka'),
            phraseParts: [
              FuriText(text: '春', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'やす', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'はいつからですか？'),
            ],
            answer: 'はるやすみ'),
        PhraseAnswer(
            translation: NA.t('shunbunnohihashukujitsudesu'),
            phraseParts: [
              FuriText(text: '春', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'は'),
              FuriText(text: '祝日', furigana: 'しゅくじつ'),
              FuriText(text: 'です'),
            ],
            answer: 'しゅんぶん'),
      ]),
  Kanji(
      translation: NA.t('昼'),
      kanji: '昼',
      onYomi: 'チュウ',
      kunYomi: 'ひる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hirugohanwotabemashitaka'),
            phraseParts: [
              FuriText(text: '昼', furigana: '？', emphasize: true),
              FuriText(text: 'ご', emphasize: true),
              FuriText(text: '飯', furigana: 'はん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べましたか？'),
            ],
            answer: 'ひるごはん'),
        PhraseAnswer(
            translation: NA.t('hiruyasumihaichijikandesu'),
            phraseParts: [
              FuriText(text: '昼', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'やす', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '一時間', furigana: 'いちじかん'),
              FuriText(text: 'です'),
            ],
            answer: 'ひるやすみ'),
        PhraseAnswer(
            translation: NA.t('chuushokuhaobentoudesu'),
            phraseParts: [
              FuriText(text: '昼', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '弁当', furigana: 'べんとう'),
              FuriText(text: 'です'),
            ],
            answer: 'ちゅうしょく'),
      ]),
  Kanji(
      translation: NA.t('有'),
      kanji: '有',
      onYomi: 'ユウ, ウ',
      kunYomi: 'ある',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('karehayuumeinakashudesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '有', furigana: '？', emphasize: true),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '歌手', furigana: 'かしゅ'),
              FuriText(text: 'です'),
            ],
            answer: 'ゆうめい'),
        PhraseAnswer(
            translation: NA.t('konosaabisuhayuuryoudesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'サービス', furigana: 'service'),
              FuriText(text: 'は'),
              FuriText(text: '有', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ゆうりょう'),
        PhraseAnswer(
            translation: NA.t('ashitahayuukyuuwotorimasu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '有', furigana: '？', emphasize: true),
              FuriText(text: '給', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'ります'),
            ],
            answer: 'ゆうきゅう'),
      ]),
  Kanji(
      translation: NA.t('服'),
      kanji: '服',
      onYomi: 'フク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiifukuwokau'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '服', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ふく'),
        PhraseAnswer(
            translation: NA.t('gakkounoseifukuwokiru'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '制', furigana: 'せい', emphasize: true),
              FuriText(text: '服', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'せいふく'),
        PhraseAnswer(
            translation: NA.t('wafukugayokuniaimasune'),
            phraseParts: [
              FuriText(text: '和', furigana: 'わ', emphasize: true),
              FuriText(text: '服', furigana: '？', emphasize: true),
              FuriText(text: 'がよく'),
              FuriText(text: '似合', furigana: 'にあ'),
              FuriText(text: 'いますね'),
            ],
            answer: 'わふく'),
      ]),
  Kanji(
      translation: NA.t('業'),
      kanji: '業',
      onYomi: 'ギョウ, ゴウ',
      kunYomi: 'わざ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jugyouhakujikaradesu'),
            phraseParts: [
              FuriText(text: '授', furigana: 'じゅ', emphasize: true),
              FuriText(text: '業', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '九時', furigana: 'くじ'),
              FuriText(text: 'からです'),
            ],
            answer: 'じゅぎょう'),
        PhraseAnswer(
            translation: NA.t('kyoumozangyoudesu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'も'),
              FuriText(text: '残', furigana: 'ざん', emphasize: true),
              FuriText(text: '業', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ざんぎょう'),
        PhraseAnswer(
            translation: NA.t('sorehajigoujitokudayo'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '業', furigana: '？', emphasize: true),
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '得', furigana: 'とく', emphasize: true),
              FuriText(text: 'だよ'),
            ],
            answer: 'じごうじとく'),
      ]),
  Kanji(
      translation: NA.t('歌'),
      kanji: '歌',
      onYomi: 'カ',
      kunYomi: 'うた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('utagajouzudesune'),
            phraseParts: [
              FuriText(text: '歌', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上手', furigana: 'じょうず'),
              FuriText(text: 'ですね'),
            ],
            answer: 'うた'),
        PhraseAnswer(
            translation: NA.t('isshoniutaimashou'),
            phraseParts: [
              FuriText(text: '一緒', furigana: 'いっしょ'),
              FuriText(text: 'に'),
              FuriText(text: '歌', furigana: '？', emphasize: true),
              FuriText(text: 'いましょう', emphasize: true),
            ],
            answer: 'うたいましょう'),
        PhraseAnswer(
            translation: NA.t('sukinakashuhadaredesuka'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '歌', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'しゅ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'かしゅ'),
      ]),
  Kanji(
      translation: NA.t('止'),
      kanji: '止',
      onYomi: 'シ',
      kunYomi: 'と(まる), と(める), や(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('amegayanda'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'やんだ'),
        PhraseAnswer(
            translation: NA.t('kokonikurumawotomenaidekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '止', furigana: '？', emphasize: true),
              FuriText(text: 'めないで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'とめないで'),
        PhraseAnswer(
            translation: NA.t('shiaihachuushininatta'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'は'),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '止', furigana: '？', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'ちゅうし'),
      ]),
  Kanji(
      translation: NA.t('正'),
      kanji: '正',
      onYomi: 'セイ, ショウ',
      kunYomi: 'ただしい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tadashiikotaewoerandekudasai'),
            phraseParts: [
              FuriText(text: '正', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えを'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'んでください'),
            ],
            answer: 'ただしい'),
        PhraseAnswer(
            translation: NA.t('oshougatsuhananiwoshimasuka'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '正', furigana: '？', emphasize: true),
              FuriText(text: '月', furigana: 'がつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なに'),
              FuriText(text: 'をしますか？'),
            ],
            answer: 'しょうがつ'),
        PhraseAnswer(
            translation: NA.t('sonokotaehaseikaidesu'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えは'),
              FuriText(text: '正', furigana: '？', emphasize: true),
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せいかい'),
      ]),
  Kanji(
      translation: NA.t('歩'),
      kanji: '歩',
      onYomi: 'ホ, ブ',
      kunYomi: 'あるく',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekimadearuku'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'まで'),
              FuriText(text: '歩', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'あるく'),
        PhraseAnswer(
            translation: NA.t('kouenwosanposuru'),
            phraseParts: [
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'を'),
              FuriText(text: '散', furigana: 'さん', emphasize: true),
              FuriText(text: '歩', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さんぽ'),
        PhraseAnswer(
            translation: NA.t('konohodouhasemai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '歩', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '狭', furigana: 'せま'),
              FuriText(text: 'い'),
            ],
            answer: 'ほどう'),
      ]),
  Kanji(
      translation: NA.t('死'),
      kanji: '死',
      onYomi: 'シ',
      kunYomi: 'しぬ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kingyogashindeshimatta'),
            phraseParts: [
              FuriText(text: '金魚', furigana: 'きんぎょ'),
              FuriText(text: 'が'),
              FuriText(text: '死', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'しまった'),
            ],
            answer: 'しんで'),
        PhraseAnswer(
            translation: NA.t('hisshinibenkyoushita'),
            phraseParts: [
              FuriText(text: '必', furigana: 'ひっ', emphasize: true),
              FuriText(text: '死', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'した'),
            ],
            answer: 'ひっし'),
        PhraseAnswer(
            translation: NA.t('jikonoshishagahetta'),
            phraseParts: [
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'の'),
              FuriText(text: '死', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '減', furigana: 'へ'),
              FuriText(text: 'った'),
            ],
            answer: 'ししゃ'),
      ]),
  Kanji(
      translation: NA.t('注'),
      kanji: '注',
      onYomi: 'チュウ',
      kunYomi: 'つぐ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashimotonigochuuikudasai'),
            phraseParts: [
              FuriText(text: '足元', furigana: 'あしもと'),
              FuriText(text: 'にご'),
              FuriText(text: '注', furigana: '？', emphasize: true),
              FuriText(text: '意', furigana: 'い', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'ちゅうい'),
        PhraseAnswer(
            translation: NA.t('pizawochuumonsuru'),
            phraseParts: [
              FuriText(text: 'ピザ', furigana: 'pizza'),
              FuriText(text: 'を'),
              FuriText(text: '注', furigana: '？', emphasize: true),
              FuriText(text: '文', furigana: 'もん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ちゅうもん'),
        PhraseAnswer(
            translation: NA.t('chuushagakiraidesu'),
            phraseParts: [
              FuriText(text: '注', furigana: '？', emphasize: true),
              FuriText(text: '射', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '嫌', furigana: 'きら'),
              FuriText(text: 'いです'),
            ],
            answer: 'ちゅうしゃ'),
      ]),
  Kanji(
      translation: NA.t('洋'),
      kanji: '洋',
      onYomi: 'ヨウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('youfukuwokainiiku'),
            phraseParts: [
              FuriText(text: '洋', furigana: '？', emphasize: true),
              FuriText(text: '服', furigana: 'ふく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'いに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ようふく'),
        PhraseAnswer(
            translation: NA.t('taiheiyouhahiroi'),
            phraseParts: [
              FuriText(text: '太', furigana: 'たい', emphasize: true),
              FuriText(text: '平', furigana: 'へい', emphasize: true),
              FuriText(text: '洋', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '広', furigana: 'ひろ'),
              FuriText(text: 'い'),
            ],
            answer: 'たいへいよう'),
        PhraseAnswer(
            translation: NA.t('youshokutowashokudotchigaii'),
            phraseParts: [
              FuriText(text: '洋', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '和食', furigana: 'わしょく'),
              FuriText(text: '、どっちがいい？'),
            ],
            answer: 'ようしょく'),
      ]),
  Kanji(
      translation: NA.t('海'),
      kanji: '海',
      onYomi: 'カイ',
      kunYomi: 'うみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('umideoyogu'),
            phraseParts: [
              FuriText(text: '海', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '泳', furigana: 'およ'),
              FuriText(text: 'ぐ'),
            ],
            answer: 'うみ'),
        PhraseAnswer(
            translation: NA.t('kaigairyokouniikitai'),
            phraseParts: [
              FuriText(text: '海', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'かいがい'),
        PhraseAnswer(
            translation: NA.t('hokkaidounonatsuhasuzushii'),
            phraseParts: [
              FuriText(text: '北', furigana: 'ほっ', emphasize: true),
              FuriText(text: '海', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'は'),
              FuriText(text: '涼', furigana: 'すず'),
              FuriText(text: 'しい'),
            ],
            answer: 'ほっかいどう'),
      ]),
  Kanji(
      translation: NA.t('漢'),
      kanji: '漢',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanjihamuzukashii'),
            phraseParts: [
              FuriText(text: '漢', furigana: '？', emphasize: true),
              FuriText(text: '字', furigana: 'じ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しい'),
            ],
            answer: 'かんじ'),
        PhraseAnswer(
            translation: NA.t('konokanjigayomemasuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '漢', furigana: '？', emphasize: true),
              FuriText(text: '字', furigana: 'じ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'めますか？'),
            ],
            answer: 'かんじ'),
        PhraseAnswer(
            translation: NA.t('kanpouyakuwonondeiru'),
            phraseParts: [
              FuriText(text: '漢', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'ぽう', emphasize: true),
              FuriText(text: '薬', furigana: 'やく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'かんぽうやく'),
      ]),
  Kanji(
      translation: NA.t('牛'),
      kanji: '牛',
      onYomi: 'ギュウ',
      kunYomi: 'うし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ushigakusawotabeteiru'),
            phraseParts: [
              FuriText(text: '牛', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '草', furigana: 'くさ'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べている'),
            ],
            answer: 'うし'),
        PhraseAnswer(
            translation: NA.t('gyuunikuhatakai'),
            phraseParts: [
              FuriText(text: '牛', furigana: '？', emphasize: true),
              FuriText(text: '肉', furigana: 'にく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'ぎゅうにく'),
        PhraseAnswer(
            translation: NA.t('maiasagyuunyuuwonomu'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: '牛', furigana: '？', emphasize: true),
              FuriText(text: '乳', furigana: 'にゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'ぎゅうにゅう'),
      ]),
  Kanji(
      translation: NA.t('物'),
      kanji: '物',
      onYomi: 'ブツ, モツ',
      kunYomi: 'もの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('amaimonogasukidesu'),
            phraseParts: [
              FuriText(text: '甘', furigana: 'あま'),
              FuriText(text: 'い'),
              FuriText(text: '物', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'もの'),
        PhraseAnswer(
            translation: NA.t('nimotsugaomoi'),
            phraseParts: [
              FuriText(text: '荷', furigana: 'に', emphasize: true),
              FuriText(text: '物', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '重', furigana: 'おも'),
              FuriText(text: 'い'),
            ],
            answer: 'にもつ'),
        PhraseAnswer(
            translation: NA.t('doubutsuenniiku'),
            phraseParts: [
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '物', furigana: '？', emphasize: true),
              FuriText(text: '園', furigana: 'えん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'どうぶつえん'),
      ]),
  Kanji(
      translation: NA.t('特'),
      kanji: '特',
      onYomi: 'トク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tokuniyoteihaarimasen'),
            phraseParts: [
              FuriText(text: '特', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '予定', furigana: 'よてい'),
              FuriText(text: 'はありません'),
            ],
            answer: 'とくに'),
        PhraseAnswer(
            translation: NA.t('tokkyuuninoru'),
            phraseParts: [
              FuriText(text: '特', furigana: '？', emphasize: true),
              FuriText(text: '急', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'る'),
            ],
            answer: 'とっきゅう'),
        PhraseAnswer(
            translation: NA.t('tokugihanandesuka'),
            phraseParts: [
              FuriText(text: '特', furigana: '？', emphasize: true),
              FuriText(text: '技', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'とくぎ'),
      ]),
  Kanji(
      translation: NA.t('理'),
      kanji: '理',
      onYomi: 'リ',
      kunYomi: 'ことわり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('riyuuwooshietekudasai'),
            phraseParts: [
              FuriText(text: '理', furigana: '？', emphasize: true),
              FuriText(text: '由', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'りゆう'),
        PhraseAnswer(
            translation: NA.t('sorehamuridesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '無', furigana: 'む', emphasize: true),
              FuriText(text: '理', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'むり'),
        PhraseAnswer(
            translation: NA.t('aneharyourigatokuidesu'),
            phraseParts: [
              FuriText(text: '姉', furigana: 'あね'),
              FuriText(text: 'は'),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: '理', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '得意', furigana: 'とくい'),
              FuriText(text: 'です'),
            ],
            answer: 'りょうり'),
      ]),
  Kanji(
      translation: NA.t('用'),
      kanji: '用',
      onYomi: 'ヨウ',
      kunYomi: 'もちい(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahayoujigaarimasu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '用', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: 'があります'),
            ],
            answer: 'ようじ'),
        PhraseAnswer(
            translation: NA.t('kaidanwogoriyoukudasai'),
            phraseParts: [
              FuriText(text: '階段', furigana: 'かいだん'),
              FuriText(text: 'をご'),
              FuriText(text: '利', furigana: 'り', emphasize: true),
              FuriText(text: '用', furigana: '？', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'りよう'),
        PhraseAnswer(
            translation: NA.t('youihaiidesuka'),
            phraseParts: [
              FuriText(text: '用', furigana: '？', emphasize: true),
              FuriText(text: '意', furigana: 'い', emphasize: true),
              FuriText(text: 'はいいですか？'),
            ],
            answer: 'ようい'),
      ]),
  Kanji(
      translation: NA.t('町'),
      kanji: '町',
      onYomi: 'チョウ',
      kunYomi: 'まち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konomachigasukidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '町', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'まち'),
        PhraseAnswer(
            translation: NA.t('shitamachiwosanposuru'),
            phraseParts: [
              FuriText(text: '下', furigana: 'した', emphasize: true),
              FuriText(text: '町', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '散歩', furigana: 'さんぽ'),
              FuriText(text: 'する'),
            ],
            answer: 'したまち'),
        PhraseAnswer(
            translation: NA.t('chounaikainoomatsuriniiku'),
            phraseParts: [
              FuriText(text: '町', furigana: '？', emphasize: true),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'のお'),
              FuriText(text: '祭', furigana: 'まつ'),
              FuriText(text: 'りに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ちょうないかい'),
      ]),
  Kanji(
      translation: NA.t('画'),
      kanji: '画',
      onYomi: 'ガ, カク',
      kunYomi: 'えが(く), かく(する), かぎ(る), はかりごと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachitoeigakanniiku'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'と'),
              FuriText(text: '映', furigana: 'えい', emphasize: true),
              FuriText(text: '画', furigana: '？', emphasize: true),
              FuriText(text: '館', furigana: 'かん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'えいがかん'),
        PhraseAnswer(
            translation: NA.t('ryokouwokeikakusuru'),
            phraseParts: [
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'を'),
              FuriText(text: '計', furigana: 'けい', emphasize: true),
              FuriText(text: '画', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'けいかく'),
        PhraseAnswer(
            translation: NA.t('sumahonogamengawareta'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'の'),
              FuriText(text: '画', furigana: '？', emphasize: true),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '割', furigana: 'わ'),
              FuriText(text: 'れた'),
            ],
            answer: 'がめん'),
      ]),
  Kanji(
      translation: NA.t('界'),
      kanji: '界',
      onYomi: 'カイ',
      kunYomi: 'さかい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sekaijuuworyokoushitai'),
            phraseParts: [
              FuriText(text: '世', furigana: 'せ', emphasize: true),
              FuriText(text: '界', furigana: '？', emphasize: true),
              FuriText(text: '中', furigana: 'じゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'したい'),
            ],
            answer: 'せかいじゅう'),
        PhraseAnswer(
            translation: NA.t('mougenkaidesu'),
            phraseParts: [
              FuriText(text: 'もう'),
              FuriText(text: '限', furigana: 'げん', emphasize: true),
              FuriText(text: '界', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'げんかい'),
        PhraseAnswer(
            translation: NA.t('konogyoukaihakibishii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '界', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '厳', furigana: 'きび'),
              FuriText(text: 'しい'),
            ],
            answer: 'ぎょうかい'),
      ]),
  Kanji(
      translation: NA.t('病'),
      kanji: '病',
      onYomi: 'ビョウ',
      kunYomi: 'や(む), -や(み), やまい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('byouinhadokodesuka'),
            phraseParts: [
              FuriText(text: '病', furigana: '？', emphasize: true),
              FuriText(text: '院', furigana: 'いん', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'びょういん'),
        PhraseAnswer(
            translation: NA.t('byoukiganaotta'),
            phraseParts: [
              FuriText(text: '病', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '治', furigana: 'なお'),
              FuriText(text: 'った'),
            ],
            answer: 'びょうき'),
        PhraseAnswer(
            translation: NA.t('sofunobyoushitsuhanikaidesu'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'の'),
              FuriText(text: '病', furigana: '？', emphasize: true),
              FuriText(text: '室', furigana: 'しつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '二階', furigana: 'にかい'),
              FuriText(text: 'です'),
            ],
            answer: 'びょうしつ'),
      ]),
  Kanji(
      translation: NA.t('発'),
      kanji: '発',
      onYomi: 'ハツ, ホツ',
      kunYomi: 'た(つ), あば(く), おこ(る), はな(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shuppatsuhananjidesuka'),
            phraseParts: [
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '発', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'しゅっぱつ'),
        PhraseAnswer(
            translation: NA.t('konokotobahahatsuongamuzukashii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '言葉', furigana: 'ことば'),
              FuriText(text: 'は'),
              FuriText(text: '発', furigana: '？', emphasize: true),
              FuriText(text: '音', furigana: 'おん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しい'),
            ],
            answer: 'はつおん'),
        PhraseAnswer(
            translation: NA.t('atarashiihoshigahakkensareta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '星', furigana: 'ほし'),
              FuriText(text: 'が'),
              FuriText(text: '発', furigana: '？', emphasize: true),
              FuriText(text: '見', furigana: 'けん', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'はっけん'),
      ]),
  Kanji(
      translation: NA.t('真'),
      kanji: '真',
      onYomi: 'シン',
      kunYomi: 'ま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryokounoshashinwomisete'),
            phraseParts: [
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'の'),
              FuriText(text: '写', furigana: 'しゃ', emphasize: true),
              FuriText(text: '真', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'せて'),
            ],
            answer: 'しゃしん'),
        PhraseAnswer(
            translation: NA.t('mannakanisuwaru'),
            phraseParts: [
              FuriText(text: '真', furigana: '？', emphasize: true),
              FuriText(text: 'ん', emphasize: true),
              FuriText(text: '中', furigana: 'なか', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'る'),
            ],
            answer: 'まんなか'),
        PhraseAnswer(
            translation: NA.t('masshironayukidesune'),
            phraseParts: [
              FuriText(text: '真', furigana: '？', emphasize: true),
              FuriText(text: 'っ', emphasize: true),
              FuriText(text: '白', furigana: 'しろ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'ですね'),
            ],
            answer: 'まっしろ'),
      ]),
  Kanji(
      translation: NA.t('着'),
      kanji: '着',
      onYomi: 'チャク, ジャク',
      kunYomi: 'き(る), き(せる), つ(く), -ぎ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kootowokiru'),
            phraseParts: [
              FuriText(text: 'コート', furigana: 'coat'),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'きる'),
        PhraseAnswer(
            translation: NA.t('ekinitsuita'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'に'),
              FuriText(text: '着', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'ついた'),
        PhraseAnswer(
            translation: NA.t('hikoukigatouchakushimashita'),
            phraseParts: [
              FuriText(text: '飛行機', furigana: 'ひこうき'),
              FuriText(text: 'が'),
              FuriText(text: '到', furigana: 'とう', emphasize: true),
              FuriText(text: '着', furigana: '？', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'とうちゃく'),
      ]),
  Kanji(
      translation: NA.t('知'),
      kanji: '知',
      onYomi: 'チ',
      kunYomi: 'し(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sonohitowoshitteimasuka'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'を'),
              FuriText(text: '知', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いますか？'),
            ],
            answer: 'しって'),
        PhraseAnswer(
            translation: NA.t('shiranaihitonimichiwokikareta'),
            phraseParts: [
              FuriText(text: '知', furigana: '？', emphasize: true),
              FuriText(text: 'らない', emphasize: true),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'かれた'),
            ],
            answer: 'しらない'),
        PhraseAnswer(
            translation: NA.t('senmonchishikigahitsuyoudesu'),
            phraseParts: [
              FuriText(text: '専門', furigana: 'せんもん'),
              FuriText(text: '知', furigana: '？', emphasize: true),
              FuriText(text: '識', furigana: 'しき', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'です'),
            ],
            answer: 'ちしき'),
      ]),
  Kanji(
      translation: NA.t('研'),
      kanji: '研',
      onYomi: 'ケン',
      kunYomi: 'と(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daigakuderekishiwokenkyuushiteiru'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'で'),
              FuriText(text: '歴史', furigana: 'れきし'),
              FuriText(text: 'を'),
              FuriText(text: '研', furigana: '？', emphasize: true),
              FuriText(text: '究', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'けんきゅう'),
        PhraseAnswer(
            translation: NA.t('raishuukenshuugaarimasu'),
            phraseParts: [
              FuriText(text: '来週', furigana: 'らいしゅう'),
              FuriText(text: '研', furigana: '？', emphasize: true),
              FuriText(text: '修', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'があります'),
            ],
            answer: 'けんしゅう'),
        PhraseAnswer(
            translation: NA.t('houchouwotogu'),
            phraseParts: [
              FuriText(text: '包丁', furigana: 'ほうちょう'),
              FuriText(text: 'を'),
              FuriText(text: '研', furigana: '？', emphasize: true),
              FuriText(text: 'ぐ', emphasize: true),
            ],
            answer: 'とぐ'),
      ]),
  Kanji(
      translation: NA.t('社'),
      kanji: '社',
      onYomi: 'シャ',
      kunYomi: 'やしろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhakaishawoyasumu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: '社', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '休', furigana: 'やす'),
              FuriText(text: 'む'),
            ],
            answer: 'かいしゃ'),
        PhraseAnswer(
            translation: NA.t('shachouhaimaimasen'),
            phraseParts: [
              FuriText(text: '社', furigana: '？', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: 'いません'),
            ],
            answer: 'しゃちょう'),
        PhraseAnswer(
            translation: NA.t('jinjaniomairisuru'),
            phraseParts: [
              FuriText(text: '神', furigana: 'じん', emphasize: true),
              FuriText(text: '社', furigana: '？', emphasize: true),
              FuriText(text: 'にお'),
              FuriText(text: '参', furigana: 'まい'),
              FuriText(text: 'りする'),
            ],
            answer: 'じんじゃ'),
      ]),
  Kanji(
      translation: NA.t('私'),
      kanji: '私',
      onYomi: 'シ',
      kunYomi: 'わたし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihagakuseidesu'),
            phraseParts: [
              FuriText(text: '私', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '学生', furigana: 'がくせい'),
              FuriText(text: 'です'),
            ],
            answer: 'わたし'),
        PhraseAnswer(
            translation: NA.t('korehawatashinokasadesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '私', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '傘', furigana: 'かさ'),
              FuriText(text: 'です'),
            ],
            answer: 'わたし'),
        PhraseAnswer(
            translation: NA.t('shiritsudaigakunikayotteiru'),
            phraseParts: [
              FuriText(text: '私', furigana: '？', emphasize: true),
              FuriText(text: '立', furigana: 'りつ', emphasize: true),
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '通', furigana: 'かよ'),
              FuriText(text: 'っている'),
            ],
            answer: 'しりつ'),
      ]),
  Kanji(
      translation: NA.t('秋'),
      kanji: '秋',
      onYomi: 'シュウ',
      kunYomi: 'あき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('akihasuzushii'),
            phraseParts: [
              FuriText(text: '秋', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '涼', furigana: 'すず'),
              FuriText(text: 'しい'),
            ],
            answer: 'あき'),
        PhraseAnswer(
            translation: NA.t('akimatsurigatanoshimida'),
            phraseParts: [
              FuriText(text: '秋', furigana: '？', emphasize: true),
              FuriText(text: '祭', furigana: 'まつ', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しみだ'),
            ],
            answer: 'あきまつり'),
        PhraseAnswer(
            translation: NA.t('shuubunnohihakugatsudesu'),
            phraseParts: [
              FuriText(text: '秋', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'は'),
              FuriText(text: '九月', furigana: 'くがつ'),
              FuriText(text: 'です'),
            ],
            answer: 'しゅうぶん'),
      ]),
  Kanji(
      translation: NA.t('究'),
      kanji: '究',
      onYomi: 'キュウ',
      kunYomi: 'きわ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kenkyuuwotsuzukeru'),
            phraseParts: [
              FuriText(text: '研', furigana: 'けん', emphasize: true),
              FuriText(text: '究', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'ける'),
            ],
            answer: 'けんきゅう'),
        PhraseAnswer(
            translation: NA.t('karehayuumeinakenkyuushadesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '有名', furigana: 'ゆうめい'),
              FuriText(text: 'な'),
              FuriText(text: '研', furigana: 'けん', emphasize: true),
              FuriText(text: '究', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'けんきゅうしゃ'),
        PhraseAnswer(
            translation: NA.t('korehakyuukyokunoraamenda'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '究', furigana: '？', emphasize: true),
              FuriText(text: '極', furigana: 'きょく', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ラーメン', furigana: 'ramen'),
              FuriText(text: 'だ'),
            ],
            answer: 'きゅうきょく'),
      ]),
  Kanji(
      translation: NA.t('空'),
      kanji: '空',
      onYomi: 'クウ',
      kunYomi: 'そら, あ(く), あ(き), から',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('soragaaoi'),
            phraseParts: [
              FuriText(text: '空', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '青', furigana: 'あお'),
              FuriText(text: 'い'),
            ],
            answer: 'そら'),
        PhraseAnswer(
            translation: NA.t('konosekihaaiteimasuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'は'),
              FuriText(text: '空', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'いますか？'),
            ],
            answer: 'あいて'),
        PhraseAnswer(
            translation: NA.t('kuukoumademukaeniiku'),
            phraseParts: [
              FuriText(text: '空', furigana: '？', emphasize: true),
              FuriText(text: '港', furigana: 'こう', emphasize: true),
              FuriText(text: 'まで'),
              FuriText(text: '迎', furigana: 'むか'),
              FuriText(text: 'えに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'くうこう'),
        PhraseAnswer(
            translation: NA.t('hakononakahakaradatta'),
            phraseParts: [
              FuriText(text: '箱', furigana: 'はこ'),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
              FuriText(text: 'は'),
              FuriText(text: '空', furigana: '？', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'から'),
      ]),
  Kanji(
      translation: NA.t('答'),
      kanji: '答',
      onYomi: 'トウ',
      kunYomi: 'こた(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shitsumonnikotaeru'),
            phraseParts: [
              FuriText(text: '質問', furigana: 'しつもん'),
              FuriText(text: 'に'),
              FuriText(text: '答', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'こたえる'),
        PhraseAnswer(
            translation: NA.t('kotaegawakaranai'),
            phraseParts: [
              FuriText(text: '答', furigana: '？', emphasize: true),
              FuriText(text: 'え', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '分', furigana: 'わ'),
              FuriText(text: 'からない'),
            ],
            answer: 'こたえ'),
        PhraseAnswer(
            translation: NA.t('ankeetonikaitousuru'),
            phraseParts: [
              FuriText(text: 'アンケート', furigana: 'survey'),
              FuriText(text: 'に'),
              FuriText(text: '回', furigana: 'かい', emphasize: true),
              FuriText(text: '答', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かいとう'),
      ]),
  Kanji(
      translation: NA.t('紙'),
      kanji: '紙',
      onYomi: 'シ',
      kunYomi: 'かみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamiwoichimaikudasai'),
            phraseParts: [
              FuriText(text: '紙', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '一枚', furigana: 'いちまい'),
              FuriText(text: 'ください'),
            ],
            answer: 'かみ'),
        PhraseAnswer(
            translation: NA.t('sobokarategamigakita'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'から'),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: '紙', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'てがみ'),
        PhraseAnswer(
            translation: NA.t('konohonnohyoushihakawaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'の'),
              FuriText(text: '表', furigana: 'ひょう', emphasize: true),
              FuriText(text: '紙', furigana: '？', emphasize: true),
              FuriText(text: 'はかわいい'),
            ],
            answer: 'ひょうし'),
      ]),
  Kanji(
      translation: NA.t('終'),
      kanji: '終',
      onYomi: 'シュウ',
      kunYomi: 'お(わる), -お(わる), おわ(る), つい, -つい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shigotogaowatta'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'が'),
              FuriText(text: '終', furigana: '？', emphasize: true),
              FuriText(text: 'わった', emphasize: true),
            ],
            answer: 'おわった'),
        PhraseAnswer(
            translation: NA.t('kyouhakoredeowaridesu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'はこれで'),
              FuriText(text: '終', furigana: '？', emphasize: true),
              FuriText(text: 'わり', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'おわり'),
        PhraseAnswer(
            translation: NA.t('shuudennimaniatta'),
            phraseParts: [
              FuriText(text: '終', furigana: '？', emphasize: true),
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '間', furigana: 'ま'),
              FuriText(text: 'に'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'った'),
            ],
            answer: 'しゅうでん'),
      ]),
  Kanji(
      translation: NA.t('習'),
      kanji: '習',
      onYomi: 'シュウ',
      kunYomi: 'なら(う), なら(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('pianowonaratteimasu'),
            phraseParts: [
              FuriText(text: 'ピアノ', furigana: 'piano'),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'ならって'),
        PhraseAnswer(
            translation: NA.t('mainichirenshuusuru'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: '練', furigana: 'れん', emphasize: true),
              FuriText(text: '習', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'れんしゅう'),
        PhraseAnswer(
            translation: NA.t('nihonnoshuukanwomanabu'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '習', furigana: '？', emphasize: true),
              FuriText(text: '慣', furigana: 'かん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'しゅうかん'),
      ]),
  Kanji(
      translation: NA.t('考'),
      kanji: '考',
      onYomi: 'コウ',
      kunYomi: 'かんが(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yokukangaetekudasai'),
            phraseParts: [
              FuriText(text: 'よく'),
              FuriText(text: '考', furigana: '？', emphasize: true),
              FuriText(text: 'えて', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'かんがえて'),
        PhraseAnswer(
            translation: NA.t('sorehaiikangaedesune'),
            phraseParts: [
              FuriText(text: 'それはいい'),
              FuriText(text: '考', furigana: '？', emphasize: true),
              FuriText(text: 'え', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'かんがえ'),
        PhraseAnswer(
            translation: NA.t('totemosankouninarimashita'),
            phraseParts: [
              FuriText(text: 'とても'),
              FuriText(text: '参', furigana: 'さん', emphasize: true),
              FuriText(text: '考', furigana: '？', emphasize: true),
              FuriText(text: 'になりました'),
            ],
            answer: 'さんこう'),
      ]),
  Kanji(
      translation: NA.t('者'),
      kanji: '者',
      onYomi: 'シャ',
      kunYomi: 'もの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('wakamononininkinomise'),
            phraseParts: [
              FuriText(text: '若', furigana: 'わか', emphasize: true),
              FuriText(text: '者', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '人気', furigana: 'にんき'),
              FuriText(text: 'の'),
              FuriText(text: '店', furigana: 'みせ'),
            ],
            answer: 'わかもの'),
        PhraseAnswer(
            translation: NA.t('konohonnosakushahadaredesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'の'),
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: '者', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'さくしゃ'),
        PhraseAnswer(
            translation: NA.t('ninjaninaritai'),
            phraseParts: [
              FuriText(text: '忍', furigana: 'にん', emphasize: true),
              FuriText(text: '者', furigana: '？', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'にんじゃ'),
      ]),
  Kanji(
      translation: NA.t('肉'),
      kanji: '肉',
      onYomi: 'ニク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nikuwoyaku'),
            phraseParts: [
              FuriText(text: '肉', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '焼', furigana: 'や'),
              FuriText(text: 'く'),
            ],
            answer: 'にく'),
        PhraseAnswer(
            translation: NA.t('yakinikuwotabeniikou'),
            phraseParts: [
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '肉', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'やきにく'),
        PhraseAnswer(
            translation: NA.t('ashigakinnikutsuudesu'),
            phraseParts: [
              FuriText(text: '足', furigana: 'あし'),
              FuriText(text: 'が'),
              FuriText(text: '筋', furigana: 'きん', emphasize: true),
              FuriText(text: '肉', furigana: '？', emphasize: true),
              FuriText(text: '痛', furigana: 'つう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きんにくつう'),
      ]),
  Kanji(
      translation: NA.t('自'),
      kanji: '自',
      onYomi: 'ジ, シ',
      kunYomi: 'みずか(ら)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jibundeyarimasu'),
            phraseParts: [
              FuriText(text: '自', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'でやります'),
            ],
            answer: 'じぶん'),
        PhraseAnswer(
            translation: NA.t('jitenshadegakkouniiku'),
            phraseParts: [
              FuriText(text: '自', furigana: '？', emphasize: true),
              FuriText(text: '転', furigana: 'てん', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'じてんしゃ'),
        PhraseAnswer(
            translation: NA.t('konomachihashizengaooi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'は'),
              FuriText(text: '自', furigana: '？', emphasize: true),
              FuriText(text: '然', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'しぜん'),
      ]),
  Kanji(
      translation: NA.t('花'),
      kanji: '花',
      onYomi: 'カ',
      kunYomi: 'はな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanohanagasaita'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'の'),
              FuriText(text: '花', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: 'さ'),
              FuriText(text: 'いた'),
            ],
            answer: 'はな'),
        PhraseAnswer(
            translation: NA.t('hanabiwominiikou'),
            phraseParts: [
              FuriText(text: '花', furigana: '？', emphasize: true),
              FuriText(text: '火', furigana: 'び', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'はなび'),
        PhraseAnswer(
            translation: NA.t('kabinnimizuwoireru'),
            phraseParts: [
              FuriText(text: '花', furigana: '？', emphasize: true),
              FuriText(text: '瓶', furigana: 'びん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'かびん'),
      ]),
  Kanji(
      translation: NA.t('英'),
      kanji: '英',
      onYomi: 'エイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('eigowohanasemasuka'),
            phraseParts: [
              FuriText(text: '英', furigana: '？', emphasize: true),
              FuriText(text: '語', furigana: 'ご', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'せますか？'),
            ],
            answer: 'えいご'),
        PhraseAnswer(
            translation: NA.t('eikaiwawonaratteiru'),
            phraseParts: [
              FuriText(text: '英', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: '話', furigana: 'わ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'っている'),
            ],
            answer: 'えいかいわ'),
        PhraseAnswer(
            translation: NA.t('karehakuninoeiyuuda'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '国', furigana: 'くに'),
              FuriText(text: 'の'),
              FuriText(text: '英', furigana: '？', emphasize: true),
              FuriText(text: '雄', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'えいゆう'),
      ]),
  Kanji(
      translation: NA.t('親'),
      kanji: '親',
      onYomi: 'シン',
      kunYomi: 'おや, した(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oyanidenwasuru'),
            phraseParts: [
              FuriText(text: '親', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'する'),
            ],
            answer: 'おや'),
        PhraseAnswer(
            translation: NA.t('ryoushinhagenkidesu'),
            phraseParts: [
              FuriText(text: '両', furigana: 'りょう', emphasize: true),
              FuriText(text: '親', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '元気', furigana: 'げんき'),
              FuriText(text: 'です'),
            ],
            answer: 'りょうしん'),
        PhraseAnswer(
            translation: NA.t('shitashiiyuujintoshokujiwosuru'),
            phraseParts: [
              FuriText(text: '親', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '友人', furigana: 'ゆうじん'),
              FuriText(text: 'と'),
              FuriText(text: '食事', furigana: 'しょくじ'),
              FuriText(text: 'をする'),
            ],
            answer: 'したしい'),
      ]),
  Kanji(
      translation: NA.t('計'),
      kanji: '計',
      onYomi: 'ケイ',
      kunYomi: 'はか(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tokeiwomiru'),
            phraseParts: [
              FuriText(text: '時', furigana: 'と', emphasize: true),
              FuriText(text: '計', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'とけい'),
        PhraseAnswer(
            translation: NA.t('natsuyasuminokeikakuwotateru'),
            phraseParts: [
              FuriText(text: '夏休', furigana: 'なつやす'),
              FuriText(text: 'みの'),
              FuriText(text: '計', furigana: '？', emphasize: true),
              FuriText(text: '画', furigana: 'かく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '立', furigana: 'た'),
              FuriText(text: 'てる'),
            ],
            answer: 'けいかく'),
        PhraseAnswer(
            translation: NA.t('jikanwohakaru'),
            phraseParts: [
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'を'),
              FuriText(text: '計', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'はかる'),
      ]),
  Kanji(
      translation: NA.t('試'),
      kanji: '試',
      onYomi: 'シ',
      kunYomi: 'こころ(みる), ため(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shikennigoukakushita'),
            phraseParts: [
              FuriText(text: '試', furigana: '？', emphasize: true),
              FuriText(text: '験', furigana: 'けん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '合格', furigana: 'ごうかく'),
              FuriText(text: 'した'),
            ],
            answer: 'しけん'),
        PhraseAnswer(
            translation: NA.t('ichidotameshitemitekudasai'),
            phraseParts: [
              FuriText(text: '一度', furigana: 'いちど'),
              FuriText(text: '試', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'みてください'),
            ],
            answer: 'ためして'),
        PhraseAnswer(
            translation: NA.t('ashitasakkaanoshiaigaaru'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'サッカー', furigana: 'soccer'),
              FuriText(text: 'の'),
              FuriText(text: '試', furigana: '？', emphasize: true),
              FuriText(text: '合', furigana: 'あい', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'しあい'),
      ]),
  Kanji(
      translation: NA.t('貸'),
      kanji: '貸',
      onYomi: 'タイ',
      kunYomi: 'か(す), か(し-)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('penwokashitekudasai'),
            phraseParts: [
              FuriText(text: 'ペン', furigana: 'pen'),
              FuriText(text: 'を'),
              FuriText(text: '貸', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'かして'),
        PhraseAnswer(
            translation: NA.t('tomodachiniokanewokasu'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'にお'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'を'),
              FuriText(text: '貸', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'かす'),
        PhraseAnswer(
            translation: NA.t('toukyounochintaihatakai'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'の'),
              FuriText(text: '賃', furigana: 'ちん', emphasize: true),
              FuriText(text: '貸', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'ちんたい'),
      ]),
  Kanji(
      translation: NA.t('質'),
      kanji: '質',
      onYomi: 'シツ, シチ',
      kunYomi: 'たち, ただ(す), わりふ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shitsumonshitemoiidesuka'),
            phraseParts: [
              FuriText(text: '質', furigana: '？', emphasize: true),
              FuriText(text: '問', furigana: 'もん', emphasize: true),
              FuriText(text: 'してもいいですか？'),
            ],
            answer: 'しつもん'),
        PhraseAnswer(
            translation: NA.t('konomisenonikuhashitsugaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'の'),
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'は'),
              FuriText(text: '質', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'しつ'),
        PhraseAnswer(
            translation: NA.t('ekimaenishichiyagaaru'),
            phraseParts: [
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'に'),
              FuriText(text: '質', furigana: '？', emphasize: true),
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'しちや'),
      ]),
  Kanji(
      translation: NA.t('走'),
      kanji: '走',
      onYomi: 'ソウ',
      kunYomi: 'はし(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maiasakouenwohashiru'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'を'),
              FuriText(text: '走', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'はしる'),
        PhraseAnswer(
            translation: NA.t('roukawohashiranaidekudasai'),
            phraseParts: [
              FuriText(text: '廊下', furigana: 'ろうか'),
              FuriText(text: 'を'),
              FuriText(text: '走', furigana: '？', emphasize: true),
              FuriText(text: 'らないで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'はしらないで'),
        PhraseAnswer(
            translation: NA.t('marasonwokansoushita'),
            phraseParts: [
              FuriText(text: 'マラソン', furigana: 'marathon'),
              FuriText(text: 'を'),
              FuriText(text: '完', furigana: 'かん', emphasize: true),
              FuriText(text: '走', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かんそう'),
      ]),
  Kanji(
      translation: NA.t('起'),
      kanji: '起',
      onYomi: 'キ',
      kunYomi: 'お(きる), お(こる), お(こす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maiasarokujiniokiru'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: '六時', furigana: 'ろくじ'),
              FuriText(text: 'に'),
              FuriText(text: '起', furigana: '？', emphasize: true),
              FuriText(text: 'きる', emphasize: true),
            ],
            answer: 'おきる'),
        PhraseAnswer(
            translation: NA.t('ashitashichijiniokoshitekudasai'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: '七時', furigana: 'しちじ'),
              FuriText(text: 'に'),
              FuriText(text: '起', furigana: '？', emphasize: true),
              FuriText(text: 'こして', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'おこして'),
        PhraseAnswer(
            translation: NA.t('kishoujikanharokujidesu'),
            phraseParts: [
              FuriText(text: '起', furigana: '？', emphasize: true),
              FuriText(text: '床', furigana: 'しょう', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'は'),
              FuriText(text: '六時', furigana: 'ろくじ'),
              FuriText(text: 'です'),
            ],
            answer: 'きしょう'),
      ]),
  Kanji(
      translation: NA.t('足'),
      kanji: '足',
      onYomi: 'ソク',
      kunYomi: 'あし, た(りる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashigaitai'),
            phraseParts: [
              FuriText(text: '足', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'あし'),
        PhraseAnswer(
            translation: NA.t('okanegatarinai'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'が'),
              FuriText(text: '足', furigana: '？', emphasize: true),
              FuriText(text: 'りない', emphasize: true),
            ],
            answer: 'たりない'),
        PhraseAnswer(
            translation: NA.t('ensokudeyamaninobotta'),
            phraseParts: [
              FuriText(text: '遠', furigana: 'えん', emphasize: true),
              FuriText(text: '足', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'に'),
              FuriText(text: '登', furigana: 'のぼ'),
              FuriText(text: 'った'),
            ],
            answer: 'えんそく'),
      ]),
  Kanji(
      translation: NA.t('近'),
      kanji: '近',
      onYomi: 'キン, コン',
      kunYomi: 'ちか(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iehaekikarachikaidesu'),
            phraseParts: [
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'は'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'から'),
              FuriText(text: '近', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ちかい'),
        PhraseAnswer(
            translation: NA.t('saikinisogashiidesu'),
            phraseParts: [
              FuriText(text: '最', furigana: 'さい', emphasize: true),
              FuriText(text: '近', furigana: '？', emphasize: true),
              FuriText(text: '忙', furigana: 'いそが'),
              FuriText(text: 'しいです'),
            ],
            answer: 'さいきん'),
        PhraseAnswer(
            translation: NA.t('kinjonosuupaaniiku'),
            phraseParts: [
              FuriText(text: '近', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'じょ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'スーパー', furigana: 'supermarket'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'きんじょ'),
      ]),
  Kanji(
      translation: NA.t('送'),
      kanji: '送',
      onYomi: 'ソウ',
      kunYomi: 'おく(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('meeruwookuru'),
            phraseParts: [
              FuriText(text: 'メール', furigana: 'email'),
              FuriText(text: 'を'),
              FuriText(text: '送', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'おくる'),
        PhraseAnswer(
            translation: NA.t('ekimadeokurimasu'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'まで'),
              FuriText(text: '送', furigana: '？', emphasize: true),
              FuriText(text: 'ります', emphasize: true),
            ],
            answer: 'おくります'),
        PhraseAnswer(
            translation: NA.t('souryouhamuryoudesu'),
            phraseParts: [
              FuriText(text: '送', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '無料', furigana: 'むりょう'),
              FuriText(text: 'です'),
            ],
            answer: 'そうりょう'),
      ]),
  Kanji(
      translation: NA.t('通'),
      kanji: '通',
      onYomi: 'ツウ',
      kunYomi: 'とお(る), かよ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denshadedaigakunikayotteiru'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '通', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'かよって'),
        PhraseAnswer(
            translation: NA.t('mainichikonomichiwotooru'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: 'この'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'とおる'),
        PhraseAnswer(
            translation: NA.t('kokohakoutsuugabenridesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '通', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '便利', furigana: 'べんり'),
              FuriText(text: 'です'),
            ],
            answer: 'こうつう'),
      ]),
  Kanji(
      translation: NA.t('運'),
      kanji: '運',
      onYomi: 'ウン',
      kunYomi: 'はこ(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nimotsuwohakobu'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'を'),
              FuriText(text: '運', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'はこぶ'),
        PhraseAnswer(
            translation: NA.t('chichihauntengajouzudesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '運', furigana: '？', emphasize: true),
              FuriText(text: '転', furigana: 'てん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上手', furigana: 'じょうず'),
              FuriText(text: 'です'),
            ],
            answer: 'うんてん'),
        PhraseAnswer(
            translation: NA.t('kyouhaungaii'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '運', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'うん'),
      ]),
  Kanji(
      translation: NA.t('重'),
      kanji: '重',
      onYomi: 'ジュウ, チョウ',
      kunYomi: 'おも(い), かさ(ねる), かさ(なる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokabanhaomoi'),
            phraseParts: [
              FuriText(text: 'このかばんは'),
              FuriText(text: '重', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'おもい'),
        PhraseAnswer(
            translation: NA.t('taijuugafueta'),
            phraseParts: [
              FuriText(text: '体', furigana: 'たい', emphasize: true),
              FuriText(text: '重', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えた'),
            ],
            answer: 'たいじゅう'),
        PhraseAnswer(
            translation: NA.t('kichounakeikendeshita'),
            phraseParts: [
              FuriText(text: '貴', furigana: 'き', emphasize: true),
              FuriText(text: '重', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '経験', furigana: 'けいけん'),
              FuriText(text: 'でした'),
            ],
            answer: 'きちょう'),
        PhraseAnswer(
            translation: NA.t('osarawokasaneru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '皿', furigana: 'さら'),
              FuriText(text: 'を'),
              FuriText(text: '重', furigana: '？', emphasize: true),
              FuriText(text: 'ねる', emphasize: true),
            ],
            answer: 'かさねる'),
      ]),
  Kanji(
      translation: NA.t('野'),
      kanji: '野',
      onYomi: 'ヤ, ショ',
      kunYomi: 'の',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yasaiwotakusantaberu'),
            phraseParts: [
              FuriText(text: '野', furigana: '？', emphasize: true),
              FuriText(text: '菜', furigana: 'さい', emphasize: true),
              FuriText(text: 'をたくさん'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'やさい'),
        PhraseAnswer(
            translation: NA.t('yakyuuwomirunogasukidesu'),
            phraseParts: [
              FuriText(text: '野', furigana: '？', emphasize: true),
              FuriText(text: '球', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'るのが'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'やきゅう'),
        PhraseAnswer(
            translation: NA.t('kodomotachiganoharadeasobu'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'たちが'),
              FuriText(text: '野', furigana: '？', emphasize: true),
              FuriText(text: '原', furigana: 'はら', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'のはら'),
      ]),
  Kanji(
      translation: NA.t('集'),
      kanji: '集',
      onYomi: 'シュウ',
      kunYomi: 'あつ(まる), あつ(める), つど(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekimaeniatsumattekudasai'),
            phraseParts: [
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'に'),
              FuriText(text: '集', furigana: '？', emphasize: true),
              FuriText(text: 'まって', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'あつまって'),
        PhraseAnswer(
            translation: NA.t('kittewoatsumeteimasu'),
            phraseParts: [
              FuriText(text: '切手', furigana: 'きって'),
              FuriText(text: 'を'),
              FuriText(text: '集', furigana: '？', emphasize: true),
              FuriText(text: 'めて', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'あつめて'),
        PhraseAnswer(
            translation: NA.t('shuugoujikanhahachijidesu'),
            phraseParts: [
              FuriText(text: '集', furigana: '？', emphasize: true),
              FuriText(text: '合', furigana: 'ごう', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'は'),
              FuriText(text: '八時', furigana: 'はちじ'),
              FuriText(text: 'です'),
            ],
            answer: 'しゅうごう'),
      ]),
  Kanji(
      translation: NA.t('音'),
      kanji: '音',
      onYomi: 'オン, イン',
      kunYomi: 'おと, ね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hennaotogasuru'),
            phraseParts: [
              FuriText(text: '変', furigana: 'へん'),
              FuriText(text: 'な'),
              FuriText(text: '音', furigana: '？', emphasize: true),
              FuriText(text: 'がする'),
            ],
            answer: 'おと'),
        PhraseAnswer(
            translation: NA.t('donnaongakuwokikimasuka'),
            phraseParts: [
              FuriText(text: 'どんな'),
              FuriText(text: '音', furigana: '？', emphasize: true),
              FuriText(text: '楽', furigana: 'がく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'きますか？'),
            ],
            answer: 'おんがく'),
        PhraseAnswer(
            translation: NA.t('honnedehanasou'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '音', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'そう'),
            ],
            answer: 'ほんね'),
        PhraseAnswer(
            translation: NA.t('nihongonoboinhaitsutsudesu'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'の'),
              FuriText(text: '母', furigana: 'ぼ', emphasize: true),
              FuriText(text: '音', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '五', furigana: 'いつ'),
              FuriText(text: 'つです'),
            ],
            answer: 'ぼいん'),
      ]),
  Kanji(
      translation: NA.t('題'),
      kanji: '題',
      onYomi: 'ダイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shukudaiwowasureta'),
            phraseParts: [
              FuriText(text: '宿', furigana: 'しゅく', emphasize: true),
              FuriText(text: '題', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れた'),
            ],
            answer: 'しゅくだい'),
        PhraseAnswer(
            translation: NA.t('konoutanodaimeihanandesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'の'),
              FuriText(text: '題', furigana: '？', emphasize: true),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'だいめい'),
        PhraseAnswer(
            translation: NA.t('wadaiwokaemashou'),
            phraseParts: [
              FuriText(text: '話', furigana: 'わ', emphasize: true),
              FuriText(text: '題', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'えましょう'),
            ],
            answer: 'わだい'),
      ]),
  Kanji(
      translation: NA.t('風'),
      kanji: '風',
      onYomi: 'フウ, フ',
      kunYomi: 'かぜ, かざ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhakazegatsuyoi'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '風', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '強', furigana: 'つよ'),
              FuriText(text: 'い'),
            ],
            answer: 'かぜ'),
        PhraseAnswer(
            translation: NA.t('ofuronihairu'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '風', furigana: '？', emphasize: true),
              FuriText(text: '呂', furigana: 'ろ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'おふろ'),
        PhraseAnswer(
            translation: NA.t('taifuudedenshagatomatta'),
            phraseParts: [
              FuriText(text: '台', furigana: 'たい', emphasize: true),
              FuriText(text: '風', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まった'),
            ],
            answer: 'たいふう'),
      ]),
  Kanji(
      translation: NA.t('飯'),
      kanji: '飯',
      onYomi: 'ハン',
      kunYomi: 'めし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gohangadekitayo'),
            phraseParts: [
              FuriText(text: 'ご', emphasize: true),
              FuriText(text: '飯', furigana: '？', emphasize: true),
              FuriText(text: 'ができたよ'),
            ],
            answer: 'ごはん'),
        PhraseAnswer(
            translation: NA.t('suihankiwokatta'),
            phraseParts: [
              FuriText(text: '炊', furigana: 'すい', emphasize: true),
              FuriText(text: '飯', furigana: '？', emphasize: true),
              FuriText(text: '器', furigana: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'すいはんき'),
        PhraseAnswer(
            translation: NA.t('yakimeshiwotsukuru'),
            phraseParts: [
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '飯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'やきめし'),
      ]),
  Kanji(
      translation: NA.t('館'),
      kanji: '館',
      onYomi: 'カン',
      kunYomi: 'やかた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toshokandehonwoyomu'),
            phraseParts: [
              FuriText(text: '図', furigana: 'と', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: '館', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'としょかん'),
        PhraseAnswer(
            translation: NA.t('eigakanhaekinomaedesu'),
            phraseParts: [
              FuriText(text: '映', furigana: 'えい', emphasize: true),
              FuriText(text: '画', furigana: 'が', emphasize: true),
              FuriText(text: '館', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'です'),
            ],
            answer: 'えいがかん'),
        PhraseAnswer(
            translation: NA.t('bijutsukanhagetsuyoubigayasumidesu'),
            phraseParts: [
              FuriText(text: '美', furigana: 'び', emphasize: true),
              FuriText(text: '術', furigana: 'じゅつ', emphasize: true),
              FuriText(text: '館', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '月曜日', furigana: 'げつようび'),
              FuriText(text: 'が'),
              FuriText(text: '休', furigana: 'やす'),
              FuriText(text: 'みです'),
            ],
            answer: 'びじゅつかん'),
      ]),
  Kanji(
      translation: NA.t('駅'),
      kanji: '駅',
      onYomi: 'エキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekihadokodesuka'),
            phraseParts: [
              FuriText(text: '駅', furigana: '？', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'えき'),
        PhraseAnswer(
            translation: NA.t('toukyouekidenorikaeru'),
            phraseParts: [
              FuriText(text: '東', furigana: 'とう', emphasize: true),
              FuriText(text: '京', furigana: 'きょう', emphasize: true),
              FuriText(text: '駅', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'り'),
              FuriText(text: '換', furigana: 'か'),
              FuriText(text: 'える'),
            ],
            answer: 'とうきょうえき'),
        PhraseAnswer(
            translation: NA.t('shinkansendeekibenwotaberu'),
            phraseParts: [
              FuriText(text: '新幹線', furigana: 'しんかんせん'),
              FuriText(text: 'で'),
              FuriText(text: '駅', furigana: '？', emphasize: true),
              FuriText(text: '弁', furigana: 'べん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'えきべん'),
      ]),
  Kanji(
      translation: NA.t('験'),
      kanji: '験',
      onYomi: 'ケン',
      kunYomi: 'あかし, ため(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('keikengaarimasen'),
            phraseParts: [
              FuriText(text: '経', furigana: 'けい', emphasize: true),
              FuriText(text: '験', furigana: '？', emphasize: true),
              FuriText(text: 'がありません'),
            ],
            answer: 'けいけん'),
        PhraseAnswer(
            translation: NA.t('rikanojikkenhatanoshii'),
            phraseParts: [
              FuriText(text: '理科', furigana: 'りか'),
              FuriText(text: 'の'),
              FuriText(text: '実', furigana: 'じっ', emphasize: true),
              FuriText(text: '験', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しい'),
            ],
            answer: 'じっけん'),
        PhraseAnswer(
            translation: NA.t('ashitahasuugakunoshikendesu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '数学', furigana: 'すうがく'),
              FuriText(text: 'の'),
              FuriText(text: '試', furigana: 'し', emphasize: true),
              FuriText(text: '験', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しけん'),
      ]),
  Kanji(
      translation: NA.t('鳥'),
      kanji: '鳥',
      onYomi: 'チョウ',
      kunYomi: 'とり',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kokohadonnatorigaimasuka'),
          phraseParts: [
            FuriText(text: 'ここはどんな'),
            FuriText(text: '鳥', furigana: '？', emphasize: true),
            FuriText(text: 'がいますか？'),
          ],
          answer: 'とり',
        ),
        PhraseAnswer(
          translation: NA.t('hakuchouhakireidesu'),
          phraseParts: [
            FuriText(text: '白', furigana: 'はく', emphasize: true),
            FuriText(text: '鳥', furigana: '？', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: 'きれいです'),
          ],
          answer: 'はくちょう',
        ),
        PhraseAnswer(
            translation: NA.t('yakitoriwotabetai'),
            phraseParts: [
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '鳥', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べたい'),
            ],
            answer: 'やきとり'),
      ]),
  Kanji(
      translation: NA.t('犬'),
      kanji: '犬',
      onYomi: 'ケン',
      kunYomi: 'いぬ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('donnainugagokidesuka'),
          phraseParts: [
            FuriText(text: 'どんな'),
            FuriText(text: '犬', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '好', furigana: 'す'),
            FuriText(text: 'き'),
            FuriText(text: 'ですか？'),
          ],
          answer: 'いぬ',
        ),
        PhraseAnswer(
            translation: NA.t('koinugaumareta'),
            phraseParts: [
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: '犬', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '生', furigana: 'う'),
              FuriText(text: 'まれた'),
            ],
            answer: 'こいぬ'),
        PhraseAnswer(
            translation: NA.t('aikentosanposuru'),
            phraseParts: [
              FuriText(text: '愛', furigana: 'あい', emphasize: true),
              FuriText(text: '犬', furigana: '？', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '散歩', furigana: 'さんぽ'),
              FuriText(text: 'する'),
            ],
            answer: 'あいけん'),
        //PhraseAnswer(
        //　TODO: 狂犬病 for higher levels
        //),
      ]),
  Kanji(
      translation: NA.t('目'),
      kanji: '目',
      onYomi: 'モク, ボク',
      kunYomi: 'め',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('karehaameowotojita'),
          phraseParts: [
            FuriText(text: '彼', furigana: 'かれ'),
            FuriText(text: 'は'),
            FuriText(text: '目', furigana: '？', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '閉', furigana: 'と'),
            FuriText(text: 'じた'),
          ],
          answer: 'め',
        ),
        PhraseAnswer(
          translation: NA.t('nanomokutekidekitanodesuka'),
          phraseParts: [
            FuriText(text: '何', furigana: 'なん'),
            FuriText(text: 'の'),
            FuriText(text: '目', furigana: '？', emphasize: true),
            FuriText(text: '的', furigana: 'てき', emphasize: true),
            FuriText(text: 'で'),
            FuriText(text: '来', furigana: 'き'),
            FuriText(text: 'た'),
            FuriText(text: 'の'),
            FuriText(text: 'です'),
            FuriText(text: 'か？'),
          ],
          answer: 'もくてき',
        ),
        PhraseAnswer(
            translation: NA.t('futatsumenokadowomiginimagattekudasai'),
            phraseParts: [
              FuriText(text: '二', furigana: 'ふた', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
              FuriText(text: '目', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '角', furigana: 'かど'),
              FuriText(text: 'を'),
              FuriText(text: '右', furigana: 'みぎ'),
              FuriText(text: 'に'),
              FuriText(text: '曲', furigana: 'ま'),
              FuriText(text: 'がってください'),
            ],
            answer: 'ふたつめ'),
      ]),
  Kanji(
      translation: NA.t('魚'),
      kanji: '魚',
      onYomi: 'ギョ, リョウ',
      kunYomi: 'うお, -ざかな, -さかな',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kanojohaamarisakanawotabenai'),
          phraseParts: [
            FuriText(text: '彼女', furigana: 'かのじょ'),
            FuriText(text: 'は'),
            FuriText(text: 'あまり'),
            FuriText(text: '魚', furigana: '？', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '食', furigana: 'た'),
            FuriText(text: 'べない'),
          ],
          answer: 'さかな',
        ),
        PhraseAnswer(
            translation: NA.t('kingyowokatteimasu'),
            phraseParts: [
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: '魚', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飼', furigana: 'か'),
              FuriText(text: 'っています'),
            ],
            answer: 'きんぎょ'),
        PhraseAnswer(
            translation: NA.t('yakizakanateishokuwokudasai'),
            phraseParts: [
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '魚', furigana: '？', emphasize: true),
              FuriText(text: '定食', furigana: 'ていしょく'),
              FuriText(text: 'をください'),
            ],
            answer: 'やきざかな'),
      ]),
  Kanji(
      translation: NA.t('転'),
      kanji: '転',
      onYomi: 'テン',
      kunYomi: 'ころぶ, ころがる, ころげる',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kyuunikoronda'),
          phraseParts: [
            FuriText(text: '急', furigana: 'きゅう'),
            FuriText(text: 'に'),
            FuriText(text: '転', furigana: '？', emphasize: true),
            FuriText(text: 'んだ', emphasize: true),
          ],
          answer: 'ころんだ',
        ),
        PhraseAnswer(
          translation: NA.t('kaitenzushiniikitai'),
          phraseParts: [
            FuriText(text: '回', furigana: 'かい', emphasize: true),
            FuriText(text: '転', furigana: '？', emphasize: true),
            FuriText(text: '寿司', furigana: 'すし'),
            FuriText(text: 'に'),
            FuriText(text: '行', furigana: 'い'),
            FuriText(text: 'きたい'),
          ],
          answer: 'かいてん',
        ),
        PhraseAnswer(
            translation: NA.t('boorugakorogatta'),
            phraseParts: [
              FuriText(text: 'ボール', furigana: 'ball'),
              FuriText(text: 'が'),
              FuriText(text: '転', furigana: '？', emphasize: true),
              FuriText(text: 'がった', emphasize: true),
            ],
            answer: 'ころがった'),
      ]),
  Kanji(
      translation: NA.t('週'),
      kanji: '週',
      onYomi: 'シュウ',
      kunYomi: 'しゅう',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('shuumatsuhananiwoshimasuka'),
          phraseParts: [
            FuriText(text: '週', furigana: '？', emphasize: true),
            FuriText(text: '末', furigana: 'まつ', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: '何', furigana: 'なに'),
            FuriText(text: 'をしますか？'),
          ],
          answer: 'しゅうまつ',
        ),
        PhraseAnswer(
          translation: NA.t('shuuniikkai'),
          phraseParts: [
            FuriText(text: '週', furigana: '？', emphasize: true),
            FuriText(text: 'に'),
            FuriText(text: '一回', furigana: 'いっかい'),
          ],
          answer: 'しゅう',
        ),
        PhraseAnswer(
            translation: NA.t('raishuumataaimashou'),
            phraseParts: [
              FuriText(text: '来', furigana: 'らい', emphasize: true),
              FuriText(text: '週', furigana: '？', emphasize: true),
              FuriText(text: 'また'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'いましょう'),
            ],
            answer: 'らいしゅう'),
      ]),
  Kanji(
      translation: NA.t('道'),
      kanji: '道',
      onYomi: 'ドウ, トウ',
      kunYomi: 'みち',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('michiagakireidesu'),
          phraseParts: [
            FuriText(text: '道', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: 'キレイ'),
            FuriText(text: 'です'),
          ],
          answer: 'みち',
        ),
        PhraseAnswer(
          translation: NA.t('dourohaabunaidesu'),
          phraseParts: [
            FuriText(text: '道', furigana: '？', emphasize: true),
            FuriText(text: '路', furigana: 'ろ', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: '危', furigana: 'あぶ'),
            FuriText(text: 'ないです'),
          ],
          answer: 'どうろ',
        ),
        PhraseAnswer(
            translation: NA.t('shodouwonaratteiru'),
            phraseParts: [
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: '道', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'っている'),
            ],
            answer: 'しょどう'),
      ]),
  Kanji(
      translation: NA.t('院'),
      kanji: '院',
      onYomi: 'イン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('byouinniikanaitoikenai'),
          phraseParts: [
            FuriText(text: '病', furigana: 'びょう', emphasize: true),
            FuriText(text: '院', furigana: '？', emphasize: true),
            FuriText(text: 'に'),
            FuriText(text: '行', furigana: 'い'),
            FuriText(text: 'かないといけない'),
          ],
          answer: 'びょういん',
        ),
        PhraseAnswer(
          translation: NA.t('nyuuinshimashita'),
          phraseParts: [
            FuriText(text: '入', furigana: 'にゅう', emphasize: true),
            FuriText(text: '院', furigana: '？', emphasize: true),
            FuriText(text: 'しました'),
          ],
          answer: 'にゅういん',
        ),
        PhraseAnswer(
            translation: NA.t('biyouinwoyoyakusuru'),
            phraseParts: [
              FuriText(text: '美', furigana: 'び', emphasize: true),
              FuriText(text: '容', furigana: 'よう', emphasize: true),
              FuriText(text: '院', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '予約', furigana: 'よやく'),
              FuriText(text: 'する'),
            ],
            answer: 'びよういん'),
      ]),
  Kanji(
      translation: NA.t('強'),
      kanji: '強',
      onYomi: 'キョウ, ゴウ',
      kunYomi: 'つよい, しいる',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('uchinoinuhatsuyoi'),
          phraseParts: [
            FuriText(text: '家', furigana: 'うち'),
            FuriText(text: 'の'),
            FuriText(text: '犬', furigana: 'いぬ'),
            FuriText(text: 'は'),
            FuriText(text: '強', furigana: '？', emphasize: true),
            FuriText(text: 'い', emphasize: true),
          ],
          answer: 'つよい',
        ),
        PhraseAnswer(
          translation: NA.t('benkyouhataihendesu'),
          phraseParts: [
            FuriText(text: '勉', furigana: 'べん', emphasize: true),
            FuriText(text: '強', furigana: '？', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: '大変', furigana: 'たいへん'),
            FuriText(text: 'です'),
          ],
          answer: 'べんきょう',
        ),
        PhraseAnswer(
            translation: NA.t('karehasukoshigouinnahitodesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '少', furigana: 'すこ'),
              FuriText(text: 'し'),
              FuriText(text: '強', furigana: '？', emphasize: true),
              FuriText(text: '引', furigana: 'いん', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'ごういん'),
      ]),
  Kanji(
      translation: NA.t('元'),
      kanji: '元',
      onYomi: 'ゲン, ガン',
      kunYomi: 'もと',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('ashimotonikiwotsuketekudasai'),
          phraseParts: [
            FuriText(text: '足', furigana: 'あし', emphasize: true),
            FuriText(text: '元', furigana: '？', emphasize: true),
            FuriText(text: 'に'),
            FuriText(text: '気', furigana: 'き'),
            FuriText(text: 'をつけてください'),
          ],
          answer: 'あしもと',
        ),
        PhraseAnswer(
          translation: NA.t('okaasanhagenkikana'),
          phraseParts: [
            FuriText(text: 'お'),
            FuriText(text: '母', furigana: 'かあ'),
            FuriText(text: 'さんは'),
            FuriText(text: '元', furigana: '？', emphasize: true),
            FuriText(text: '気', furigana: 'き', emphasize: true),
            FuriText(text: 'かな？'),
          ],
          answer: 'げんき',
        ),
        PhraseAnswer(
            translation: NA.t('ganjitsuhakazokutosugoshimasu'),
            phraseParts: [
              FuriText(text: '元', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'と'),
              FuriText(text: '過', furigana: 'す'),
              FuriText(text: 'ごします'),
            ],
            answer: 'がんじつ'),
      ]),
  Kanji(
      translation: NA.t('兄'),
      kanji: '兄',
      onYomi: 'ケイ, キョウ',
      kunYomi: 'あに',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('anihadaigakuseidesu'),
          phraseParts: [
            FuriText(text: '兄', furigana: '？', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: '大学生', furigana: 'だいがくせい'),
            FuriText(text: 'です'),
          ],
          answer: 'あに',
        ),
        PhraseAnswer(
          translation: NA.t('sonofutarihakyoudaidesu'),
          phraseParts: [
            FuriText(text: 'その'),
            FuriText(text: '二人', furigana: 'ふたり'),
            FuriText(text: 'は'),
            FuriText(text: '兄', furigana: '？', emphasize: true),
            FuriText(text: '弟', furigana: 'だい', emphasize: true),
            FuriText(text: 'です'),
          ],
          answer: 'きょうだい',
        ),
        PhraseAnswer(
            translation: NA.t('oniisanhanansaidesuka'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '兄', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何歳', furigana: 'なんさい'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おにいさん'),
      ]),
  Kanji(
      translation: NA.t('店'),
      kanji: '店',
      onYomi: 'テン',
      kunYomi: 'みせ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('konoomisetakai'),
          phraseParts: [
            FuriText(text: 'この'),
            FuriText(text: 'お', emphasize: true),
            FuriText(text: '店', furigana: '？', emphasize: true),
            FuriText(text: '高', furigana: 'たか'),
            FuriText(text: 'い'),
          ],
          answer: 'おみせ',
        ),
        PhraseAnswer(
          translation: NA.t('heitennooshirase'),
          phraseParts: [
            FuriText(text: '閉', furigana: 'へい', emphasize: true),
            FuriText(text: '店', furigana: '？', emphasize: true),
            FuriText(text: 'の'),
            FuriText(text: 'お'),
            FuriText(text: '知', furigana: 'し'),
            FuriText(text: 'らせ'),
          ],
          answer: 'へいてん',
        ),
        PhraseAnswer(
            translation: NA.t('ekinobaitendemizuwokau'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'の'),
              FuriText(text: '売', furigana: 'ばい', emphasize: true),
              FuriText(text: '店', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ばいてん'),
      ]),
  Kanji(
      translation: NA.t('心'),
      kanji: '心',
      onYomi: 'シン',
      kunYomi: 'こころ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kokoronosokokaraarigatou'),
          phraseParts: [
            FuriText(text: '心', furigana: '？', emphasize: true),
            FuriText(text: 'の'),
            FuriText(text: '底', furigana: 'そこ'),
            FuriText(text: 'からありがとう'),
          ],
          answer: 'こころ',
        ),
        PhraseAnswer(
          translation: NA.t('shinpaisinaidekudasai'),
          phraseParts: [
            FuriText(text: '心', furigana: '？', emphasize: true),
            FuriText(text: '配', furigana: 'ぱい', emphasize: true),
            FuriText(text: 'しないでください'),
          ],
          answer: 'しんぱい',
        ),
        PhraseAnswer(
            translation: NA.t('sorewokiiteanshinshimashita'),
            phraseParts: [
              FuriText(text: 'それを'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'いて'),
              FuriText(text: '安', furigana: 'あん', emphasize: true),
              FuriText(text: '心', furigana: '？', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'あんしん'),
      ]),
  Kanji(
      translation: NA.t('朝'),
      kanji: '朝',
      onYomi: 'チョウ',
      kunYomi: 'あさ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('asakaraurusai'),
          phraseParts: [
            FuriText(text: '朝', furigana: '？', emphasize: true),
            FuriText(text: 'からうるさい'),
          ],
          answer: 'あさ',
        ),
        PhraseAnswer(
          translation: NA.t('choushokuwotabenai'),
          phraseParts: [
            FuriText(text: '朝', furigana: '？', emphasize: true),
            FuriText(text: '食', furigana: 'しょく', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '食', furigana: 'た'),
            FuriText(text: 'べない'),
          ],
          answer: 'ちょうしょく',
        ),
        PhraseAnswer(
            translation: NA.t('asagohanwotsukuru'),
            phraseParts: [
              FuriText(text: '朝', furigana: '？', emphasize: true),
              FuriText(text: 'ご', emphasize: true),
              FuriText(text: '飯', furigana: 'はん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'あさごはん'),
      ]),
  Kanji(
      translation: NA.t('楽'),
      kanji: '楽',
      onYomi: 'ガク, ラク',
      kunYomi: 'たのしい, たのしむ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kokohananigatanoshiidesuka'),
          phraseParts: [
            FuriText(text: 'ここは'),
            FuriText(text: '何', furigana: 'なに'),
            FuriText(text: 'が'),
            FuriText(text: '楽', furigana: '？', emphasize: true),
            FuriText(text: 'しい', emphasize: true),
            FuriText(text: 'ですか？'),
          ],
          answer: 'たのしい',
        ),
        PhraseAnswer(
          translation: NA.t('donnaongakugasuki'),
          phraseParts: [
            FuriText(text: 'どんな'),
            FuriText(text: '音', furigana: 'おん', emphasize: true),
            FuriText(text: '楽', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '好き', furigana: 'すき'),
            FuriText(text: '？'),
          ],
          answer: 'おんがく',
        ),
        PhraseAnswer(
          translation: NA.t('rakunaundoushitai'),
          phraseParts: [
            FuriText(text: '楽', furigana: '？', emphasize: true),
            FuriText(text: 'な'),
            FuriText(text: '運動', furigana: 'うんどう'),
            FuriText(text: 'を'),
            FuriText(text: 'したい'),
          ],
          answer: 'らく',
        )
      ]),
  Kanji(
      translation: NA.t('言'),
      kanji: '言',
      onYomi: 'ゲン, ゴン',
      kunYomi: 'い',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('nanteiebaikawakaranai'),
          phraseParts: [
            FuriText(text: '何', furigana: 'なん'),
            FuriText(text: 'て'),
            FuriText(text: '言', furigana: '？', emphasize: true),
            FuriText(text: 'えば', emphasize: true),
            FuriText(text: 'いい'),
            FuriText(text: 'か'),
            FuriText(text: 'わからない'),
          ],
          answer: 'いえば',
        ),
        PhraseAnswer(
          translation: NA.t('gengoiroironaraitai'),
          phraseParts: [
            FuriText(text: '言', furigana: '？', emphasize: true),
            FuriText(text: '語', furigana: 'ご', emphasize: true),
            FuriText(text: 'いろいろ'),
            FuriText(text: '習', furigana: 'なら'),
            FuriText(text: 'いたい'),
          ],
          answer: 'げんご',
        ),
        PhraseAnswer(
          translation: NA.t('iikataawaruiyo'),
          phraseParts: [
            FuriText(text: '言', furigana: '？', emphasize: true),
            FuriText(text: 'い', emphasize: true),
            FuriText(text: '方', furigana: 'かた', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '悪', furigana: 'わる'),
            FuriText(text: 'いよ'),
          ],
          answer: 'いいかた',
        )
      ]),
  Kanji(
      translation: NA.t('体'),
      kanji: '体',
      onYomi: 'タイ, テイ',
      kunYomi: 'からだ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('karadagaitai'),
          phraseParts: [
            FuriText(text: '体', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '痛', furigana: 'いた'),
            FuriText(text: 'い'),
          ],
          answer: 'からだ',
        ),
        PhraseAnswer(
          translation: NA.t('ichidohataikenshitemitai'),
          phraseParts: [
            FuriText(text: '一度', furigana: 'いちど'),
            FuriText(text: 'は'),
            FuriText(text: '体', furigana: '？', emphasize: true),
            FuriText(text: '験', furigana: 'けん', emphasize: true),
            FuriText(text: 'してみたい'),
          ],
          answer: 'たいけん',
        ),
        PhraseAnswer(
            translation: NA.t('taionwohakaru'),
            phraseParts: [
              FuriText(text: '体', furigana: '？', emphasize: true),
              FuriText(text: '温', furigana: 'おん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '測', furigana: 'はか'),
              FuriText(text: 'る'),
            ],
            answer: 'たいおん'),
      ]),
  Kanji(
      translation: NA.t('作'),
      kanji: '作',
      onYomi: 'サク, サ',
      kunYomi: 'つくる, つくり',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('anzennasagyou'),
          phraseParts: [
            FuriText(text: '安全', furigana: 'あんぜん'),
            FuriText(text: 'な'),
            FuriText(text: '作', furigana: '？', emphasize: true),
            FuriText(text: '業', furigana: 'ぎょう', emphasize: true)
          ],
          answer: 'さぎょう',
        ),
        PhraseAnswer(
          translation: NA.t('kidenanikawotsukuru'),
          phraseParts: [
            FuriText(text: '木', furigana: 'き'),
            FuriText(text: 'で'),
            FuriText(text: '何', furigana: 'なに'),
            FuriText(text: 'かを'),
            FuriText(text: '作', furigana: '？', emphasize: true),
            FuriText(text: 'る', emphasize: true),
          ],
          answer: 'つくる',
        ),
        PhraseAnswer(
          translation: NA.t('tsukurikataoshiete'),
          phraseParts: [
            FuriText(text: '作', furigana: '？', emphasize: true),
            FuriText(text: 'りかた', emphasize: true),
            FuriText(text: '教', furigana: 'おし'),
            FuriText(text: 'えて'),
          ],
          answer: 'つくりかた',
        )
      ]),
  Kanji(
      translation: NA.t('図'),
      kanji: '図',
      onYomi: 'ズ, ト',
      kunYomi: 'え, -ずみ',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('chizuwoomisete'),
          phraseParts: [
            FuriText(text: '地', furigana: 'ち', emphasize: true),
            FuriText(text: '図', furigana: '？', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '見', furigana: 'み'),
            FuriText(text: 'せて'),
          ],
          answer: 'ちず',
        ),
        PhraseAnswer(
          translation: NA.t('toshokandebenkyoushimasu'),
          phraseParts: [
            FuriText(text: '図', furigana: '？', emphasize: true),
            FuriText(text: '書館', furigana: 'しょかん', emphasize: true),
            FuriText(text: 'で'),
            FuriText(text: '勉強', furigana: 'べんきょう'),
            FuriText(text: 'します'),
          ],
          answer: 'としょかん',
        ),
        PhraseAnswer(
            translation: NA.t('zuwomitesetsumeisuru'),
            phraseParts: [
              FuriText(text: '図', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'て'),
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'する'),
            ],
            answer: 'ず'),
      ]),
  Kanji(
      translation: NA.t('事'),
      kanji: '事',
      onYomi: 'ジ, ズ',
      kunYomi: 'こと',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('nattouwotabetakotogaarimasuka'),
          phraseParts: [
            FuriText(text: '納豆', furigana: 'なっとう'),
            FuriText(text: 'を'),
            FuriText(text: '食', furigana: 'た'),
            FuriText(text: 'べた'),
            FuriText(text: '事', furigana: '？', emphasize: true),
            FuriText(text: 'がありますか？'),
          ],
          answer: 'こと',
        ),
        PhraseAnswer(
          translation: NA.t('kurumanojikogaooidesu'),
          phraseParts: [
            FuriText(text: '車', furigana: 'くるま'),
            FuriText(text: 'の'),
            FuriText(text: '事', furigana: '？', emphasize: true),
            FuriText(text: '故', furigana: 'こ', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '多', furigana: 'おお'),
            FuriText(text: 'いです'),
          ],
          answer: 'じこ',
        ),
        PhraseAnswer(
            translation: NA.t('atarashiishigotowosagashiteiru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '仕', furigana: 'し', emphasize: true),
              FuriText(text: '事', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'している'),
            ],
            answer: 'しごと'),
      ]),
  Kanji(
      translation: NA.t('使'),
      kanji: '使',
      onYomi: 'シ',
      kunYomi: 'つかう',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('okaneotakusantsukatta'),
          phraseParts: [
            FuriText(text: 'お金', furigana: 'おかね'),
            FuriText(text: 'たくさん'),
            FuriText(text: '使', furigana: '？', emphasize: true),
            FuriText(text: 'った', emphasize: true),
          ],
          answer: 'つかった',
        ),
        PhraseAnswer(
          translation: NA.t('goshiyoukudasai'),
          phraseParts: [
            FuriText(text: 'ご'),
            FuriText(text: '使', furigana: '？', emphasize: true),
            FuriText(text: '用', furigana: 'よう', emphasize: true),
            FuriText(text: 'ください'),
          ],
          answer: 'しよう',
        ),
        PhraseAnswer(
            translation: NA.t('konokikainotsukaikatawooshietekudasai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '機械', furigana: 'きかい'),
              FuriText(text: 'の'),
              FuriText(text: '使', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '方', furigana: 'かた', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'つかいかた'),
      ]),
  Kanji(
      translation: NA.t('会'),
      kanji: '会',
      onYomi: 'カイ, エ',
      kunYomi: 'あ(う)',
      phraseAnswers: [
        PhraseAnswer(
          translation: NA.t('kaishaniikumasu'),
          phraseParts: [
            FuriText(text: '会', furigana: '？', emphasize: true),
            FuriText(text: '社', furigana: 'しゃ', emphasize: true),
            FuriText(text: 'に'),
            FuriText(text: '行', furigana: 'い'),
            FuriText(text: 'きます'),
          ],
          answer: 'かいしゃ',
        ),
        PhraseAnswer(
          translation: NA.t('nanjiniaouka'),
          phraseParts: [
            FuriText(text: '何時', furigana: 'なんじ'),
            FuriText(text: 'に'),
            FuriText(text: '会', furigana: '？', emphasize: true),
            FuriText(text: 'おう', emphasize: true),
            FuriText(text: 'か？'),
          ],
          answer: 'あおう',
        ),
        PhraseAnswer(
            translation: NA.t('kaigihasanjikaradesu'),
            phraseParts: [
              FuriText(text: '会', furigana: '？', emphasize: true),
              FuriText(text: '議', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三時', furigana: 'さんじ'),
              FuriText(text: 'からです'),
            ],
            answer: 'かいぎ'),
      ]),
  Kanji(
      translation: NA.t('住'),
      kanji: '住',
      onYomi: 'ジュウ, チュウ',
      kunYomi: 'すむ, すまう',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('dokonisumitaikawakaranai'),
            phraseParts: [
              FuriText(text: 'どこに'),
              FuriText(text: '住', furigana: '？', emphasize: true),
              FuriText(text: 'みたい', emphasize: true),
              FuriText(text: 'かわからない'),
            ],
            answer: 'すみたい'),
        PhraseAnswer(
          translation: NA.t('juushowoooshietekudasai'),
          phraseParts: [
            FuriText(text: '住', furigana: '？', emphasize: true),
            FuriText(text: '所', furigana: 'しょ', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '教', furigana: 'おし'),
            FuriText(text: 'えてください'),
          ],
          answer: 'じゅうしょ',
        ),
        PhraseAnswer(
            translation: NA.t('kokohashizukanajuutakugaidesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '静', furigana: 'しず'),
              FuriText(text: 'かな'),
              FuriText(text: '住', furigana: '？', emphasize: true),
              FuriText(text: '宅', furigana: 'たく', emphasize: true),
              FuriText(text: '街', furigana: 'がい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'じゅうたくがい'),
      ]),
  Kanji(
      translation: NA.t('曜'),
      kanji: '曜',
      onYomi: 'ヨウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('getsuyoubinoyoteigaaru'),
            phraseParts: [
              FuriText(text: '月', furigana: 'げつ', emphasize: true),
              FuriText(text: '曜', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'び', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '予定', furigana: 'よてい'),
              FuriText(text: 'がある'),
            ],
            answer: 'げつようび'),
        PhraseAnswer(
          translation: NA.t('kyouhananyoubidesuka'),
          phraseParts: [
            FuriText(text: '今日', furigana: 'きょう'),
            FuriText(text: 'は'),
            FuriText(text: '何', furigana: 'なん', emphasize: true),
            FuriText(text: '曜', furigana: '？', emphasize: true),
            FuriText(text: '日', furigana: 'び', emphasize: true),
            FuriText(text: 'ですか？'),
          ],
          answer: 'なんようび',
        ),
        PhraseAnswer(
            translation: NA.t('nichiyoubihaieniimasu'),
            phraseParts: [
              FuriText(text: '日', furigana: 'にち', emphasize: true),
              FuriText(text: '曜', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'び', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'にいます'),
            ],
            answer: 'にちようび'),
      ]),
  Kanji(
      translation: NA.t('安'),
      kanji: '安',
      onYomi: 'アン',
      kunYomi: 'やすい, やすまる, やす, やす(らか)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoomisehayasuidesu'),
            phraseParts: [
              FuriText(text: 'このお'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: '安', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'やすい'),
        PhraseAnswer(
            translation: NA.t('anzennamachigasukidesu'),
            phraseParts: [
              FuriText(text: '安', furigana: '？', emphasize: true),
              FuriText(text: '全', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '街', furigana: 'まち'),
              FuriText(text: 'がすきです'),
            ],
            answer: 'あんぜん'),
        PhraseAnswer(
            translation: NA.t('yasaigayasukunatta'),
            phraseParts: [
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'が'),
              FuriText(text: '安', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: 'なった'),
            ],
            answer: 'やすく'),
      ]),
  Kanji(
      translation: NA.t('新'),
      kanji: '新',
      onYomi: 'しん, さん',
      kunYomi: 'アタラシイ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ataraishiikurumiokaimashita'),
            phraseParts: [
              FuriText(text: '新', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'いました'),
            ],
            answer: 'あたらしい'),
        PhraseAnswer(
            translation: NA.t('shinjingafutarimohaitta'),
            phraseParts: [
              FuriText(text: '新', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'も'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'しんじん'),
        PhraseAnswer(
            translation: NA.t('shinkansennozaseki'),
            phraseParts: [
              FuriText(text: '新', furigana: '？', emphasize: true),
              FuriText(text: '幹線', furigana: 'かんせん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '座席', furigana: 'ざせき'),
            ],
            answer: 'しんかんせん'),
      ]),
  Kanji(
      translation: NA.t('古'),
      kanji: '古',
      onYomi: 'コ',
      kunYomi: 'ふる(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konotatemonohontounifuruidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '建物', furigana: 'たてもの'),
              FuriText(text: 'は'),
              FuriText(text: '本当', furigana: 'ほんとう'),
              FuriText(text: 'に'),
              FuriText(text: '古', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ふるい'),
        PhraseAnswer(
            translation: NA.t('chuuukonokurumiokaimashita'),
            phraseParts: [
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '古', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'いました'),
            ],
            answer: 'ちゅうこ'),
        PhraseAnswer(
            translation: NA.t('furuhonwouru'),
            phraseParts: [
              FuriText(text: '古', furigana: '？', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '売', furigana: 'う'),
              FuriText(text: 'る'),
            ],
            answer: 'ふるほん'),
      ]),
  Kanji(
      translation: NA.t('明'),
      kanji: '明',
      onYomi: 'メイ, ミョウ',
      kunYomi: 'あかり, あかるい, あかるむ, あからむ, あきらか, あける, あく, あくる, あかす',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gamengaakarui'),
            phraseParts: [
              FuriText(text: '画面', furigana: 'がめん'),
              FuriText(text: 'が'),
              FuriText(text: '明', furigana: '？', emphasize: true),
              FuriText(text: 'るい', emphasize: true),
            ],
            answer: 'あかるい'),
        PhraseAnswer(
            translation: NA.t('ashitahaamedesuka'),
            phraseParts: [
              FuriText(text: '明日', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'あした'),
        PhraseAnswer(
            translation: NA.t('mouichidosetsumeishitekudasai'),
            phraseParts: [
              FuriText(text: 'もう'),
              FuriText(text: '一度', furigana: 'いちど'),
              FuriText(text: '説', furigana: 'せつ', emphasize: true),
              FuriText(text: '明', furigana: '？', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'せつめい'),
        PhraseAnswer(
            translation: NA.t('akemashiteomedetougozaimasu'),
            phraseParts: [
              FuriText(text: '明', furigana: '？', emphasize: true),
              FuriText(text: 'けまして', emphasize: true),
              FuriText(text: 'おめでとうございます'),
            ],
            answer: 'あけまして'),
      ]),
  Kanji(
      translation: NA.t('多'),
      kanji: '多',
      onYomi: 'タ',
      kunYomi: 'おお(い), まさ(に), まさ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hontounihitogaooii'),
            phraseParts: [
              FuriText(text: '本当', furigana: 'ほんとう'),
              FuriText(text: 'に'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'おおい'),
        PhraseAnswer(
            translation: NA.t('karehatabunkonai'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '多', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: '来', furigana: 'こ'),
              FuriText(text: 'ない'),
            ],
            answer: 'たぶん'),
        PhraseAnswer(
            translation: NA.t('tashoujikangakakarimasu'),
            phraseParts: [
              FuriText(text: '多', furigana: '？', emphasize: true),
              FuriText(text: '少', furigana: 'しょう', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'がかかります'),
            ],
            answer: 'たしょう'),
      ]),
  Kanji(
      translation: NA.t('少'),
      kanji: '少',
      onYomi: 'ショウ',
      kunYomi: 'すく(ない), すこ(し)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukosidakechoudai'),
            phraseParts: [
              FuriText(text: '少', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: 'だけちょうだい'),
            ],
            answer: 'すこし'),
        PhraseAnswer(
            translation: NA.t('shounenmangagaarimasuka'),
            phraseParts: [
              FuriText(text: '少', furigana: '？', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: 'マンガ', furigana: 'manga'),
              FuriText(text: 'がありますか？')
            ],
            answer: 'しょうねん'),
        PhraseAnswer(
            translation: NA.t('arukedosukunaiyo'),
            phraseParts: [
              FuriText(text: 'あるけど'),
              FuriText(text: '少', furigana: '？', emphasize: true),
              FuriText(text: 'ない', emphasize: true),
              FuriText(text: 'よ'),
            ],
            answer: 'すくない'),
      ]),
  Kanji(
      translation: NA.t('色'),
      kanji: '色',
      onYomi: 'ショク',
      kunYomi: 'いろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('itibansukinairohanani'),
            phraseParts: [
              FuriText(text: '一番', furigana: 'いちばん'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '色', furigana: '？', emphasize: true),
              FuriText(text: 'はなに？'),
            ],
            answer: 'いろ'),
        PhraseAnswer(
            translation: NA.t('naniironishimasuka'),
            phraseParts: [
              FuriText(text: '何', furigana: 'なに', emphasize: true),
              FuriText(text: '色', furigana: '？', emphasize: true),
              FuriText(text: 'にしますか？'),
            ],
            answer: 'なにいろ'),
        PhraseAnswer(
            translation: NA.t('yamanokeshikigakireidesu'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'の'),
              FuriText(text: '景', furigana: 'け', emphasize: true),
              FuriText(text: '色', furigana: '？', emphasize: true),
              FuriText(text: 'がきれいです'),
            ],
            answer: 'けしき'),
      ]),
  Kanji(
      translation: NA.t('黒'),
      kanji: '黒',
      onYomi: 'コク',
      kunYomi: 'くろ, くろ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bokunotshatuhakuroi'),
            phraseParts: [
              FuriText(text: '僕', furigana: 'ぼく'),
              FuriText(text: 'の'),
              FuriText(text: 'Tシャツ', furigana: 'T-shirt'),
              FuriText(text: 'は'),
              FuriText(text: '黒', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'くろい'),
        PhraseAnswer(
            translation: NA.t('obamadaitouryouhakokujindesu'),
            phraseParts: [
              FuriText(text: 'オバマ', furigana: 'Obama'),
              FuriText(text: '大統領', furigana: 'だいとうりょう'),
              FuriText(text: 'は'),
              FuriText(text: '黒', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'こくじん'),
        PhraseAnswer(
            translation: NA.t('kokubanwokeshitekudasai'),
            phraseParts: [
              FuriText(text: '黒', furigana: '？', emphasize: true),
              FuriText(text: '板', furigana: 'ばん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '消', furigana: 'け'),
              FuriText(text: 'してください'),
            ],
            answer: 'こくばん'),
      ]),
  Kanji(
      translation: NA.t('赤'),
      kanji: '赤',
      onYomi: 'セキ, シャク',
      kunYomi: 'あか(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('megaakaiyo'),
            phraseParts: [
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'が'),
              FuriText(text: '赤', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'よ'),
            ],
            answer: 'あかい'),
        PhraseAnswer(
            translation: NA.t('akachangachiisai'),
            phraseParts: [
              FuriText(text: '赤', furigana: '？', emphasize: true),
              FuriText(text: 'ちゃん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '小', furigana: 'ちい'),
              FuriText(text: 'さい'),
            ],
            answer: 'あかちゃん'),
        PhraseAnswer(
            translation: NA.t('kiirogasuki'),
            phraseParts: [
              FuriText(text: '赤', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'がすき？'),
            ],
            answer: 'あかいろ'),
      ]),
  Kanji(
      translation: NA.t('青'),
      kanji: '青',
      onYomi: 'セイ, ショウ',
      kunYomi: 'あお, あお, あお(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('umihasugokuaoiyone'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'はすごく'),
              FuriText(text: '青', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'よね？'),
            ],
            answer: 'あおい'),
        PhraseAnswer(
            translation: NA.t('seinshunkitohanisaimadedesuka'),
            phraseParts: [
              FuriText(text: '青', furigana: '？', emphasize: true),
              FuriText(text: '春期', furigana: 'しゅんき', emphasize: true),
              FuriText(text: 'とは'),
              FuriText(text: '何歳', furigana: 'なんさい'),
              FuriText(text: 'までですか？'),
            ],
            answer: 'せいしゅんき'),
        PhraseAnswer(
            translation: NA.t('aoshingoudewatarimashou'),
            phraseParts: [
              FuriText(text: '青', furigana: '？', emphasize: true),
              FuriText(text: '信', furigana: 'しん', emphasize: true),
              FuriText(text: '号', furigana: 'ごう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'りましょう'),
            ],
            answer: 'あおしんごう'),
      ]),
  Kanji(
      translation: NA.t('茶'),
      kanji: '茶',
      onYomi: 'チャ, サ',
      kunYomi: 'ちゃ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ochawomaiasanomimasu'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '茶', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'みます'),
            ],
            answer: 'おちゃ'),
        PhraseAnswer(
            translation: NA.t('chairoiiegaii'),
            phraseParts: [
              FuriText(text: '茶', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'がいい'),
            ],
            answer: 'ちゃいろい'),
        PhraseAnswer(
            translation: NA.t('kissatendetomodachitohanasu'),
            phraseParts: [
              FuriText(text: '喫', furigana: 'きっ', emphasize: true),
              FuriText(text: '茶', furigana: '？', emphasize: true),
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'と'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'きっさてん'),
      ]),
  Kanji(
      translation: NA.t('飲'),
      kanji: '飲',
      onYomi: 'イン',
      kunYomi: 'の(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nomimotokaimashita'),
            phraseParts: [
              FuriText(text: '飲', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'いました'),
            ],
            answer: 'のみもの'),
        PhraseAnswer(
            translation: NA.t('nominikou'),
            phraseParts: [
              FuriText(text: '飲', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'のみ'),
        PhraseAnswer(
            translation: NA.t('kannaihainshokukinshidesu'),
            phraseParts: [
              FuriText(text: '館内', furigana: 'かんない'),
              FuriText(text: 'は'),
              FuriText(text: '飲', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: '禁止', furigana: 'きんし'),
              FuriText(text: 'です'),
            ],
            answer: 'いんしょく'),
      ]),
  Kanji(
      translation: NA.t('買'),
      kanji: '買',
      onYomi: 'バイ',
      kunYomi: 'かう, かい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaimonogasuki'),
            phraseParts: [
              FuriText(text: '買', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'がすき？')
            ],
            answer: 'かいもの'),
        PhraseAnswer(
            translation: NA.t('naniwokauno'),
            phraseParts: [
              FuriText(text: '何', furigana: 'なに'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
              FuriText(text: 'の？'),
            ],
            answer: 'かう'),
        PhraseAnswer(
            translation: NA.t('panwokattekaeru'),
            phraseParts: [
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: '帰', furigana: 'かえ'),
              FuriText(text: 'る'),
            ],
            answer: 'かって'),
      ]),
  Kanji(
      translation: NA.t('立'),
      kanji: '立',
      onYomi: 'リツ, リュウ',
      kunYomi: 'た(つ), たつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokonitattekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '立', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'たって'),
        PhraseAnswer(
            translation: NA.t('kokuritsudaigaku'),
            phraseParts: [
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: '立', furigana: '？', emphasize: true),
              FuriText(text: '大学', furigana: 'だいがく'),
            ],
            answer: 'こくりつ'),
        PhraseAnswer(
            translation: NA.t('rippanaiedesune'),
            phraseParts: [
              FuriText(text: '立', furigana: '？', emphasize: true),
              FuriText(text: '派', furigana: 'ぱ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'ですね'),
            ],
            answer: 'りっぱ'),
      ]),
  Kanji(
      translation: NA.t('帰'),
      kanji: '帰',
      onYomi: 'キ',
      kunYomi: 'かえ, がえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('okaerinasai'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '帰', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'なさい'),
            ],
            answer: 'おかえり'),
        PhraseAnswer(
            translation: NA.t('oneesanhakikokushimashita'),
            phraseParts: [
              FuriText(text: 'おねえさんは'),
              FuriText(text: '帰', furigana: '？', emphasize: true),
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'きこく'),
        PhraseAnswer(
            translation: NA.t('tadanohigaeriryokoudattayo'),
            phraseParts: [
              FuriText(text: 'ただの'),
              FuriText(text: '日', furigana: 'ひ', emphasize: true),
              FuriText(text: '帰', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'だったよ'),
            ],
            answer: 'ひがえり'),
      ]),
  Kanji(
      translation: NA.t('開'),
      kanji: '開',
      onYomi: 'カイ',
      kunYomi: 'あ(く), あ(ける), ひら(く), ひら(ける), さか(る), さか(ん)',
      phraseAnswers: [
        PhraseAnswer(phraseParts: [
          FuriText(text: '目', furigana: 'め'),
          FuriText(text: 'を'),
          FuriText(text: '開', furigana: '？', emphasize: true),
          FuriText(text: 'けて', emphasize: true),
        ], answer: 'あけて', translation: NA.t('mewoakete')),
        PhraseAnswer(
            translation: NA.t('nanjiniaku'),
            phraseParts: [
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'に'),
              FuriText(text: '開', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '？'),
            ],
            answer: 'あく'),
        PhraseAnswer(
            translation: NA.t('menuwohiraite'),
            phraseParts: [
              FuriText(text: 'メニューを'),
              FuriText(text: '開', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
            ],
            answer: 'ひらいて'),
      ]),
  Kanji(
      translation: NA.t('田'),
      kanji: '田',
      onYomi: 'デン',
      kunYomi: 'た、いなか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yamadasan'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま', emphasize: true),
              FuriText(text: '田', furigana: '？', emphasize: true),
              FuriText(text: 'さん'),
            ],
            answer: 'やまだ'),
        PhraseAnswer(
            translation: NA.t('inakanisunderu'),
            phraseParts: [
              FuriText(text: '田舎', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'いなか'),
        PhraseAnswer(
            translation: NA.t('naritakuukou'),
            phraseParts: [
              FuriText(text: '成', furigana: 'なり', emphasize: true),
              FuriText(text: '田', furigana: '？', emphasize: true),
              FuriText(text: '空港', furigana: 'くうこう'),
            ],
            answer: 'なりた'),
      ]),
  Kanji(
      translation: NA.t('無'),
      kanji: '無',
      onYomi: 'ム, ブ',
      kunYomi: 'な(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('murishinaidene'),
            phraseParts: [
              FuriText(text: '無', furigana: '？', emphasize: true),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: 'しないでね'),
            ],
            answer: 'むり'),
        PhraseAnswer(
            translation: NA.t('konomizuhamuryoudesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'は'),
              FuriText(text: '無', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'むりょう'),
        PhraseAnswer(
            translation: NA.t('bujinitsukimashita'),
            phraseParts: [
              FuriText(text: '無', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '着', furigana: 'つ'),
              FuriText(text: 'きました'),
            ],
            answer: 'ぶじ'),
        PhraseAnswer(
            translation: NA.t('jikanganai'),
            phraseParts: [
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'が'),
              FuriText(text: '無', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'ない'),
      ]),
];
