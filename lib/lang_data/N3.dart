import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/kanji.dart';

List<Kanji> kanjiN3Bank = [
  Kanji(
      translation: NA.t('市'),
      kanji: '市',
      onYomi: 'シ',
      kunYomi: 'いち',
      phraseAnswers: [
        PhraseAnswer(
          // 市内に住んでいます
          translation: NA.t('shinainijundemasu'),
          phraseParts: [
            FuriText(text: '市', furigana: '？', emphasize: true),
            FuriText(text: '内', furigana: 'ない', emphasize: true),
            FuriText(text: 'に'),
            FuriText(text: '住', furigana: 'す'),
            FuriText(text: 'んでいます'),
          ],
          answer: 'しない',
        ),
        PhraseAnswer(
          // いなかより市のほうが好きです
          translation: NA.t('inakayorishinohougasukidesu'),
          phraseParts: [
            FuriText(text: 'いなかより'),
            FuriText(text: '都', furigana: 'と', emphasize: true),
            FuriText(text: '市', furigana: '？', emphasize: true),
            FuriText(text: 'の'),
            FuriText(text: 'ほうが'),
            FuriText(text: '好', furigana: 'す'),
            FuriText(text: 'き'),
            FuriText(text: 'です'),
          ],
          answer: 'とし',
        ),
        PhraseAnswer(
          // 市場で買い物をします
          translation: NA.t('ichibadekaimonowoshimasu'),
          phraseParts: [
            FuriText(text: '市', furigana: '？', emphasize: true),
            FuriText(text: '場', furigana: 'ば', emphasize: true),
            FuriText(text: 'で'),
            FuriText(text: '買', furigana: 'か'),
            FuriText(text: 'い'),
            FuriText(text: '物', furigana: 'もの'),
            FuriText(text: 'を'),
            FuriText(text: 'します'),
          ],
          answer: 'いちば',
        ),
      ]),
  Kanji(
      translation: NA.t('石'),
      kanji: '石',
      onYomi: 'セキ、シャク、コク',
      kunYomi: 'いし',
      phraseAnswers: [
        PhraseAnswer(
          // 彼は石を投げた
          translation: NA.t('karehaishiotageta'),
          phraseParts: [
            FuriText(text: '彼', furigana: 'かれ'),
            FuriText(text: 'は'),
            FuriText(text: '石', furigana: '？', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '投', furigana: 'な'),
            FuriText(text: 'げた'),
          ],
          answer: 'いし',
        ),
        PhraseAnswer(
          // 石油は悪いですか？
          translation: NA.t('sekiyuhawaruidesuka'),
          phraseParts: [
            FuriText(text: '石', furigana: '？', emphasize: true),
            FuriText(text: '油', furigana: 'ゆ', emphasize: true),
            FuriText(text: 'は'),
            FuriText(text: '悪', furigana: 'わる'),
            FuriText(text: 'い'),
            FuriText(text: 'です'),
            FuriText(text: 'か？'),
          ],
          answer: 'せきゆ',
        ),
        PhraseAnswer(
            translation: NA.t('sekkendetewoarau'),
            phraseParts: [
              FuriText(text: '石', furigana: '？', emphasize: true),
              FuriText(text: 'けん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '手', furigana: 'て'),
              FuriText(text: 'を'),
              FuriText(text: '洗', furigana: 'あら'),
              FuriText(text: 'う'),
            ],
            answer: 'せっけん'),
        PhraseAnswer(
            translation: NA.t('jishakudememowoharu'),
            phraseParts: [
              FuriText(text: '磁', furigana: 'じ', emphasize: true),
              FuriText(text: '石', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'メモ', furigana: 'memo'),
              FuriText(text: 'を'),
              FuriText(text: '貼', furigana: 'は'),
              FuriText(text: 'る'),
            ],
            answer: 'じしゃく'),
      ]),
  Kanji(
      translation: NA.t('耳'),
      kanji: '耳',
      onYomi: 'ジ',
      kunYomi: 'みみ',
      phraseAnswers: [
        PhraseAnswer(
          // 耳が痛い
          translation: NA.t('mimigaitai'),
          phraseParts: [
            FuriText(text: '耳', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '痛', furigana: 'いた'),
            FuriText(text: 'い'),
          ],
          answer: 'みみ',
        ),
        PhraseAnswer(
            translation: NA.t('miminarigasuru'),
            phraseParts: [
              FuriText(text: '耳', furigana: '？', emphasize: true),
              FuriText(text: '鳴', furigana: 'な', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'がする'),
            ],
            answer: 'みみなり'),
        PhraseAnswer(
            translation: NA.t('jibikaniiku'),
            phraseParts: [
              FuriText(text: '耳', furigana: '？', emphasize: true),
              FuriText(text: '鼻', furigana: 'び', emphasize: true),
              FuriText(text: '科', furigana: 'か', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'じびか'),
      ]),
  Kanji(
      translation: NA.t('調'),
      kanji: '調',
      onYomi: 'チョウ',
      kunYomi: 'しらべる, ととのう',
      phraseAnswers: [
        PhraseAnswer(
          // いくらか調べてくれる？
          translation: NA.t('ikurakashirabetekureru'),
          phraseParts: [
            FuriText(text: 'いくらか'),
            FuriText(text: '調', furigana: '？', emphasize: true),
            FuriText(text: 'べて', emphasize: true),
            FuriText(text: 'くれる？'),
          ],
          answer: 'しらべて',
        ),
        PhraseAnswer(
          // 調子が悪い
          translation: NA.t('choushigawarui'),
          phraseParts: [
            FuriText(text: '調', furigana: '？', emphasize: true),
            FuriText(text: '子', furigana: 'し', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '悪', furigana: 'わる'),
            FuriText(text: 'い'),
          ],
          answer: 'ちょうし',
        ),
        PhraseAnswer(
          // 警察は調査しています
          translation: NA.t('keisatsuhachousashiteimasu'),
          phraseParts: [
            FuriText(text: '警察', furigana: 'けいさつ'),
            FuriText(text: 'は'),
            FuriText(text: '調', furigana: '？', emphasize: true),
            FuriText(text: '査', furigana: 'さ', emphasize: true),
            FuriText(text: 'しています'),
          ],
          answer: 'ちょうさ',
        )
      ]),
  Kanji(
      translation: NA.t('具'),
      kanji: '具',
      onYomi: 'グ',
      kunYomi: 'そなえる',
      phraseAnswers: [
        PhraseAnswer(
          // 家具を買いました
          translation: NA.t('kaguwokaimashita'),
          phraseParts: [
            FuriText(text: '家', furigana: 'か', emphasize: true),
            FuriText(text: '具', furigana: '？', emphasize: true),
            FuriText(text: 'を'),
            FuriText(text: '買', furigana: 'か'),
            FuriText(text: 'いました'),
          ],
          answer: 'かぐ',
        ),
        PhraseAnswer(
          // 具体的な日本語を教えてください
          translation: NA.t('gutaitekinanihongowooshietekudasai'),
          phraseParts: [
            FuriText(text: '具', furigana: '？', emphasize: true),
            FuriText(text: '体的', furigana: 'たいてき', emphasize: true),
            FuriText(text: 'な'),
            FuriText(text: '日本語', furigana: 'にほんご'),
            FuriText(text: 'を'),
            FuriText(text: '教', furigana: 'おし'),
            FuriText(text: 'えてください'),
          ],
          answer: 'ぐたいてき',
        ),
        PhraseAnswer(
            translation: NA.t('douguwokatazukeru'),
            phraseParts: [
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: '具', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '片付', furigana: 'かたづ'),
              FuriText(text: 'ける'),
            ],
            answer: 'どうぐ'),
      ]),
  Kanji(
      translation: NA.t('寒'),
      kanji: '寒',
      onYomi: 'カン',
      kunYomi: 'さむ(い), さむ(がる)',
      phraseAnswers: [
        PhraseAnswer(
            // アラスカは寒いですね
            translation: NA.t('arusakahasamuidesune'),
            phraseParts: [
              FuriText(text: 'アラスカ', furigana: 'Alaska'),
              FuriText(text: 'は'),
              FuriText(text: '寒', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'さむい'),
        PhraseAnswer(
            // その人は寒がりです
            translation: NA.t('sonohitohasamugaridesu'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'は'),
              FuriText(text: '寒', furigana: '？', emphasize: true),
              FuriText(text: 'がり', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'さむがり'),
        PhraseAnswer(
            translation: NA.t('kanpagakiteiru'),
            phraseParts: [
              FuriText(text: '寒', furigana: '？', emphasize: true),
              FuriText(text: '波', furigana: 'ぱ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ている'),
            ],
            answer: 'かんぱ'),
      ]),
  Kanji(
      translation: NA.t('暗'),
      kanji: '暗',
      onYomi: 'アン',
      kunYomi: 'くら(い)',
      phraseAnswers: [
        PhraseAnswer(
            // 部屋は暗いね
            translation: NA.t('heyahekuraine'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'は'),
              FuriText(text: '暗', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ね'),
            ],
            answer: 'くらい'),
        PhraseAnswer(
            // 暗記が苦手です
            translation: NA.t('ankiganigatedesu'),
            phraseParts: [
              FuriText(text: '暗', furigana: '？', emphasize: true),
              FuriText(text: '記', furigana: 'き', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '苦手', furigana: 'にがて'),
              FuriText(text: 'です'),
            ],
            answer: 'あんき'),
        PhraseAnswer(
            translation: NA.t('makkuradenanimomienai'),
            phraseParts: [
              FuriText(text: '真', furigana: 'ま', emphasize: true),
              FuriText(text: 'っ', emphasize: true),
              FuriText(text: '暗', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '何', furigana: 'なに'),
              FuriText(text: 'も'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'えない'),
            ],
            answer: 'まっくら'),
        PhraseAnswer(
            translation: NA.t('anshoubangouwonyuuryokushitekudasai'),
            phraseParts: [
              FuriText(text: '暗', furigana: '？', emphasize: true),
              FuriText(text: '証', furigana: 'しょう', emphasize: true),
              FuriText(text: '番', furigana: 'ばん', emphasize: true),
              FuriText(text: '号', furigana: 'ごう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '入力', furigana: 'にゅうりょく'),
              FuriText(text: 'してください'),
            ],
            answer: 'あんしょうばんごう'),
      ]),
  Kanji(
      translation: NA.t('忙'),
      kanji: '忙',
      onYomi: 'ボウ',
      kunYomi: 'いそが(しい)',
      phraseAnswers: [
        PhraseAnswer(
            // 今日はちょっと忙しい
            translation: NA.t('kyouhachottoisogashii'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: 'ちょっと'),
              FuriText(text: '忙', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'いそがしい'),
        PhraseAnswer(
            // ご多忙の中
            translation: NA.t('gotabounonaka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '多', furigana: 'た', emphasize: true),
              FuriText(text: '忙', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
            ],
            answer: 'たぼう'),
        PhraseAnswer(
            translation: NA.t('isogashikutetaberujikanganai'),
            phraseParts: [
              FuriText(text: '忙', furigana: '？', emphasize: true),
              FuriText(text: 'しくて', emphasize: true),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'がない'),
            ],
            answer: 'いそがしくて'),
      ]),
  Kanji(
      translation: NA.t('静'),
      kanji: '静',
      onYomi: 'セイ, ジョウ',
      kunYomi: 'しず, しず(か), しず(まる), しず(める)',
      phraseAnswers: [
        PhraseAnswer(
            // 静かな所が好きです
            translation: NA.t('shizukanatokorogasukidesu'),
            phraseParts: [
              FuriText(text: '静', furigana: '？', emphasize: true),
              FuriText(text: 'か', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '所', furigana: 'ところ'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'しずか'),
        PhraseAnswer(
            // 静電気は危険ですか？
            translation: NA.t('seidenkihakikendesuka'),
            phraseParts: [
              FuriText(text: '静', furigana: '？', emphasize: true),
              FuriText(text: '電気', furigana: 'でんき', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '危険', furigana: 'きけん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'せいでんき'),
        PhraseAnswer(
            translation: NA.t('reiseinikangaetekudasai'),
            phraseParts: [
              FuriText(text: '冷', furigana: 'れい', emphasize: true),
              FuriText(text: '静', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'えてください'),
            ],
            answer: 'れいせい'),
      ]),
  Kanji(
      translation: NA.t('難'),
      kanji: '難',
      onYomi: 'ナン',
      kunYomi: 'むずか(しい), (あり)が(とう)',
      phraseAnswers: [
        PhraseAnswer(
            // 宿題は難しすぎる
            translation: NA.t('shukudaihamuzukashiisugiru'),
            phraseParts: [
              FuriText(text: '宿題', furigana: 'しゅくだい'),
              FuriText(text: 'は'),
              FuriText(text: '難', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: 'すぎる'),
            ],
            answer: 'むずかしい'),
        PhraseAnswer(
            // 来てくれて有り難う
            translation: NA.t('kitekuretearigatou'),
            phraseParts: [
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'て'),
              FuriText(text: 'くれて'),
              FuriText(text: '有', furigana: 'あ', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '難', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true)
            ],
            answer: 'ありがとう'),
        PhraseAnswer(
            translation: NA.t('hinanbashowokakuninsuru'),
            phraseParts: [
              FuriText(text: '避', furigana: 'ひ', emphasize: true),
              FuriText(text: '難', furigana: '？', emphasize: true),
              FuriText(text: '場', furigana: 'ば', emphasize: true),
              FuriText(text: '所', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'ひなんばしょ'),
      ]),
  Kanji(
      translation: NA.t('好'),
      kanji: '好',
      onYomi: 'コウ',
      kunYomi: 'この(む), す(く), す(き)',
      phraseAnswers: [
        PhraseAnswer(
            // お好み焼き食べたことある？
            translation: NA.t('kokonimiyakitabekotoaru'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '好', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べたことある？'),
            ],
            answer: 'おこのみやき'),
        PhraseAnswer(
            // これ大好き
            translation: NA.t('koredaisuki'),
            phraseParts: [
              FuriText(text: 'これ'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '好', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
            ],
            answer: 'だいすき'),
        PhraseAnswer(
            // おすしは大好物です
            translation: NA.t('osushihadaikoubutsudesu'),
            phraseParts: [
              FuriText(text: 'おすしは'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '好', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'だいこうぶつ'),
      ]),
  Kanji(
      translation: NA.t('座'),
      kanji: '座',
      onYomi: 'ザ',
      kunYomi: 'すわ(る)',
      phraseAnswers: [
        PhraseAnswer(
            // ここに座って
            translation: NA.t('kokonisuwatte'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '座', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
            ],
            answer: 'すわって'),
        PhraseAnswer(
            // 新幹線の座席
            translation: NA.t('shinkansennozaseki'),
            phraseParts: [
              FuriText(text: '新幹線', furigana: 'しんかんせん'),
              FuriText(text: 'の'),
              FuriText(text: '座', furigana: '？', emphasize: true),
              FuriText(text: '席', furigana: 'せき', emphasize: true)
            ],
            answer: 'ざせき'),
        PhraseAnswer(
            // 銀行口座がありません
            translation: NA.t('ginkoukouzagaarimasen'),
            phraseParts: [
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: '口', furigana: 'こう', emphasize: true),
              FuriText(text: '座', furigana: '？', emphasize: true),
              FuriText(text: 'がありません'),
            ],
            answer: 'こうざ'),
      ]),
  Kanji(
      translation: NA.t('閉'),
      kanji: '閉',
      onYomi: 'ヘイ',
      kunYomi: 'と(じる), と(ざす), し(める), し(まる)',
      phraseAnswers: [
        PhraseAnswer(
            // お店が閉まる
            translation: NA.t('omisegashimaru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'が', furigana: ''),
              FuriText(text: '閉', furigana: '？', emphasize: true),
              FuriText(text: 'まる', emphasize: true),
            ],
            answer: 'しまる'),
        PhraseAnswer(
            // 目を閉じて
            translation: NA.t('mewotojiru'),
            phraseParts: [
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'を'),
              FuriText(text: '閉', furigana: '？', emphasize: true),
              FuriText(text: 'じて', emphasize: true),
            ],
            answer: 'とじて'),
        PhraseAnswer(
            // お店が閉店しました
            translation: NA.t('omisegahaitenshimashita'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'が'),
              FuriText(text: '閉', furigana: '？', emphasize: true),
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'へいてん'),
      ]),
  Kanji(
      translation: NA.t('的'),
      kanji: '的',
      onYomi: 'テキ',
      kunYomi: 'まと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mokutekihanandesuka'),
            phraseParts: [
              FuriText(text: '目', furigana: 'もく', emphasize: true),
              FuriText(text: '的', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'もくてき'),
        PhraseAnswer(
            translation: NA.t('mottogutaitekinisetsumeishitekudasai'),
            phraseParts: [
              FuriText(text: 'もっと'),
              FuriText(text: '具', furigana: 'ぐ', emphasize: true),
              FuriText(text: '体', furigana: 'たい', emphasize: true),
              FuriText(text: '的', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'してください'),
            ],
            answer: 'ぐたいてきに'),
        PhraseAnswer(
            translation: NA.t('yagamatoniatatta'),
            phraseParts: [
              FuriText(text: '矢', furigana: 'や'),
              FuriText(text: 'が'),
              FuriText(text: '的', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '当', furigana: 'あ'),
              FuriText(text: 'たった'),
            ],
            answer: 'まと'),
      ]),
  Kanji(
      translation: NA.t('政'),
      kanji: '政',
      onYomi: 'セイ',
      kunYomi: 'まつりごと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('seijinikyoumigaaru'),
            phraseParts: [
              FuriText(text: '政', furigana: '？', emphasize: true),
              FuriText(text: '治', furigana: 'じ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '興味', furigana: 'きょうみ'),
              FuriText(text: 'がある'),
            ],
            answer: 'せいじ'),
        PhraseAnswer(
            translation: NA.t('seifugahappyoushita'),
            phraseParts: [
              FuriText(text: '政', furigana: '？', emphasize: true),
              FuriText(text: '府', furigana: 'ふ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '発表', furigana: 'はっぴょう'),
              FuriText(text: 'した'),
            ],
            answer: 'せいふ'),
        PhraseAnswer(
            translation: NA.t('atarashiiseisakugakimatta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '政', furigana: '？', emphasize: true),
              FuriText(text: '策', furigana: 'さく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'まった'),
            ],
            answer: 'せいさく'),
      ]),
  Kanji(
      translation: NA.t('議'),
      kanji: '議',
      onYomi: 'ギ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyounokaigihanagai'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'の'),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: '議', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
            ],
            answer: 'かいぎ'),
        PhraseAnswer(
            translation: NA.t('girongatsuzuiteiru'),
            phraseParts: [
              FuriText(text: '議', furigana: '？', emphasize: true),
              FuriText(text: '論', furigana: 'ろん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'いている'),
            ],
            answer: 'ぎろん'),
        PhraseAnswer(
            translation: NA.t('giinnierabareta'),
            phraseParts: [
              FuriText(text: '議', furigana: '？', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ばれた'),
            ],
            answer: 'ぎいん'),
      ]),
  Kanji(
      translation: NA.t('民'),
      kanji: '民',
      onYomi: 'ミン',
      kunYomi: 'たみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhakokuminnoshukujitsudesu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: '民', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '祝日', furigana: 'しゅくじつ'),
              FuriText(text: 'です'),
            ],
            answer: 'こくみん'),
        PhraseAnswer(
            translation: NA.t('shiminpuurudeoyogu'),
            phraseParts: [
              FuriText(text: '市', furigana: 'し', emphasize: true),
              FuriText(text: '民', furigana: '？', emphasize: true),
              FuriText(text: 'プール', furigana: 'pool'),
              FuriText(text: 'で'),
              FuriText(text: '泳', furigana: 'およ'),
              FuriText(text: 'ぐ'),
            ],
            answer: 'しみん'),
        PhraseAnswer(
            translation: NA.t('minshukunitomaru'),
            phraseParts: [
              FuriText(text: '民', furigana: '？', emphasize: true),
              FuriText(text: '宿', furigana: 'しゅく', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '泊', furigana: 'と'),
              FuriText(text: 'まる'),
            ],
            answer: 'みんしゅく'),
      ]),
  Kanji(
      translation: NA.t('連'),
      kanji: '連',
      onYomi: 'レン',
      kunYomi: 'つら(なる), つ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atoderenrakushitekudasai'),
            phraseParts: [
              FuriText(text: '後', furigana: 'あと'),
              FuriText(text: 'で'),
              FuriText(text: '連', furigana: '？', emphasize: true),
              FuriText(text: '絡', furigana: 'らく', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'れんらく'),
        PhraseAnswer(
            translation: NA.t('inuwosanponitsureteiku'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'を'),
              FuriText(text: '散歩', furigana: 'さんぽ'),
              FuriText(text: 'に'),
              FuriText(text: '連', furigana: '？', emphasize: true),
              FuriText(text: 'れて', emphasize: true),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'つれて'),
        PhraseAnswer(
            translation: NA.t('renkyuuhananiwoshimasuka'),
            phraseParts: [
              FuriText(text: '連', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なに'),
              FuriText(text: 'をしますか？'),
            ],
            answer: 'れんきゅう'),
      ]),
  Kanji(
      translation: NA.t('対'),
      kanji: '対',
      onYomi: 'タイ, ツイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihahantaidesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '反', furigana: 'はん', emphasize: true),
              FuriText(text: '対', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'はんたい'),
        PhraseAnswer(
            translation: NA.t('zettainiikitai'),
            phraseParts: [
              FuriText(text: '絶', furigana: 'ぜっ', emphasize: true),
              FuriText(text: '対', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'ぜったい'),
        PhraseAnswer(
            translation: NA.t('santaiichidekatta'),
            phraseParts: [
              FuriText(text: '三', furigana: 'さん'),
              FuriText(text: '対', furigana: '？', emphasize: true),
              FuriText(text: '一', furigana: 'いち'),
              FuriText(text: 'で'),
              FuriText(text: '勝', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'たい'),
      ]),
  Kanji(
      translation: NA.t('部'),
      kanji: '部',
      onYomi: 'ブ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('buchouhashutchouchuudesu'),
            phraseParts: [
              FuriText(text: '部', furigana: '？', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '出張中', furigana: 'しゅっちょうちゅう'),
              FuriText(text: 'です'),
            ],
            answer: 'ぶちょう'),
        PhraseAnswer(
            translation: NA.t('zenbutabeta'),
            phraseParts: [
              FuriText(text: '全', furigana: 'ぜん', emphasize: true),
              FuriText(text: '部', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べた'),
            ],
            answer: 'ぜんぶ'),
        PhraseAnswer(
            translation: NA.t('bukatsudetsukareta'),
            phraseParts: [
              FuriText(text: '部', furigana: '？', emphasize: true),
              FuriText(text: '活', furigana: 'かつ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '疲', furigana: 'つか'),
              FuriText(text: 'れた'),
            ],
            answer: 'ぶかつ'),
      ]),
  Kanji(
      translation: NA.t('合'),
      kanji: '合',
      onYomi: 'ゴウ, ガッ, カッ',
      kunYomi: 'あ(う), あい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saizugaawanai'),
            phraseParts: [
              FuriText(text: 'サイズ', furigana: 'size'),
              FuriText(text: 'が'),
              FuriText(text: '合', furigana: '？', emphasize: true),
              FuriText(text: 'わない', emphasize: true),
            ],
            answer: 'あわない'),
        PhraseAnswer(
            translation: NA.t('goukakuomedetou'),
            phraseParts: [
              FuriText(text: '合', furigana: '？', emphasize: true),
              FuriText(text: '格', furigana: 'かく', emphasize: true),
              FuriText(text: 'おめでとう！'),
            ],
            answer: 'ごうかく'),
        PhraseAnswer(
            translation: NA.t('machiawasehananji'),
            phraseParts: [
              FuriText(text: '待', furigana: 'ま', emphasize: true),
              FuriText(text: 'ち', emphasize: true),
              FuriText(text: '合', furigana: '？', emphasize: true),
              FuriText(text: 'わせ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: '？'),
            ],
            answer: 'まちあわせ'),
      ]),
  Kanji(
      translation: NA.t('内'),
      kanji: '内',
      onYomi: 'ナイ',
      kunYomi: 'うち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokunairyokougasukidesu'),
            phraseParts: [
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: '内', furigana: '？', emphasize: true),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'こくない'),
        PhraseAnswer(
            translation: NA.t('isshuukaninainikaeshitekudasai'),
            phraseParts: [
              FuriText(text: '一週間', furigana: 'いっしゅうかん'),
              FuriText(text: '以', furigana: 'い', emphasize: true),
              FuriText(text: '内', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '返', furigana: 'かえ'),
              FuriText(text: 'してください'),
            ],
            answer: 'いない'),
        PhraseAnswer(
            translation: NA.t('onihasotofukuhauchi'),
            phraseParts: [
              FuriText(text: '鬼', furigana: 'おに'),
              FuriText(text: 'は'),
              FuriText(text: '外', furigana: 'そと'),
              FuriText(text: '、'),
              FuriText(text: '福', furigana: 'ふく'),
              FuriText(text: 'は'),
              FuriText(text: '内', furigana: '？', emphasize: true),
              FuriText(text: '！'),
            ],
            answer: 'うち'),
      ]),
  Kanji(
      translation: NA.t('相'),
      kanji: '相',
      onYomi: 'ソウ, ショウ',
      kunYomi: 'あい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('soudangaarimasu'),
            phraseParts: [
              FuriText(text: '相', furigana: '？', emphasize: true),
              FuriText(text: '談', furigana: 'だん', emphasize: true),
              FuriText(text: 'があります'),
            ],
            answer: 'そうだん'),
        PhraseAnswer(
            translation: NA.t('aitehadaredesuka'),
            phraseParts: [
              FuriText(text: '相', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'あいて'),
        PhraseAnswer(
            translation: NA.t('atarashiishushougakimatta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '首', furigana: 'しゅ', emphasize: true),
              FuriText(text: '相', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'まった'),
            ],
            answer: 'しゅしょう'),
      ]),
  Kanji(
      translation: NA.t('定'),
      kanji: '定',
      onYomi: 'テイ, ジョウ',
      kunYomi: 'さだ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yoteiwokakuninsuru'),
            phraseParts: [
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '定', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'よてい'),
        PhraseAnswer(
            translation: NA.t('teikyuubihasuiyoubidesu'),
            phraseParts: [
              FuriText(text: '定', furigana: '？', emphasize: true),
              FuriText(text: '休', furigana: 'きゅう', emphasize: true),
              FuriText(text: '日', furigana: 'び', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '水曜日', furigana: 'すいようび'),
              FuriText(text: 'です'),
            ],
            answer: 'ていきゅうび'),
        PhraseAnswer(
            translation: NA.t('jougidesenwohiku'),
            phraseParts: [
              FuriText(text: '定', furigana: '？', emphasize: true),
              FuriText(text: '規', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '線', furigana: 'せん'),
              FuriText(text: 'を'),
              FuriText(text: '引', furigana: 'ひ'),
              FuriText(text: 'く'),
            ],
            answer: 'じょうぎ'),
      ]),
  Kanji(
      translation: NA.t('回'),
      kanji: '回',
      onYomi: 'カイ',
      kunYomi: 'まわ(る), まわ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ichinichinisankainomu'),
            phraseParts: [
              FuriText(text: '一日', furigana: 'いちにち'),
              FuriText(text: 'に'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '回', furigana: '？', emphasize: true),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'さんかい'),
        PhraseAnswer(
            translation: NA.t('megamawaru'),
            phraseParts: [
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'が'),
              FuriText(text: '回', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'まわる'),
        PhraseAnswer(
            translation: NA.t('konkaihawatashigaharaimasu'),
            phraseParts: [
              FuriText(text: '今', furigana: 'こん', emphasize: true),
              FuriText(text: '回', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'が'),
              FuriText(text: '払', furigana: 'はら'),
              FuriText(text: 'います'),
            ],
            answer: 'こんかい'),
      ]),
  Kanji(
      translation: NA.t('選'),
      kanji: '選',
      onYomi: 'セン',
      kunYomi: 'えら(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukinairowoerabu'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '色', furigana: 'いろ'),
              FuriText(text: 'を'),
              FuriText(text: '選', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'えらぶ'),
        PhraseAnswer(
            translation: NA.t('sakkaasenshuninaritai'),
            phraseParts: [
              FuriText(text: 'サッカー', furigana: 'soccer'),
              FuriText(text: '選', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'しゅ', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'せんしゅ'),
        PhraseAnswer(
            translation: NA.t('senkyoniiku'),
            phraseParts: [
              FuriText(text: '選', furigana: '？', emphasize: true),
              FuriText(text: '挙', furigana: 'きょ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'せんきょ'),
      ]),
  Kanji(
      translation: NA.t('米'),
      kanji: '米',
      onYomi: 'ベイ, マイ',
      kunYomi: 'こめ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('okomewokau'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '米', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'こめ'),
        PhraseAnswer(
            translation: NA.t('shinmaihaoishii'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '米', furigana: '？', emphasize: true),
              FuriText(text: 'はおいしい'),
            ],
            answer: 'しんまい'),
        PhraseAnswer(
            translation: NA.t('nichibeikankeinohonwoyomu'),
            phraseParts: [
              FuriText(text: '日', furigana: 'にち', emphasize: true),
              FuriText(text: '米', furigana: '？', emphasize: true),
              FuriText(text: '関係', furigana: 'かんけい'),
              FuriText(text: 'の'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'にちべい'),
      ]),
  Kanji(
      translation: NA.t('実'),
      kanji: '実',
      onYomi: 'ジツ',
      kunYomi: 'み, みの(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jitsuhahanashigaarimasu'),
            phraseParts: [
              FuriText(text: '実', furigana: '？', emphasize: true),
              FuriText(text: 'は', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '話', furigana: 'はなし'),
              FuriText(text: 'があります'),
            ],
            answer: 'じつは'),
        PhraseAnswer(
            translation: NA.t('kinomiwohirou'),
            phraseParts: [
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'の'),
              FuriText(text: '実', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '拾', furigana: 'ひろ'),
              FuriText(text: 'う'),
            ],
            answer: 'み'),
        PhraseAnswer(
            translation: NA.t('sorehajijitsudesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '実', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'じじつ'),
      ]),
  Kanji(
      translation: NA.t('関'),
      kanji: '関',
      onYomi: 'カン',
      kunYomi: 'せき, かか(わる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashinihakankeinai'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'には'),
              FuriText(text: '関', furigana: '？', emphasize: true),
              FuriText(text: '係', furigana: 'けい', emphasize: true),
              FuriText(text: 'ない'),
            ],
            answer: 'かんけい'),
        PhraseAnswer(
            translation: NA.t('genkandekutsuwonugu'),
            phraseParts: [
              FuriText(text: '玄', furigana: 'げん', emphasize: true),
              FuriText(text: '関', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'を'),
              FuriText(text: '脱', furigana: 'ぬ'),
              FuriText(text: 'ぐ'),
            ],
            answer: 'げんかん'),
        PhraseAnswer(
            translation: NA.t('kantounihikkosu'),
            phraseParts: [
              FuriText(text: '関', furigana: '？', emphasize: true),
              FuriText(text: '東', furigana: 'とう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '引', furigana: 'ひ'),
              FuriText(text: 'っ'),
              FuriText(text: '越', furigana: 'こ'),
              FuriText(text: 'す'),
            ],
            answer: 'かんとう'),
      ]),
  Kanji(
      translation: NA.t('決'),
      kanji: '決',
      onYomi: 'ケツ',
      kunYomi: 'き(める), き(まる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('madakimeteimasen'),
            phraseParts: [
              FuriText(text: 'まだ'),
              FuriText(text: '決', furigana: '？', emphasize: true),
              FuriText(text: 'めて', emphasize: true),
              FuriText(text: 'いません'),
            ],
            answer: 'きめて'),
        PhraseAnswer(
            translation: NA.t('nitteigakimatta'),
            phraseParts: [
              FuriText(text: '日程', furigana: 'にってい'),
              FuriText(text: 'が'),
              FuriText(text: '決', furigana: '？', emphasize: true),
              FuriText(text: 'まった', emphasize: true),
            ],
            answer: 'きまった'),
        PhraseAnswer(
            translation: NA.t('kesshounisusumu'),
            phraseParts: [
              FuriText(text: '決', furigana: '？', emphasize: true),
              FuriText(text: '勝', furigana: 'しょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '進', furigana: 'すす'),
              FuriText(text: 'む'),
            ],
            answer: 'けっしょう'),
      ]),
  Kanji(
      translation: NA.t('全'),
      kanji: '全',
      onYomi: 'ゼン',
      kunYomi: 'まった(く), すべ(て)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('zenzenwakaranai'),
            phraseParts: [
              FuriText(text: '全', furigana: '？', emphasize: true),
              FuriText(text: '然', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'わからない'),
            ],
            answer: 'ぜんぜん'),
        PhraseAnswer(
            translation: NA.t('subeteowatta'),
            phraseParts: [
              FuriText(text: '全', furigana: '？', emphasize: true),
              FuriText(text: 'て', emphasize: true),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わった'),
            ],
            answer: 'すべて'),
        PhraseAnswer(
            translation: NA.t('mattakushiranakatta'),
            phraseParts: [
              FuriText(text: '全', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '知', furigana: 'し'),
              FuriText(text: 'らなかった'),
            ],
            answer: 'まったく'),
      ]),
  Kanji(
      translation: NA.t('表'),
      kanji: '表',
      onYomi: 'ヒョウ',
      kunYomi: 'おもて, あらわ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fuutounoomoteninamaewokaku'),
            phraseParts: [
              FuriText(text: '封筒', furigana: 'ふうとう'),
              FuriText(text: 'の'),
              FuriText(text: '表', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '名前', furigana: 'なまえ'),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'おもて'),
        PhraseAnswer(
            translation: NA.t('hyoujougaakarui'),
            phraseParts: [
              FuriText(text: '表', furigana: '？', emphasize: true),
              FuriText(text: '情', furigana: 'じょう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '明', furigana: 'あか'),
              FuriText(text: 'るい'),
            ],
            answer: 'ひょうじょう'),
        PhraseAnswer(
            translation: NA.t('kimochiwokotobadearawasu'),
            phraseParts: [
              FuriText(text: '気持', furigana: 'きも'),
              FuriText(text: 'ちを'),
              FuriText(text: '言葉', furigana: 'ことば'),
              FuriText(text: 'で'),
              FuriText(text: '表', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'あらわす'),
      ]),
  Kanji(
      translation: NA.t('戦'),
      kanji: '戦',
      onYomi: 'セン',
      kunYomi: 'いくさ, たたか(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sensounonaisekai'),
            phraseParts: [
              FuriText(text: '戦', furigana: '？', emphasize: true),
              FuriText(text: '争', furigana: 'そう', emphasize: true),
              FuriText(text: 'のない'),
              FuriText(text: '世界', furigana: 'せかい'),
            ],
            answer: 'せんそう'),
        PhraseAnswer(
            translation: NA.t('saigomadetatakau'),
            phraseParts: [
              FuriText(text: '最後', furigana: 'さいご'),
              FuriText(text: 'まで'),
              FuriText(text: '戦', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'たたかう'),
        PhraseAnswer(
            translation: NA.t('atarashiikotonichousenshitai'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しいことに'),
              FuriText(text: '挑', furigana: 'ちょう', emphasize: true),
              FuriText(text: '戦', furigana: '？', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'ちょうせん'),
      ]),
  Kanji(
      translation: NA.t('経'),
      kanji: '経',
      onYomi: 'ケイ',
      kunYomi: 'へ(る), た(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jikangatatsunohahayai'),
            phraseParts: [
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'が'),
              FuriText(text: '経', furigana: '？', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
              FuriText(text: 'のは'),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'い'),
            ],
            answer: 'たつ'),
        PhraseAnswer(
            translation: NA.t('keizainonyuusuwomiru'),
            phraseParts: [
              FuriText(text: '経', furigana: '？', emphasize: true),
              FuriText(text: '済', furigana: 'ざい', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ニュース', furigana: 'news'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'けいざい'),
        PhraseAnswer(
            translation: NA.t('iikeikenninatta'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '経', furigana: '？', emphasize: true),
              FuriText(text: '験', furigana: 'けん', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'けいけん'),
      ]),
  Kanji(
      translation: NA.t('最'),
      kanji: '最',
      onYomi: 'サイ',
      kunYomi: 'もっと(も)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saishohamuzukashikatta'),
            phraseParts: [
              FuriText(text: '最', furigana: '？', emphasize: true),
              FuriText(text: '初', furigana: 'しょ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しかった'),
            ],
            answer: 'さいしょ'),
        PhraseAnswer(
            translation: NA.t('koregasaigonomondaidesu'),
            phraseParts: [
              FuriText(text: 'これが'),
              FuriText(text: '最', furigana: '？', emphasize: true),
              FuriText(text: '後', furigana: 'ご', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'です'),
            ],
            answer: 'さいご'),
        PhraseAnswer(
            translation: NA.t('kazokugamottomotaisetsudesu'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'が'),
              FuriText(text: '最', furigana: '？', emphasize: true),
              FuriText(text: 'も', emphasize: true),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'です'),
            ],
            answer: 'もっとも'),
      ]),
  Kanji(
      translation: NA.t('現'),
      kanji: '現',
      onYomi: 'ゲン',
      kunYomi: 'あらわ(れる), うつ(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('genkindeharaimasu'),
            phraseParts: [
              FuriText(text: '現', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '払', furigana: 'はら'),
              FuriText(text: 'います'),
            ],
            answer: 'げんきん'),
        PhraseAnswer(
            translation: NA.t('tomodachigakyuuniarawareta'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'が'),
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'に'),
              FuriText(text: '現', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'あらわれた'),
        PhraseAnswer(
            translation: NA.t('genzaitoukyounisundeimasu'),
            phraseParts: [
              FuriText(text: '現', furigana: '？', emphasize: true),
              FuriText(text: '在', furigana: 'ざい', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'げんざい'),
      ]),
  Kanji(
      translation: NA.t('化'),
      kanji: '化',
      onYomi: 'カ, ケ',
      kunYomi: 'ば(ける), ば(かす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bunkanohihajuuichigatsudesu'),
            phraseParts: [
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '化', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'は'),
              FuriText(text: '十一月', furigana: 'じゅういちがつ'),
              FuriText(text: 'です'),
            ],
            answer: 'ぶんか'),
        PhraseAnswer(
            translation: NA.t('obakegakowai'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '化', furigana: '？', emphasize: true),
              FuriText(text: 'け', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '怖', furigana: 'こわ'),
              FuriText(text: 'い'),
            ],
            answer: 'ばけ'),
        PhraseAnswer(
            translation: NA.t('keshouwosuru'),
            phraseParts: [
              FuriText(text: '化', furigana: '？', emphasize: true),
              FuriText(text: '粧', furigana: 'しょう', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'けしょう'),
      ]),
  Kanji(
      translation: NA.t('当'),
      kanji: '当',
      onYomi: 'トウ',
      kunYomi: 'あ(たる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('takarakujigaatatta'),
            phraseParts: [
              FuriText(text: '宝', furigana: 'たから'),
              FuriText(text: 'くじが'),
              FuriText(text: '当', furigana: '？', emphasize: true),
              FuriText(text: 'たった', emphasize: true),
            ],
            answer: 'あたった'),
        PhraseAnswer(
            translation: NA.t('hontounokotowoitte'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '当', furigana: '？', emphasize: true),
              FuriText(text: 'のことを'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'って'),
            ],
            answer: 'ほんとう'),
        PhraseAnswer(
            translation: NA.t('maiasaobentouwotsukuru'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: 'お'),
              FuriText(text: '弁', furigana: 'べん', emphasize: true),
              FuriText(text: '当', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'べんとう'),
      ]),
  Kanji(
      translation: NA.t('約'),
      kanji: '約',
      onYomi: 'ヤク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yakusokuwomamoru'),
            phraseParts: [
              FuriText(text: '約', furigana: '？', emphasize: true),
              FuriText(text: '束', furigana: 'そく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'やくそく'),
        PhraseAnswer(
            translation: NA.t('hoteruwoyoyakusuru'),
            phraseParts: [
              FuriText(text: 'ホテル', furigana: 'hotel'),
              FuriText(text: 'を'),
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '約', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'よやく'),
        PhraseAnswer(
            translation: NA.t('yakuichijikankakarimasu'),
            phraseParts: [
              FuriText(text: '約', furigana: '？', emphasize: true),
              FuriText(text: '一時間', furigana: 'いちじかん'),
              FuriText(text: 'かかります'),
            ],
            answer: 'やく'),
      ]),
  Kanji(
      translation: NA.t('首'),
      kanji: '首',
      onYomi: 'シュ',
      kunYomi: 'くび',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kubigaitai'),
            phraseParts: [
              FuriText(text: '首', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'くび'),
        PhraseAnswer(
            translation: NA.t('toukyouhanihonnoshutodesu'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'は'),
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '首', furigana: '？', emphasize: true),
              FuriText(text: '都', furigana: 'と', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しゅと'),
        PhraseAnswer(
            translation: NA.t('tekubiwokegashita'),
            phraseParts: [
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: '首', furigana: '？', emphasize: true),
              FuriText(text: 'をけがした'),
            ],
            answer: 'てくび'),
      ]),
  Kanji(
      translation: NA.t('法'),
      kanji: '法',
      onYomi: 'ホウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iihouhougaaru'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: '法', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ほうほう'),
        PhraseAnswer(
            translation: NA.t('houritsuwomamoru'),
            phraseParts: [
              FuriText(text: '法', furigana: '？', emphasize: true),
              FuriText(text: '律', furigana: 'りつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'ほうりつ'),
        PhraseAnswer(
            translation: NA.t('nihongonobunpouwobenkyousuru'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'の'),
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '法', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'する'),
            ],
            answer: 'ぶんぽう'),
      ]),
  Kanji(
      translation: NA.t('性'),
      kanji: '性',
      onYomi: 'セイ, ショウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('imoutohaakaruiseikakudesu'),
            phraseParts: [
              FuriText(text: '妹', furigana: 'いもうと'),
              FuriText(text: 'は'),
              FuriText(text: '明', furigana: 'あか'),
              FuriText(text: 'るい'),
              FuriText(text: '性', furigana: '？', emphasize: true),
              FuriText(text: '格', furigana: 'かく', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せいかく'),
        PhraseAnswer(
            translation: NA.t('amenokanouseigaaru'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'の'),
              FuriText(text: '可', furigana: 'か', emphasize: true),
              FuriText(text: '能', furigana: 'のう', emphasize: true),
              FuriText(text: '性', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'かのうせい'),
        PhraseAnswer(
            translation: NA.t('futarihaaishougaii'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'は'),
              FuriText(text: '相', furigana: 'あい', emphasize: true),
              FuriText(text: '性', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'あいしょう'),
      ]),
  Kanji(
      translation: NA.t('要'),
      kanji: '要',
      onYomi: 'ヨウ',
      kunYomi: 'い(る), かなめ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryokounihaokanegairu'),
            phraseParts: [
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'にはお'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'が'),
              FuriText(text: '要', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'いる'),
        PhraseAnswer(
            translation: NA.t('tasukegahitsuyoudesu'),
            phraseParts: [
              FuriText(text: '助', furigana: 'たす'),
              FuriText(text: 'けが'),
              FuriText(text: '必', furigana: 'ひつ', emphasize: true),
              FuriText(text: '要', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ひつよう'),
        PhraseAnswer(
            translation: NA.t('juuyounaoshirasedesu'),
            phraseParts: [
              FuriText(text: '重', furigana: 'じゅう', emphasize: true),
              FuriText(text: '要', furigana: '？', emphasize: true),
              FuriText(text: 'なお'),
              FuriText(text: '知', furigana: 'し'),
              FuriText(text: 'らせです'),
            ],
            answer: 'じゅうよう'),
      ]),
  Kanji(
      translation: NA.t('制'),
      kanji: '制',
      onYomi: 'セイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konogakkounoseifukuhakawaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '制', furigana: '？', emphasize: true),
              FuriText(text: '服', furigana: 'ふく', emphasize: true),
              FuriText(text: 'はかわいい'),
            ],
            answer: 'せいふく'),
        PhraseAnswer(
            translation: NA.t('nenreiseigenhaarimasen'),
            phraseParts: [
              FuriText(text: '年齢', furigana: 'ねんれい'),
              FuriText(text: '制', furigana: '？', emphasize: true),
              FuriText(text: '限', furigana: 'げん', emphasize: true),
              FuriText(text: 'はありません'),
            ],
            answer: 'せいげん'),
        PhraseAnswer(
            translation: NA.t('atarashiiseidogahajimaru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '制', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'まる'),
            ],
            answer: 'せいど'),
      ]),
  Kanji(
      translation: NA.t('治'),
      kanji: '治',
      onYomi: 'ジ, チ',
      kunYomi: 'おさ(める), なお(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kazeganaotta'),
            phraseParts: [
              FuriText(text: '風邪', furigana: 'かぜ'),
              FuriText(text: 'が'),
              FuriText(text: '治', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'なおった'),
        PhraseAnswer(
            translation: NA.t('byouindechiryouwoukeru'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'で'),
              FuriText(text: '治', furigana: '？', emphasize: true),
              FuriText(text: '療', furigana: 'りょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'ちりょう'),
        PhraseAnswer(
            translation: NA.t('karehayuumeinaseijikadesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '有名', furigana: 'ゆうめい'),
              FuriText(text: 'な'),
              FuriText(text: '政', furigana: 'せい', emphasize: true),
              FuriText(text: '治', furigana: '？', emphasize: true),
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せいじか'),
      ]),
  Kanji(
      translation: NA.t('務'),
      kanji: '務',
      onYomi: 'ム',
      kunYomi: 'つと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jimushoniyoru'),
            phraseParts: [
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '務', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'しょ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '寄', furigana: 'よ'),
              FuriText(text: 'る'),
            ],
            answer: 'じむしょ'),
        PhraseAnswer(
            translation: NA.t('kinmujikanhahachijikandesu'),
            phraseParts: [
              FuriText(text: '勤', furigana: 'きん', emphasize: true),
              FuriText(text: '務', furigana: '？', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'は'),
              FuriText(text: '八時間', furigana: 'はちじかん'),
              FuriText(text: 'です'),
            ],
            answer: 'きんむ'),
        PhraseAnswer(
            translation: NA.t('kekkonshikinoshikaiwotsutomeru'),
            phraseParts: [
              FuriText(text: '結婚式', furigana: 'けっこんしき'),
              FuriText(text: 'の'),
              FuriText(text: '司会', furigana: 'しかい'),
              FuriText(text: 'を'),
              FuriText(text: '務', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'つとめる'),
      ]),
  Kanji(
      translation: NA.t('成'),
      kanji: '成',
      onYomi: 'セイ, ジョウ',
      kunYomi: 'な(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jikkenhaseikoushita'),
            phraseParts: [
              FuriText(text: '実験', furigana: 'じっけん'),
              FuriText(text: 'は'),
              FuriText(text: '成', furigana: '？', emphasize: true),
              FuriText(text: '功', furigana: 'こう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'せいこう'),
        PhraseAnswer(
            translation: NA.t('seisekigaagatta'),
            phraseParts: [
              FuriText(text: '成', furigana: '？', emphasize: true),
              FuriText(text: '績', furigana: 'せき', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'せいせき'),
        PhraseAnswer(
            translation: NA.t('atarashiiiegakanseishita'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'が'),
              FuriText(text: '完', furigana: 'かん', emphasize: true),
              FuriText(text: '成', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かんせい'),
      ]),
  Kanji(
      translation: NA.t('期'),
      kanji: '期',
      onYomi: 'キ, ゴ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kigenhaashitadesu'),
            phraseParts: [
              FuriText(text: '期', furigana: '？', emphasize: true),
              FuriText(text: '限', furigana: 'げん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'です'),
            ],
            answer: 'きげん'),
        PhraseAnswer(
            translation: NA.t('shingakkigahajimaru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん'),
              FuriText(text: '学', furigana: 'がっ', emphasize: true),
              FuriText(text: '期', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'まる'),
            ],
            answer: 'がっき'),
        PhraseAnswer(
            translation: NA.t('minnagakitaishiteiru'),
            phraseParts: [
              FuriText(text: 'みんなが'),
              FuriText(text: '期', furigana: '？', emphasize: true),
              FuriText(text: '待', furigana: 'たい', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'きたい'),
      ]),
  Kanji(
      translation: NA.t('取'),
      kanji: '取',
      onYomi: 'シュ',
      kunYomi: 'と(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shiowotottekudasai'),
            phraseParts: [
              FuriText(text: '塩', furigana: 'しお'),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'とって'),
        PhraseAnswer(
            translation: NA.t('terebinoshuzaiwouketa'),
            phraseParts: [
              FuriText(text: 'テレビ', furigana: 'TV'),
              FuriText(text: 'の'),
              FuriText(text: '取', furigana: '？', emphasize: true),
              FuriText(text: '材', furigana: 'ざい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'けた'),
            ],
            answer: 'しゅざい'),
        PhraseAnswer(
            translation: NA.t('nimotsuwouketoru'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う', emphasize: true),
              FuriText(text: 'け', emphasize: true),
              FuriText(text: '取', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'うけとる'),
      ]),
  Kanji(
      translation: NA.t('都'),
      kanji: '都',
      onYomi: 'ト, ツ',
      kunYomi: 'みやこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhatsugougawarui'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '都', furigana: '？', emphasize: true),
              FuriText(text: '合', furigana: 'ごう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'い'),
            ],
            answer: 'つごう'),
        PhraseAnswer(
            translation: NA.t('tokainoseikatsuninareta'),
            phraseParts: [
              FuriText(text: '都', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'に'),
              FuriText(text: '慣', furigana: 'な'),
              FuriText(text: 'れた'),
            ],
            answer: 'とかい'),
        PhraseAnswer(
            translation: NA.t('mukashinarahamiyakodatta'),
            phraseParts: [
              FuriText(text: '昔', furigana: 'むかし'),
              FuriText(text: '、'),
              FuriText(text: '奈良', furigana: 'なら'),
              FuriText(text: 'は'),
              FuriText(text: '都', furigana: '？', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'みやこ'),
      ]),
  Kanji(
      translation: NA.t('和'),
      kanji: '和',
      onYomi: 'ワ, オ',
      kunYomi: 'やわ(らぐ), なご(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('washitsunitomaritai'),
            phraseParts: [
              FuriText(text: '和', furigana: '？', emphasize: true),
              FuriText(text: '室', furigana: 'しつ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '泊', furigana: 'と'),
              FuriText(text: 'まりたい'),
            ],
            answer: 'わしつ'),
        PhraseAnswer(
            translation: NA.t('heiwanakuninisumitai'),
            phraseParts: [
              FuriText(text: '平', furigana: 'へい', emphasize: true),
              FuriText(text: '和', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '国', furigana: 'くに'),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'みたい'),
            ],
            answer: 'へいわ'),
        PhraseAnswer(
            translation: NA.t('yuushokuhawashokunishiyou'),
            phraseParts: [
              FuriText(text: '夕食', furigana: 'ゆうしょく'),
              FuriText(text: 'は'),
              FuriText(text: '和', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: 'にしよう'),
            ],
            answer: 'わしょく'),
      ]),
  Kanji(
      translation: NA.t('機'),
      kanji: '機',
      onYomi: 'キ',
      kunYomi: 'はた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kikaigaarebaikitai'),
            phraseParts: [
              FuriText(text: '機', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'があれば'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'きかい'),
        PhraseAnswer(
            translation: NA.t('hikoukininoru'),
            phraseParts: [
              FuriText(text: '飛', furigana: 'ひ', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: '機', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'る'),
            ],
            answer: 'ひこうき'),
        PhraseAnswer(
            translation: NA.t('kikaigakowareta'),
            phraseParts: [
              FuriText(text: '機', furigana: '？', emphasize: true),
              FuriText(text: '械', furigana: 'かい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '壊', furigana: 'こわ'),
              FuriText(text: 'れた'),
            ],
            answer: 'きかい'),
      ]),
  Kanji(
      translation: NA.t('平'),
      kanji: '平',
      onYomi: 'ヘイ, ビョウ',
      kunYomi: 'たい(ら), ひら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heijitsuhasuiteiru'),
            phraseParts: [
              FuriText(text: '平', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'はすいている'),
            ],
            answer: 'へいじつ'),
        PhraseAnswer(
            translation: NA.t('minnabyoudoudesu'),
            phraseParts: [
              FuriText(text: 'みんな'),
              FuriText(text: '平', furigana: '？', emphasize: true),
              FuriText(text: '等', furigana: 'どう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'びょうどう'),
        PhraseAnswer(
            translation: NA.t('tairanamichiwoaruku'),
            phraseParts: [
              FuriText(text: '平', furigana: '？', emphasize: true),
              FuriText(text: 'ら', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'たいら'),
      ]),
  Kanji(
      translation: NA.t('加'),
      kanji: '加',
      onYomi: 'カ',
      kunYomi: 'くわ(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saigonishiowokuwaeru'),
            phraseParts: [
              FuriText(text: '最後', furigana: 'さいご'),
              FuriText(text: 'に'),
              FuriText(text: '塩', furigana: 'しお'),
              FuriText(text: 'を'),
              FuriText(text: '加', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'くわえる'),
        PhraseAnswer(
            translation: NA.t('ibentonisankasuru'),
            phraseParts: [
              FuriText(text: 'イベント', furigana: 'event'),
              FuriText(text: 'に'),
              FuriText(text: '参', furigana: 'さん', emphasize: true),
              FuriText(text: '加', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さんか'),
        PhraseAnswer(
            translation: NA.t('jinkougazoukashiteiru'),
            phraseParts: [
              FuriText(text: '人口', furigana: 'じんこう'),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ぞう', emphasize: true),
              FuriText(text: '加', furigana: '？', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'ぞうか'),
      ]),
  Kanji(
      translation: NA.t('受'),
      kanji: '受',
      onYomi: 'ジュ',
      kunYomi: 'う(ける), うけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shikenwoukeru'),
            phraseParts: [
              FuriText(text: '試験', furigana: 'しけん'),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'うける'),
        PhraseAnswer(
            translation: NA.t('uketsukehaikkaidesu'),
            phraseParts: [
              FuriText(text: '受', furigana: '？', emphasize: true),
              FuriText(text: '付', furigana: 'つけ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '一階', furigana: 'いっかい'),
              FuriText(text: 'です'),
            ],
            answer: 'うけつけ'),
        PhraseAnswer(
            translation: NA.t('anihajukenseidesu'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'あに'),
              FuriText(text: 'は'),
              FuriText(text: '受', furigana: '？', emphasize: true),
              FuriText(text: '験', furigana: 'けん', emphasize: true),
              FuriText(text: '生', furigana: 'せい'),
              FuriText(text: 'です'),
            ],
            answer: 'じゅけん'),
      ]),
  Kanji(
      translation: NA.t('続'),
      kanji: '続',
      onYomi: 'ゾク',
      kunYomi: 'つづ(く), つづ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('amenohigatsuzuku'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'つづく'),
        PhraseAnswer(
            translation: NA.t('nihongonobenkyouwotsuzukeru'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'の'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'を'),
              FuriText(text: '続', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'つづける'),
        PhraseAnswer(
            translation: NA.t('sannenrenzokudekatta'),
            phraseParts: [
              FuriText(text: '三年', furigana: 'さんねん'),
              FuriText(text: '連', furigana: 'れん', emphasize: true),
              FuriText(text: '続', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '勝', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'れんぞく'),
      ]),
  Kanji(
      translation: NA.t('進'),
      kanji: '進',
      onYomi: 'シン',
      kunYomi: 'すす(む), すす(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('massugususundekudasai'),
            phraseParts: [
              FuriText(text: 'まっすぐ'),
              FuriText(text: '進', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'すすんで'),
        PhraseAnswer(
            translation: NA.t('daigakunishingakushitai'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '進', furigana: '？', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'しんがく'),
        PhraseAnswer(
            translation: NA.t('gijutsunoshinpohahayai'),
            phraseParts: [
              FuriText(text: '技術', furigana: 'ぎじゅつ'),
              FuriText(text: 'の'),
              FuriText(text: '進', furigana: '？', emphasize: true),
              FuriText(text: '歩', furigana: 'ぽ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'い'),
            ],
            answer: 'しんぽ'),
      ]),
  Kanji(
      translation: NA.t('数'),
      kanji: '数',
      onYomi: 'スウ',
      kunYomi: 'かず, かぞ(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('suugakugatokuidesu'),
            phraseParts: [
              FuriText(text: '数', furigana: '？', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '得意', furigana: 'とくい'),
              FuriText(text: 'です'),
            ],
            answer: 'すうがく'),
        PhraseAnswer(
            translation: NA.t('hitsujiwokazoeru'),
            phraseParts: [
              FuriText(text: '羊', furigana: 'ひつじ'),
              FuriText(text: 'を'),
              FuriText(text: '数', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'かぞえる'),
        PhraseAnswer(
            translation: NA.t('kankoukyakunokazugafueta'),
            phraseParts: [
              FuriText(text: '観光客', furigana: 'かんこうきゃく'),
              FuriText(text: 'の'),
              FuriText(text: '数', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えた'),
            ],
            answer: 'かず'),
      ]),
  Kanji(
      translation: NA.t('記'),
      kanji: '記',
      onYomi: 'キ',
      kunYomi: 'しる(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mainichinikkiwokaku'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: '日', furigana: 'にっ', emphasize: true),
              FuriText(text: '記', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'にっき'),
        PhraseAnswer(
            translation: NA.t('kinennishashinwotoru'),
            phraseParts: [
              FuriText(text: '記', furigana: '？', emphasize: true),
              FuriText(text: '念', furigana: 'ねん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '撮', furigana: 'と'),
              FuriText(text: 'る'),
            ],
            answer: 'きねん'),
        PhraseAnswer(
            translation: NA.t('shinbunnokijiwoyomu'),
            phraseParts: [
              FuriText(text: '新聞', furigana: 'しんぶん'),
              FuriText(text: 'の'),
              FuriText(text: '記', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'きじ'),
      ]),
  Kanji(
      translation: NA.t('初'),
      kanji: '初',
      onYomi: 'ショ',
      kunYomi: 'はじ(め), はつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hajimetenihonniitta'),
            phraseParts: [
              FuriText(text: '初', furigana: '？', emphasize: true),
              FuriText(text: 'めて', emphasize: true),
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'った'),
            ],
            answer: 'はじめて'),
        PhraseAnswer(
            translation: NA.t('karehawatashinohatsukoidesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '初', furigana: '？', emphasize: true),
              FuriText(text: '恋', furigana: 'こい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'はつこい'),
        PhraseAnswer(
            translation: NA.t('shoshinshademodaijoubudesu'),
            phraseParts: [
              FuriText(text: '初', furigana: '？', emphasize: true),
              FuriText(text: '心', furigana: 'しん', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'でも'),
              FuriText(text: '大丈夫', furigana: 'だいじょうぶ'),
              FuriText(text: 'です'),
            ],
            answer: 'しょしんしゃ'),
      ]),
  Kanji(
      translation: NA.t('指'),
      kanji: '指',
      onYomi: 'シ',
      kunYomi: 'ゆび, さ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yubiwokitta'),
            phraseParts: [
              FuriText(text: '指', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'った'),
            ],
            answer: 'ゆび'),
        PhraseAnswer(
            translation: NA.t('tokeigajuunijiwosashiteiru'),
            phraseParts: [
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'が'),
              FuriText(text: '十二時', furigana: 'じゅうにじ'),
              FuriText(text: 'を'),
              FuriText(text: '指', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'さして'),
        PhraseAnswer(
            translation: NA.t('shiteisekiwoyoyakusuru'),
            phraseParts: [
              FuriText(text: '指', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: '席', furigana: 'せき', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '予約', furigana: 'よやく'),
              FuriText(text: 'する'),
            ],
            answer: 'していせき'),
      ]),
  Kanji(
      translation: NA.t('権'),
      kanji: '権',
      onYomi: 'ケン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('darenidemokenrigaaru'),
            phraseParts: [
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'にでも'),
              FuriText(text: '権', furigana: '？', emphasize: true),
              FuriText(text: '利', furigana: 'り', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'けんり'),
        PhraseAnswer(
            translation: NA.t('jinkenwomamoru'),
            phraseParts: [
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '権', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'じんけん'),
        PhraseAnswer(
            translation: NA.t('ousamahakenryokuwomotteita'),
            phraseParts: [
              FuriText(text: '王様', furigana: 'おうさま'),
              FuriText(text: 'は'),
              FuriText(text: '権', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: 'も'),
              FuriText(text: 'っていた'),
            ],
            answer: 'けんりょく'),
      ]),
  Kanji(
      translation: NA.t('支'),
      kanji: '支',
      onYomi: 'シ',
      kunYomi: 'ささ(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kazokuwosasaeru'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'を'),
              FuriText(text: '支', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'ささえる'),
        PhraseAnswer(
            translation: NA.t('oshiharaihagenkindesuka'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '支', furigana: '？', emphasize: true),
              FuriText(text: '払', furigana: 'はら', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '現金', furigana: 'げんきん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'しはらい'),
        PhraseAnswer(
            translation: NA.t('oosakanoshitendehataraku'),
            phraseParts: [
              FuriText(text: '大阪', furigana: 'おおさか'),
              FuriText(text: 'の'),
              FuriText(text: '支', furigana: '？', emphasize: true),
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'してん'),
      ]),
  Kanji(
      translation: NA.t('産'),
      kanji: '産',
      onYomi: 'サン',
      kunYomi: 'う(む), む(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anegaakachanwounda'),
            phraseParts: [
              FuriText(text: '姉', furigana: 'あね'),
              FuriText(text: 'が'),
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'ちゃんを'),
              FuriText(text: '産', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'うんだ'),
        PhraseAnswer(
            translation: NA.t('nihonsannogyuuniku'),
            phraseParts: [
              FuriText(text: '日', furigana: 'に', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '産', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '牛肉', furigana: 'ぎゅうにく'),
            ],
            answer: 'にほんさん'),
        PhraseAnswer(
            translation: NA.t('kurumawoseisansurukoujou'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '生', furigana: 'せい', emphasize: true),
              FuriText(text: '産', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
              FuriText(text: '工場', furigana: 'こうじょう'),
            ],
            answer: 'せいさん'),
      ]),
  Kanji(
      translation: NA.t('点'),
      kanji: '点',
      onYomi: 'テン',
      kunYomi: 'つ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iitenwototta'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '点', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'った'),
            ],
            answer: 'てん'),
        PhraseAnswer(
            translation: NA.t('darenidemokettengaaru'),
            phraseParts: [
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'にでも'),
              FuriText(text: '欠', furigana: 'けっ', emphasize: true),
              FuriText(text: '点', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'けってん'),
        PhraseAnswer(
            translation: NA.t('tsuginokousatenwomigidesu'),
            phraseParts: [
              FuriText(text: '次', furigana: 'つぎ'),
              FuriText(text: 'の'),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '差', furigana: 'さ', emphasize: true),
              FuriText(text: '点', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '右', furigana: 'みぎ'),
              FuriText(text: 'です'),
            ],
            answer: 'こうさてん'),
      ]),
  Kanji(
      translation: NA.t('報'),
      kanji: '報',
      onYomi: 'ホウ',
      kunYomi: 'むく(いる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tenkiyohouwomiru'),
            phraseParts: [
              FuriText(text: '天', furigana: 'てん', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '報', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'てんきよほう'),
        PhraseAnswer(
            translation: NA.t('buchounihoukokusuru'),
            phraseParts: [
              FuriText(text: '部長', furigana: 'ぶちょう'),
              FuriText(text: 'に'),
              FuriText(text: '報', furigana: '？', emphasize: true),
              FuriText(text: '告', furigana: 'こく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ほうこく'),
        PhraseAnswer(
            translation: NA.t('jouhouwoatsumeru'),
            phraseParts: [
              FuriText(text: '情', furigana: 'じょう', emphasize: true),
              FuriText(text: '報', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'める'),
            ],
            answer: 'じょうほう'),
      ]),
  Kanji(
      translation: NA.t('済'),
      kanji: '済',
      onYomi: 'サイ, セイ',
      kunYomi: 'す(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shokujihasumimashitaka'),
            phraseParts: [
              FuriText(text: '食事', furigana: 'しょくじ'),
              FuriText(text: 'は'),
              FuriText(text: '済', furigana: '？', emphasize: true),
              FuriText(text: 'みました', emphasize: true),
              FuriText(text: 'か？'),
            ],
            answer: 'すみました'),
        PhraseAnswer(
            translation: NA.t('nihonnokeizaiwomanabu'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '経', furigana: 'けい', emphasize: true),
              FuriText(text: '済', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'けいざい'),
        PhraseAnswer(
            translation: NA.t('shakkinwohensaisuru'),
            phraseParts: [
              FuriText(text: '借金', furigana: 'しゃっきん'),
              FuriText(text: 'を'),
              FuriText(text: '返', furigana: 'へん', emphasize: true),
              FuriText(text: '済', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'へんさい'),
      ]),
  Kanji(
      translation: NA.t('活'),
      kanji: '活',
      onYomi: 'カツ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihondenoseikatsuhatanoshii'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'での'),
              FuriText(text: '生', furigana: 'せい', emphasize: true),
              FuriText(text: '活', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しい'),
            ],
            answer: 'せいかつ'),
        PhraseAnswer(
            translation: NA.t('kurabukatsudouhananjikaradesuka'),
            phraseParts: [
              FuriText(text: 'クラブ', furigana: 'club'),
              FuriText(text: '活', furigana: '？', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'からですか？'),
            ],
            answer: 'かつどう'),
        PhraseAnswer(
            translation: NA.t('musukohakappatsunakodesu'),
            phraseParts: [
              FuriText(text: '息子', furigana: 'むすこ'),
              FuriText(text: 'は'),
              FuriText(text: '活', furigana: '？', emphasize: true),
              FuriText(text: '発', furigana: 'ぱつ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '子', furigana: 'こ'),
              FuriText(text: 'です'),
            ],
            answer: 'かっぱつ'),
      ]),
  Kanji(
      translation: NA.t('原'),
      kanji: '原',
      onYomi: 'ゲン',
      kunYomi: 'はら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jikonogeninwoshiraberu'),
            phraseParts: [
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'の'),
              FuriText(text: '原', furigana: '？', emphasize: true),
              FuriText(text: '因', furigana: 'いん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'げんいん'),
        PhraseAnswer(
            translation: NA.t('harajukudekaimonowosuru'),
            phraseParts: [
              FuriText(text: '原', furigana: '？', emphasize: true),
              FuriText(text: '宿', furigana: 'じゅく', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'い'),
              FuriText(text: '物', furigana: 'もの'),
              FuriText(text: 'をする'),
            ],
            answer: 'はらじゅく'),
        PhraseAnswer(
            translation: NA.t('konoeiganogensakuhamangadesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'の'),
              FuriText(text: '原', furigana: '？', emphasize: true),
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '漫画', furigana: 'まんが'),
              FuriText(text: 'です'),
            ],
            answer: 'げんさく'),
      ]),
  Kanji(
      translation: NA.t('共'),
      kanji: '共',
      onYomi: 'キョウ',
      kunYomi: 'とも',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoutsuunotomodachigairu'),
            phraseParts: [
              FuriText(text: '共', furigana: '？', emphasize: true),
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'がいる'),
            ],
            answer: 'きょうつう'),
        PhraseAnswer(
            translation: NA.t('kazokutotomonikurasu'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'と'),
              FuriText(text: '共', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '暮', furigana: 'く'),
              FuriText(text: 'らす'),
            ],
            answer: 'ともに'),
        PhraseAnswer(
            translation: NA.t('konoapurideshashinwokyouyuusuru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'アプリ', furigana: 'app'),
              FuriText(text: 'で'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '共', furigana: '？', emphasize: true),
              FuriText(text: '有', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きょうゆう'),
      ]),
  Kanji(
      translation: NA.t('得'),
      kanji: '得',
      onYomi: 'トク',
      kunYomi: 'え(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tokuinaryourihanandesuka'),
            phraseParts: [
              FuriText(text: '得', furigana: '？', emphasize: true),
              FuriText(text: '意', furigana: 'い', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'とくい'),
        PhraseAnswer(
            translation: NA.t('imakautotokudesuyo'),
            phraseParts: [
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'うと'),
              FuriText(text: '得', furigana: '？', emphasize: true),
              FuriText(text: 'ですよ'),
            ],
            answer: 'とく'),
        PhraseAnswer(
            translation: NA.t('honkarachishikiwoeru'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'から'),
              FuriText(text: '知識', furigana: 'ちしき'),
              FuriText(text: 'を'),
              FuriText(text: '得', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'える'),
      ]),
  Kanji(
      translation: NA.t('解'),
      kanji: '解',
      onYomi: 'カイ, ゲ',
      kunYomi: 'と(く), ほど(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mondaiwotoku'),
            phraseParts: [
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'を'),
              FuriText(text: '解', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'とく'),
        PhraseAnswer(
            translation: NA.t('zenzenrikaidekinai'),
            phraseParts: [
              FuriText(text: '全然', furigana: 'ぜんぜん'),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: '解', furigana: '？', emphasize: true),
              FuriText(text: 'できない'),
            ],
            answer: 'りかい'),
        PhraseAnswer(
            translation: NA.t('mondaigakaiketsushita'),
            phraseParts: [
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'が'),
              FuriText(text: '解', furigana: '？', emphasize: true),
              FuriText(text: '決', furigana: 'けつ', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かいけつ'),
      ]),
  Kanji(
      translation: NA.t('交'),
      kanji: '交',
      onYomi: 'コウ',
      kunYomi: 'まじ(わる), ま(ぜる), か(わす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koubandemichiwokiku'),
            phraseParts: [
              FuriText(text: '交', furigana: '？', emphasize: true),
              FuriText(text: '番', furigana: 'ばん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'こうばん'),
        PhraseAnswer(
            translation: NA.t('meishiwokoukansuru'),
            phraseParts: [
              FuriText(text: '名刺', furigana: 'めいし'),
              FuriText(text: 'を'),
              FuriText(text: '交', furigana: '？', emphasize: true),
              FuriText(text: '換', furigana: 'かん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こうかん'),
        PhraseAnswer(
            translation: NA.t('gaikokujintokouryuushitai'),
            phraseParts: [
              FuriText(text: '外国人', furigana: 'がいこくじん'),
              FuriText(text: 'と'),
              FuriText(text: '交', furigana: '？', emphasize: true),
              FuriText(text: '流', furigana: 'りゅう', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'こうりゅう'),
      ]),
  Kanji(
      translation: NA.t('資'),
      kanji: '資',
      onYomi: 'シ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaiginoshiryouwotsukuru'),
            phraseParts: [
              FuriText(text: '会議', furigana: 'かいぎ'),
              FuriText(text: 'の'),
              FuriText(text: '資', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'しりょう'),
        PhraseAnswer(
            translation: NA.t('shikakuwotoritai'),
            phraseParts: [
              FuriText(text: '資', furigana: '？', emphasize: true),
              FuriText(text: '格', furigana: 'かく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'りたい'),
            ],
            answer: 'しかく'),
        PhraseAnswer(
            translation: NA.t('shigenwotaisetsunisuru'),
            phraseParts: [
              FuriText(text: '資', furigana: '？', emphasize: true),
              FuriText(text: '源', furigana: 'げん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'にする'),
            ],
            answer: 'しげん'),
      ]),
  Kanji(
      translation: NA.t('予'),
      kanji: '予',
      onYomi: 'ヨ',
      kunYomi: 'あらかじ(め)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitanojugyounoyoshuuwosuru'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'の'),
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'の'),
              FuriText(text: '予', furigana: '？', emphasize: true),
              FuriText(text: '習', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'よしゅう'),
        PhraseAnswer(
            translation: NA.t('yosougahazureta'),
            phraseParts: [
              FuriText(text: '予', furigana: '？', emphasize: true),
              FuriText(text: '想', furigana: 'そう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '外', furigana: 'はず'),
              FuriText(text: 'れた'),
            ],
            answer: 'よそう'),
        PhraseAnswer(
            translation: NA.t('goyosanhaikuradesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '予', furigana: '？', emphasize: true),
              FuriText(text: '算', furigana: 'さん', emphasize: true),
              FuriText(text: 'はいくらですか？'),
            ],
            answer: 'よさん'),
      ]),
  Kanji(
      translation: NA.t('向'),
      kanji: '向',
      onYomi: 'コウ',
      kunYomi: 'む(く), むか(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kotchiwomuite'),
            phraseParts: [
              FuriText(text: 'こっちを'),
              FuriText(text: '向', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
            ],
            answer: 'むいて'),
        PhraseAnswer(
            translation: NA.t('mukouniumigamieru'),
            phraseParts: [
              FuriText(text: '向', furigana: '？', emphasize: true),
              FuriText(text: 'こう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'むこう'),
        PhraseAnswer(
            translation: NA.t('houkougachigaimasuyo'),
            phraseParts: [
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: '向', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '違', furigana: 'ちが'),
              FuriText(text: 'いますよ'),
            ],
            answer: 'ほうこう'),
      ]),
  Kanji(
      translation: NA.t('際'),
      kanji: '際',
      onYomi: 'サイ',
      kunYomi: 'きわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokusaidenwawokakeru'),
            phraseParts: [
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: '際', furigana: '？', emphasize: true),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'をかける'),
            ],
            answer: 'こくさい'),
        PhraseAnswer(
            translation: NA.t('jissainimitemitai'),
            phraseParts: [
              FuriText(text: '実', furigana: 'じっ', emphasize: true),
              FuriText(text: '際', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'てみたい'),
            ],
            answer: 'じっさい'),
        PhraseAnswer(
            translation: NA.t('madogiwanihanawooku'),
            phraseParts: [
              FuriText(text: '窓', furigana: 'まど', emphasize: true),
              FuriText(text: '際', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'を'),
              FuriText(text: '置', furigana: 'お'),
              FuriText(text: 'く'),
            ],
            answer: 'まどぎわ'),
      ]),
  Kanji(
      translation: NA.t('勝'),
      kanji: '勝',
      onYomi: 'ショウ',
      kunYomi: 'か(つ), まさ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shiainikatta'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'に'),
              FuriText(text: '勝', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'かった'),
        PhraseAnswer(
            translation: NA.t('taikaideyuushoushita'),
            phraseParts: [
              FuriText(text: '大会', furigana: 'たいかい'),
              FuriText(text: 'で'),
              FuriText(text: '優', furigana: 'ゆう', emphasize: true),
              FuriText(text: '勝', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ゆうしょう'),
        PhraseAnswer(
            translation: NA.t('kattenihairanaide'),
            phraseParts: [
              FuriText(text: '勝', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'らないで'),
            ],
            answer: 'かって'),
      ]),
  Kanji(
      translation: NA.t('面'),
      kanji: '面',
      onYomi: 'メン',
      kunYomi: 'おも, おもて, つら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitamensetsugaaru'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: '面', furigana: '？', emphasize: true),
              FuriText(text: '接', furigana: 'せつ', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'めんせつ'),
        PhraseAnswer(
            translation: NA.t('jimenganureteiru'),
            phraseParts: [
              FuriText(text: '地', furigana: 'じ', emphasize: true),
              FuriText(text: '面', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '濡', furigana: 'ぬ'),
              FuriText(text: 'れている'),
            ],
            answer: 'じめん'),
        PhraseAnswer(
            translation: NA.t('karehaomoshiroihitodesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '面', furigana: '？', emphasize: true),
              FuriText(text: '白', furigana: 'しろ', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'おもしろい'),
      ]),
  Kanji(
      translation: NA.t('告'),
      kanji: '告',
      onYomi: 'コク',
      kunYomi: 'つ(げる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukinahitonikokuhakusuru'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '告', furigana: '？', emphasize: true),
              FuriText(text: '白', furigana: 'はく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こくはく'),
        PhraseAnswer(
            translation: NA.t('houkokushowokaku'),
            phraseParts: [
              FuriText(text: '報', furigana: 'ほう', emphasize: true),
              FuriText(text: '告', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ほうこくしょ'),
        PhraseAnswer(
            translation: NA.t('kanojoniwakarewotsugeta'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'に'),
              FuriText(text: '別', furigana: 'わか'),
              FuriText(text: 'れを'),
              FuriText(text: '告', furigana: '？', emphasize: true),
              FuriText(text: 'げた', emphasize: true),
            ],
            answer: 'つげた'),
      ]),
  Kanji(
      translation: NA.t('反'),
      kanji: '反',
      onYomi: 'ハン',
      kunYomi: 'そ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekinohantaigawaniarimasu'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'の'),
              FuriText(text: '反', furigana: '？', emphasize: true),
              FuriText(text: '対', furigana: 'たい', emphasize: true),
              FuriText(text: '側', furigana: 'がわ'),
              FuriText(text: 'にあります'),
            ],
            answer: 'はんたい'),
        PhraseAnswer(
            translation: NA.t('hanseishiteimasu'),
            phraseParts: [
              FuriText(text: '反', furigana: '？', emphasize: true),
              FuriText(text: '省', furigana: 'せい', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'はんせい'),
        PhraseAnswer(
            translation: NA.t('soreharuuruihandesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: 'ルール', furigana: 'rule'),
              FuriText(text: '違', furigana: 'い', emphasize: true),
              FuriText(text: '反', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'いはん'),
      ]),
  Kanji(
      translation: NA.t('判'),
      kanji: '判',
      onYomi: 'ハン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('handangamuzukashii'),
            phraseParts: [
              FuriText(text: '判', furigana: '？', emphasize: true),
              FuriText(text: '断', furigana: 'だん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しい'),
            ],
            answer: 'はんだん'),
        PhraseAnswer(
            translation: NA.t('kokonihankowooshitekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '判', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '押', furigana: 'お'),
              FuriText(text: 'してください'),
            ],
            answer: 'はんこ'),
        PhraseAnswer(
            translation: NA.t('konomisehahyoubangaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'は'),
              FuriText(text: '評', furigana: 'ひょう', emphasize: true),
              FuriText(text: '判', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'ひょうばん'),
      ]),
  Kanji(
      translation: NA.t('認'),
      kanji: '認',
      onYomi: 'ニン',
      kunYomi: 'みと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('machigaiwomitomeru'),
            phraseParts: [
              FuriText(text: '間違', furigana: 'まちが'),
              FuriText(text: 'いを'),
              FuriText(text: '認', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'みとめる'),
        PhraseAnswer(
            translation: NA.t('mouichidokakuninshitekudasai'),
            phraseParts: [
              FuriText(text: 'もう'),
              FuriText(text: '一度', furigana: 'いちど'),
              FuriText(text: '確', furigana: 'かく', emphasize: true),
              FuriText(text: '認', furigana: '？', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'かくにん'),
        PhraseAnswer(
            translation: NA.t('sobohaninchishoudesu'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'は'),
              FuriText(text: '認', furigana: '？', emphasize: true),
              FuriText(text: '知', furigana: 'ち', emphasize: true),
              FuriText(text: '症', furigana: 'しょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'にんちしょう'),
      ]),
  Kanji(
      translation: NA.t('参'),
      kanji: '参',
      onYomi: 'サン',
      kunYomi: 'まい(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sugunimairimasu'),
            phraseParts: [
              FuriText(text: 'すぐに'),
              FuriText(text: '参', furigana: '？', emphasize: true),
              FuriText(text: 'ります', emphasize: true),
            ],
            answer: 'まいります'),
        PhraseAnswer(
            translation: NA.t('sankashahahyakunindesu'),
            phraseParts: [
              FuriText(text: '参', furigana: '？', emphasize: true),
              FuriText(text: '加', furigana: 'か', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ'),
              FuriText(text: 'は'),
              FuriText(text: '百人', furigana: 'ひゃくにん'),
              FuriText(text: 'です'),
            ],
            answer: 'さんか'),
        PhraseAnswer(
            translation: NA.t('sankoushowokau'),
            phraseParts: [
              FuriText(text: '参', furigana: '？', emphasize: true),
              FuriText(text: '考', furigana: 'こう', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'さんこうしょ'),
      ]),
  Kanji(
      translation: NA.t('利'),
      kanji: '利',
      onYomi: 'リ',
      kunYomi: 'き(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoapurihabenridesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'アプリ', furigana: 'app'),
              FuriText(text: 'は'),
              FuriText(text: '便', furigana: 'べん', emphasize: true),
              FuriText(text: '利', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'べんり'),
        PhraseAnswer(
            translation: NA.t('denshawoyokuriyoushimasu'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'をよく'),
              FuriText(text: '利', furigana: '？', emphasize: true),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'りよう'),
        PhraseAnswer(
            translation: NA.t('watashihahidarikikidesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '左', furigana: 'ひだり', emphasize: true),
              FuriText(text: '利', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ひだりきき'),
      ]),
  Kanji(
      translation: NA.t('組'),
      kanji: '組',
      onYomi: 'ソ',
      kunYomi: 'く(む), くみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashiwokumu'),
            phraseParts: [
              FuriText(text: '足', furigana: 'あし'),
              FuriText(text: 'を'),
              FuriText(text: '組', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'くむ'),
        PhraseAnswer(
            translation: NA.t('sukinaterebibangumihanandesuka'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: 'テレビ', furigana: 'TV'),
              FuriText(text: '番', furigana: 'ばん', emphasize: true),
              FuriText(text: '組', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ばんぐみ'),
        PhraseAnswer(
            translation: NA.t('hondanawokumitateru'),
            phraseParts: [
              FuriText(text: '本棚', furigana: 'ほんだな'),
              FuriText(text: 'を'),
              FuriText(text: '組', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '立', furigana: 'た', emphasize: true),
              FuriText(text: 'てる', emphasize: true),
            ],
            answer: 'くみたてる'),
      ]),
  Kanji(
      translation: NA.t('信'),
      kanji: '信',
      onYomi: 'シン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashiwoshinjite'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'を'),
              FuriText(text: '信', furigana: '？', emphasize: true),
              FuriText(text: 'じて', emphasize: true),
            ],
            answer: 'しんじて'),
        PhraseAnswer(
            translation: NA.t('shingougaaoninatta'),
            phraseParts: [
              FuriText(text: '信', furigana: '？', emphasize: true),
              FuriText(text: '号', furigana: 'ごう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '青', furigana: 'あお'),
              FuriText(text: 'になった'),
            ],
            answer: 'しんごう'),
        PhraseAnswer(
            translation: NA.t('jishinganai'),
            phraseParts: [
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '信', furigana: '？', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'じしん'),
      ]),
  Kanji(
      translation: NA.t('在'),
      kanji: '在',
      onYomi: 'ザイ',
      kunYomi: 'あ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('zaikogaarimasen'),
            phraseParts: [
              FuriText(text: '在', furigana: '？', emphasize: true),
              FuriText(text: '庫', furigana: 'こ', emphasize: true),
              FuriText(text: 'がありません'),
            ],
            answer: 'ざいこ'),
        PhraseAnswer(
            translation: NA.t('nihonnitaizaisuru'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'に'),
              FuriText(text: '滞', furigana: 'たい', emphasize: true),
              FuriText(text: '在', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'たいざい'),
        PhraseAnswer(
            translation: NA.t('kaminosonzaiwoshinjimasuka'),
            phraseParts: [
              FuriText(text: '神', furigana: 'かみ'),
              FuriText(text: 'の'),
              FuriText(text: '存', furigana: 'そん', emphasize: true),
              FuriText(text: '在', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '信', furigana: 'しん'),
              FuriText(text: 'じますか？'),
            ],
            answer: 'そんざい'),
      ]),
  Kanji(
      translation: NA.t('件'),
      kanji: '件',
      onYomi: 'ケン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('goyoukenhanandesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: '件', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ようけん'),
        PhraseAnswer(
            translation: NA.t('kinjodejikengaokita'),
            phraseParts: [
              FuriText(text: '近所', furigana: 'きんじょ'),
              FuriText(text: 'で'),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '件', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '起', furigana: 'お'),
              FuriText(text: 'きた'),
            ],
            answer: 'じけん'),
        PhraseAnswer(
            translation: NA.t('joukennoiishigotowosagasu'),
            phraseParts: [
              FuriText(text: '条', furigana: 'じょう', emphasize: true),
              FuriText(text: '件', furigana: '？', emphasize: true),
              FuriText(text: 'のいい'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'す'),
            ],
            answer: 'じょうけん'),
      ]),
  Kanji(
      translation: NA.t('側'),
      kanji: '側',
      onYomi: 'ソク',
      kunYomi: 'がわ, そば',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('michinomigigawawoaruku'),
            phraseParts: [
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'の'),
              FuriText(text: '右', furigana: 'みぎ', emphasize: true),
              FuriText(text: '側', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'みぎがわ'),
        PhraseAnswer(
            translation: NA.t('madogawanosekiwoonegaishimasu'),
            phraseParts: [
              FuriText(text: '窓', furigana: 'まど', emphasize: true),
              FuriText(text: '側', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'をお'),
              FuriText(text: '願', furigana: 'ねが'),
              FuriText(text: 'いします'),
            ],
            answer: 'まどがわ'),
        PhraseAnswer(
            translation: NA.t('michinoryougawanikigaaru'),
            phraseParts: [
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'の'),
              FuriText(text: '両', furigana: 'りょう', emphasize: true),
              FuriText(text: '側', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'がある'),
            ],
            answer: 'りょうがわ'),
      ]),
  Kanji(
      translation: NA.t('任'),
      kanji: '任',
      onYomi: 'ニン',
      kunYomi: 'まか(せる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashinimakasete'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'に'),
              FuriText(text: '任', furigana: '？', emphasize: true),
              FuriText(text: 'せて', emphasize: true),
              FuriText(text: '！'),
            ],
            answer: 'まかせて'),
        PhraseAnswer(
            translation: NA.t('tanninnosenseihayasashii'),
            phraseParts: [
              FuriText(text: '担', furigana: 'たん', emphasize: true),
              FuriText(text: '任', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'は'),
              FuriText(text: '優', furigana: 'やさ'),
              FuriText(text: 'しい'),
            ],
            answer: 'たんにん'),
        PhraseAnswer(
            translation: NA.t('sekininwotorimasu'),
            phraseParts: [
              FuriText(text: '責', furigana: 'せき', emphasize: true),
              FuriText(text: '任', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'ります'),
            ],
            answer: 'せきにん'),
      ]),
  Kanji(
      translation: NA.t('引'),
      kanji: '引',
      onYomi: 'イン',
      kunYomi: 'ひ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('doawohiku'),
            phraseParts: [
              FuriText(text: 'ドア', furigana: 'door'),
              FuriText(text: 'を'),
              FuriText(text: '引', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'ひく'),
        PhraseAnswer(
            translation: NA.t('hikkoshiwotetsudau'),
            phraseParts: [
              FuriText(text: '引', furigana: '？', emphasize: true),
              FuriText(text: 'っ', emphasize: true),
              FuriText(text: '越', furigana: 'こ', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'う'),
            ],
            answer: 'ひっこし'),
        PhraseAnswer(
            translation: NA.t('gakuseiwaribikihaarimasuka'),
            phraseParts: [
              FuriText(text: '学生', furigana: 'がくせい'),
              FuriText(text: '割', furigana: 'わり', emphasize: true),
              FuriText(text: '引', furigana: '？', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'わりびき'),
      ]),
  Kanji(
      translation: NA.t('求'),
      kanji: '求',
      onYomi: 'キュウ',
      kunYomi: 'もと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tasukewomotomeru'),
            phraseParts: [
              FuriText(text: '助', furigana: 'たす'),
              FuriText(text: 'けを'),
              FuriText(text: '求', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'もとめる'),
        PhraseAnswer(
            translation: NA.t('kyuujinjouhouwomiru'),
            phraseParts: [
              FuriText(text: '求', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '情報', furigana: 'じょうほう'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'きゅうじん'),
        PhraseAnswer(
            translation: NA.t('seikyuushogatodoita'),
            phraseParts: [
              FuriText(text: '請', furigana: 'せい', emphasize: true),
              FuriText(text: '求', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'せいきゅうしょ'),
      ]),
  Kanji(
      translation: NA.t('所'),
      kanji: '所',
      onYomi: 'ショ',
      kunYomi: 'ところ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kireinatokorodesune'),
            phraseParts: [
              FuriText(text: 'きれいな'),
              FuriText(text: '所', furigana: '？', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'ところ'),
        PhraseAnswer(
            translation: NA.t('juushogakawarimashita'),
            phraseParts: [
              FuriText(text: '住', furigana: 'じゅう', emphasize: true),
              FuriText(text: '所', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'わりました'),
            ],
            answer: 'じゅうしょ'),
        PhraseAnswer(
            translation: NA.t('kinjonohitoniaisatsusuru'),
            phraseParts: [
              FuriText(text: '近', furigana: 'きん', emphasize: true),
              FuriText(text: '所', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '挨拶', furigana: 'あいさつ'),
              FuriText(text: 'する'),
            ],
            answer: 'きんじょ'),
      ]),
  Kanji(
      translation: NA.t('次'),
      kanji: '次',
      onYomi: 'ジ, シ',
      kunYomi: 'つ(ぐ), つぎ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsuginoekideorimasu'),
            phraseParts: [
              FuriText(text: '次', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '降', furigana: 'お'),
              FuriText(text: 'ります'),
            ],
            answer: 'つぎ'),
        PhraseAnswer(
            translation: NA.t('jikaimootanoshimini'),
            phraseParts: [
              FuriText(text: '次', furigana: '？', emphasize: true),
              FuriText(text: '回', furigana: 'かい', emphasize: true),
              FuriText(text: 'もお'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しみに'),
            ],
            answer: 'じかい'),
        PhraseAnswer(
            translation: NA.t('honnomokujiwomiru'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'の'),
              FuriText(text: '目', furigana: 'もく', emphasize: true),
              FuriText(text: '次', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'もくじ'),
      ]),
  Kanji(
      translation: NA.t('昨'),
      kanji: '昨',
      onYomi: 'サク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakunenkekkonshimashita'),
            phraseParts: [
              FuriText(text: '昨', furigana: '？', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '結婚', furigana: 'けっこん'),
              FuriText(text: 'しました'),
            ],
            answer: 'さくねん'),
        PhraseAnswer(
            translation: NA.t('sakuyahaamedatta'),
            phraseParts: [
              FuriText(text: '昨', furigana: '？', emphasize: true),
              FuriText(text: '夜', furigana: 'や', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'だった'),
            ],
            answer: 'さくや'),
        PhraseAnswer(
            translation: NA.t('sakujitsuhaarigatougozaimashita'),
            phraseParts: [
              FuriText(text: '昨', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'はありがとうございました'),
            ],
            answer: 'さくじつ'),
      ]),
  Kanji(
      translation: NA.t('論'),
      kanji: '論',
      onYomi: 'ロン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('madaketsurongadenai'),
            phraseParts: [
              FuriText(text: 'まだ'),
              FuriText(text: '結', furigana: 'けつ', emphasize: true),
              FuriText(text: '論', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'ない'),
            ],
            answer: 'けつろん'),
        PhraseAnswer(
            translation: NA.t('ronbunwokaiteiru'),
            phraseParts: [
              FuriText(text: '論', furigana: '？', emphasize: true),
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'いている'),
            ],
            answer: 'ろんぶん'),
        PhraseAnswer(
            translation: NA.t('minnadegironsuru'),
            phraseParts: [
              FuriText(text: 'みんなで'),
              FuriText(text: '議', furigana: 'ぎ', emphasize: true),
              FuriText(text: '論', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ぎろん'),
      ]),
  Kanji(
      translation: NA.t('官'),
      kanji: '官',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('keisatsukanninaritai'),
            phraseParts: [
              FuriText(text: '警', furigana: 'けい', emphasize: true),
              FuriText(text: '察', furigana: 'さつ', emphasize: true),
              FuriText(text: '官', furigana: '？', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'けいさつかん'),
        PhraseAnswer(
            translation: NA.t('anihagaikoukandesu'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'あに'),
              FuriText(text: 'は'),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '官', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'がいこうかん'),
        PhraseAnswer(
            translation: NA.t('saibankanhakouheidesu'),
            phraseParts: [
              FuriText(text: '裁', furigana: 'さい', emphasize: true),
              FuriText(text: '判', furigana: 'ばん', emphasize: true),
              FuriText(text: '官', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '公平', furigana: 'こうへい'),
              FuriText(text: 'です'),
            ],
            answer: 'さいばんかん'),
      ]),
  Kanji(
      translation: NA.t('増'),
      kanji: '増',
      onYomi: 'ゾウ',
      kunYomi: 'ふ(える), ま(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shigotogafueta'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: '？', emphasize: true),
              FuriText(text: 'えた', emphasize: true),
            ],
            answer: 'ふえた'),
        PhraseAnswer(
            translation: NA.t('zouzeinihantaisuru'),
            phraseParts: [
              FuriText(text: '増', furigana: '？', emphasize: true),
              FuriText(text: '税', furigana: 'ぜい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '反対', furigana: 'はんたい'),
              FuriText(text: 'する'),
            ],
            answer: 'ぞうぜい'),
        PhraseAnswer(
            translation: NA.t('amedekawanomizugamashita'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'で'),
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'の'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: '？', emphasize: true),
              FuriText(text: 'した', emphasize: true),
            ],
            answer: 'ました'),
      ]),
  Kanji(
      translation: NA.t('係'),
      kanji: '係',
      onYomi: 'ケイ',
      kunYomi: 'かか(る), かかり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kakarinohitonikiitekudasai'),
            phraseParts: [
              FuriText(text: '係', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'いてください'),
            ],
            answer: 'かかり'),
        PhraseAnswer(
            translation: NA.t('iikankeiwotsukuru'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '関', furigana: 'かん', emphasize: true),
              FuriText(text: '係', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'かんけい'),
        PhraseAnswer(
            translation: NA.t('kakariingaannaishimasu'),
            phraseParts: [
              FuriText(text: '係', furigana: '？', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '案内', furigana: 'あんない'),
              FuriText(text: 'します'),
            ],
            answer: 'かかりいん'),
      ]),
  Kanji(
      translation: NA.t('感'),
      kanji: '感',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoeiganikandoushita'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'に'),
              FuriText(text: '感', furigana: '？', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かんどう'),
        PhraseAnswer(
            translation: NA.t('kazokunikanshashiteimasu'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'に'),
              FuriText(text: '感', furigana: '？', emphasize: true),
              FuriText(text: '謝', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'かんしゃ'),
        PhraseAnswer(
            translation: NA.t('haruwokanjiru'),
            phraseParts: [
              FuriText(text: '春', furigana: 'はる'),
              FuriText(text: 'を'),
              FuriText(text: '感', furigana: '？', emphasize: true),
              FuriText(text: 'じる', emphasize: true),
            ],
            answer: 'かんじる'),
      ]),
  Kanji(
      translation: NA.t('情'),
      kanji: '情',
      onYomi: 'ジョウ, セイ',
      kunYomi: 'なさ(け)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yuujouwotaisetsunisuru'),
            phraseParts: [
              FuriText(text: '友', furigana: 'ゆう', emphasize: true),
              FuriText(text: '情', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'にする'),
            ],
            answer: 'ゆうじょう'),
        PhraseAnswer(
            translation: NA.t('sorezorejijougaaru'),
            phraseParts: [
              FuriText(text: 'それぞれ'),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '情', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'じじょう'),
        PhraseAnswer(
            translation: NA.t('maketenasakenai'),
            phraseParts: [
              FuriText(text: '負', furigana: 'ま'),
              FuriText(text: 'けて'),
              FuriText(text: '情', furigana: '？', emphasize: true),
              FuriText(text: 'けない', emphasize: true),
            ],
            answer: 'なさけない'),
      ]),
  Kanji(
      translation: NA.t('投'),
      kanji: '投',
      onYomi: 'トウ',
      kunYomi: 'な(げる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('booruwonageru'),
            phraseParts: [
              FuriText(text: 'ボール', furigana: 'ball'),
              FuriText(text: 'を'),
              FuriText(text: '投', furigana: '？', emphasize: true),
              FuriText(text: 'げる', emphasize: true),
            ],
            answer: 'なげる'),
        PhraseAnswer(
            translation: NA.t('shashinwotoukousuru'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '投', furigana: '？', emphasize: true),
              FuriText(text: '稿', furigana: 'こう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'とうこう'),
        PhraseAnswer(
            translation: NA.t('nichiyoubinitouhyouniiku'),
            phraseParts: [
              FuriText(text: '日曜日', furigana: 'にちようび'),
              FuriText(text: 'に'),
              FuriText(text: '投', furigana: '？', emphasize: true),
              FuriText(text: '票', furigana: 'ひょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'とうひょう'),
      ]),
  Kanji(
      translation: NA.t('示'),
      kanji: '示',
      onYomi: 'ジ, シ',
      kunYomi: 'しめ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('reiwoshimesu'),
            phraseParts: [
              FuriText(text: '例', furigana: 'れい'),
              FuriText(text: 'を'),
              FuriText(text: '示', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'しめす'),
        PhraseAnswer(
            translation: NA.t('gamennihyoujisareru'),
            phraseParts: [
              FuriText(text: '画面', furigana: 'がめん'),
              FuriText(text: 'に'),
              FuriText(text: '表', furigana: 'ひょう', emphasize: true),
              FuriText(text: '示', furigana: '？', emphasize: true),
              FuriText(text: 'される'),
            ],
            answer: 'ひょうじ'),
        PhraseAnswer(
            translation: NA.t('senseinoshijiwomatsu'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'の'),
              FuriText(text: '指', furigana: 'し', emphasize: true),
              FuriText(text: '示', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'つ'),
            ],
            answer: 'しじ'),
      ]),
  Kanji(
      translation: NA.t('変'),
      kanji: '変',
      onYomi: 'ヘン',
      kunYomi: 'か(わる), か(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yoteigakawatta'),
            phraseParts: [
              FuriText(text: '予定', furigana: 'よてい'),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: '？', emphasize: true),
              FuriText(text: 'わった', emphasize: true),
            ],
            answer: 'かわった'),
        PhraseAnswer(
            translation: NA.t('hennayumewomita'),
            phraseParts: [
              FuriText(text: '変', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '夢', furigana: 'ゆめ'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'へん'),
        PhraseAnswer(
            translation: NA.t('shigotohataihendesuka'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'は'),
              FuriText(text: '大', furigana: 'たい', emphasize: true),
              FuriText(text: '変', furigana: '？', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'たいへん'),
      ]),
  Kanji(
      translation: NA.t('打'),
      kanji: '打',
      onYomi: 'ダ',
      kunYomi: 'う(つ), ぶ(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('korondeatamawoutta'),
            phraseParts: [
              FuriText(text: '転', furigana: 'ころ'),
              FuriText(text: 'んで'),
              FuriText(text: '頭', furigana: 'あたま'),
              FuriText(text: 'を'),
              FuriText(text: '打', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'うった'),
        PhraseAnswer(
            translation: NA.t('uchiawasehasanjikaradesu'),
            phraseParts: [
              FuriText(text: '打', furigana: '？', emphasize: true),
              FuriText(text: 'ち', emphasize: true),
              FuriText(text: '合', furigana: 'あ', emphasize: true),
              FuriText(text: 'わせ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三時', furigana: 'さんじ'),
              FuriText(text: 'からです'),
            ],
            answer: 'うちあわせ'),
        PhraseAnswer(
            translation: NA.t('karehayonbandashadesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '四番', furigana: 'よんばん'),
              FuriText(text: '打', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'だしゃ'),
      ]),
  Kanji(
      translation: NA.t('直'),
      kanji: '直',
      onYomi: 'チョク, ジキ',
      kunYomi: 'なお(す), なお(る), ただ(ちに)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tokeiwonaosu'),
            phraseParts: [
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'を'),
              FuriText(text: '直', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'なおす'),
        PhraseAnswer(
            translation: NA.t('shoujikiniittekudasai'),
            phraseParts: [
              FuriText(text: '正', furigana: 'しょう', emphasize: true),
              FuriText(text: '直', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'ってください'),
            ],
            answer: 'しょうじき'),
        PhraseAnswer(
            translation: NA.t('chokusetsuattehanashitai'),
            phraseParts: [
              FuriText(text: '直', furigana: '？', emphasize: true),
              FuriText(text: '接', furigana: 'せつ', emphasize: true),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'って'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'したい'),
            ],
            answer: 'ちょくせつ'),
      ]),
  Kanji(
      translation: NA.t('両'),
      kanji: '両',
      onYomi: 'リョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryoutedemottekudasai'),
            phraseParts: [
              FuriText(text: '両', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '持', furigana: 'も'),
              FuriText(text: 'ってください'),
            ],
            answer: 'りょうて'),
        PhraseAnswer(
            translation: NA.t('ryougaedekimasuka'),
            phraseParts: [
              FuriText(text: '両', furigana: '？', emphasize: true),
              FuriText(text: '替', furigana: 'がえ', emphasize: true),
              FuriText(text: 'できますか？'),
            ],
            answer: 'りょうがえ'),
        PhraseAnswer(
            translation: NA.t('inumonekomoryouhousukidesu'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'も'),
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'も'),
              FuriText(text: '両', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'りょうほう'),
      ]),
  Kanji(
      translation: NA.t('式'),
      kanji: '式',
      onYomi: 'シキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachinokekkonshikinideru'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: '結', furigana: 'けっ', emphasize: true),
              FuriText(text: '婚', furigana: 'こん', emphasize: true),
              FuriText(text: '式', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'る'),
            ],
            answer: 'けっこんしき'),
        PhraseAnswer(
            translation: NA.t('nyuugakushikihashigatsudesu'),
            phraseParts: [
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: '式', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '四月', furigana: 'しがつ'),
              FuriText(text: 'です'),
            ],
            answer: 'にゅうがくしき'),
        PhraseAnswer(
            translation: NA.t('seishikinikimarimashita'),
            phraseParts: [
              FuriText(text: '正', furigana: 'せい', emphasize: true),
              FuriText(text: '式', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'まりました'),
            ],
            answer: 'せいしき'),
      ]),
  Kanji(
      translation: NA.t('確'),
      kanji: '確',
      onYomi: 'カク',
      kunYomi: 'たし(か)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tashikanisoudesune'),
            phraseParts: [
              FuriText(text: '確', furigana: '？', emphasize: true),
              FuriText(text: 'かに', emphasize: true),
              FuriText(text: 'そうですね'),
            ],
            answer: 'たしかに'),
        PhraseAnswer(
            translation: NA.t('namaewotashikameru'),
            phraseParts: [
              FuriText(text: '名前', furigana: 'なまえ'),
              FuriText(text: 'を'),
              FuriText(text: '確', furigana: '？', emphasize: true),
              FuriText(text: 'かめる', emphasize: true),
            ],
            answer: 'たしかめる'),
        PhraseAnswer(
            translation: NA.t('konotokeihaseikakudesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'は'),
              FuriText(text: '正', furigana: 'せい', emphasize: true),
              FuriText(text: '確', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せいかく'),
      ]),
  Kanji(
      translation: NA.t('果'),
      kanji: '果',
      onYomi: 'カ',
      kunYomi: 'は(たす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shikennokekkawomatsu'),
            phraseParts: [
              FuriText(text: '試験', furigana: 'しけん'),
              FuriText(text: 'の'),
              FuriText(text: '結', furigana: 'けっ', emphasize: true),
              FuriText(text: '果', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'つ'),
            ],
            answer: 'けっか'),
        PhraseAnswer(
            translation: NA.t('konokusurihakoukagaaru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'は'),
              FuriText(text: '効', furigana: 'こう', emphasize: true),
              FuriText(text: '果', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'こうか'),
        PhraseAnswer(
            translation: NA.t('yakusokuwohatasu'),
            phraseParts: [
              FuriText(text: '約束', furigana: 'やくそく'),
              FuriText(text: 'を'),
              FuriText(text: '果', furigana: '？', emphasize: true),
              FuriText(text: 'たす', emphasize: true),
            ],
            answer: 'はたす'),
      ]),
  Kanji(
      translation: NA.t('容'),
      kanji: '容',
      onYomi: 'ヨウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('naiyouwokakuninsuru'),
            phraseParts: [
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: '容', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'ないよう'),
        PhraseAnswer(
            translation: NA.t('anehabiyoushidesu'),
            phraseParts: [
              FuriText(text: '姉', furigana: 'あね'),
              FuriText(text: 'は'),
              FuriText(text: '美', furigana: 'び', emphasize: true),
              FuriText(text: '容', furigana: '？', emphasize: true),
              FuriText(text: '師', furigana: 'し', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'びようし'),
        PhraseAnswer(
            translation: NA.t('nokoriwoyoukiniireru'),
            phraseParts: [
              FuriText(text: '残', furigana: 'のこ'),
              FuriText(text: 'りを'),
              FuriText(text: '容', furigana: '？', emphasize: true),
              FuriText(text: '器', furigana: 'き', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'ようき'),
      ]),
  Kanji(
      translation: NA.t('必'),
      kanji: '必',
      onYomi: 'ヒツ',
      kunYomi: 'かなら(ず)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanarazudenwashitekudasai'),
            phraseParts: [
              FuriText(text: '必', furigana: '？', emphasize: true),
              FuriText(text: 'ず', emphasize: true),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'してください'),
            ],
            answer: 'かならず'),
        PhraseAnswer(
            translation: NA.t('pasupootogahitsuyoudesu'),
            phraseParts: [
              FuriText(text: 'パスポート', furigana: 'passport'),
              FuriText(text: 'が'),
              FuriText(text: '必', furigana: '？', emphasize: true),
              FuriText(text: '要', furigana: 'よう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ひつよう'),
        PhraseAnswer(
            translation: NA.t('hisshinihashitta'),
            phraseParts: [
              FuriText(text: '必', furigana: '？', emphasize: true),
              FuriText(text: '死', furigana: 'し', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '走', furigana: 'はし'),
              FuriText(text: 'った'),
            ],
            answer: 'ひっし'),
      ]),
  Kanji(
      translation: NA.t('演'),
      kanji: '演',
      onYomi: 'エン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('pianonoensouwokiku'),
            phraseParts: [
              FuriText(text: 'ピアノ', furigana: 'piano'),
              FuriText(text: 'の'),
              FuriText(text: '演', furigana: '？', emphasize: true),
              FuriText(text: '奏', furigana: 'そう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '聴', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'えんそう'),
        PhraseAnswer(
            translation: NA.t('kanojohaengigajouzudesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '演', furigana: '？', emphasize: true),
              FuriText(text: '技', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上手', furigana: 'じょうず'),
              FuriText(text: 'です'),
            ],
            answer: 'えんぎ'),
        PhraseAnswer(
            translation: NA.t('yuumeijinnokouenkainiiku'),
            phraseParts: [
              FuriText(text: '有名人', furigana: 'ゆうめいじん'),
              FuriText(text: 'の'),
              FuriText(text: '講', furigana: 'こう', emphasize: true),
              FuriText(text: '演', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'こうえんかい'),
      ]),
  Kanji(
      translation: NA.t('歳'),
      kanji: '歳',
      onYomi: 'サイ, セイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('musumehagosaidesu'),
            phraseParts: [
              FuriText(text: '娘', furigana: 'むすめ'),
              FuriText(text: 'は'),
              FuriText(text: '五', furigana: 'ご', emphasize: true),
              FuriText(text: '歳', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ごさい'),
        PhraseAnswer(
            translation: NA.t('watashihanansainimiemasuka'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん', emphasize: true),
              FuriText(text: '歳', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'えますか？'),
            ],
            answer: 'なんさい'),
        PhraseAnswer(
            translation: NA.t('oseibowookuru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '歳', furigana: '？', emphasize: true),
              FuriText(text: '暮', furigana: 'ぼ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '送', furigana: 'おく'),
              FuriText(text: 'る'),
            ],
            answer: 'せいぼ'),
      ]),
  Kanji(
      translation: NA.t('争'),
      kanji: '争',
      onYomi: 'ソウ',
      kunYomi: 'あらそ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyousougahageshii'),
            phraseParts: [
              FuriText(text: '競', furigana: 'きょう', emphasize: true),
              FuriText(text: '争', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '激', furigana: 'はげ'),
              FuriText(text: 'しい'),
            ],
            answer: 'きょうそう'),
        PhraseAnswer(
            translation: NA.t('kyoudaidearasou'),
            phraseParts: [
              FuriText(text: '兄弟', furigana: 'きょうだい'),
              FuriText(text: 'で'),
              FuriText(text: '争', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'あらそう'),
        PhraseAnswer(
            translation: NA.t('sensougaowatta'),
            phraseParts: [
              FuriText(text: '戦', furigana: 'せん', emphasize: true),
              FuriText(text: '争', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わった'),
            ],
            answer: 'せんそう'),
      ]),
  Kanji(
      translation: NA.t('談'),
      kanji: '談',
      onYomi: 'ダン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('itsudemosoudanshitekudasai'),
            phraseParts: [
              FuriText(text: 'いつでも'),
              FuriText(text: '相', furigana: 'そう', emphasize: true),
              FuriText(text: '談', furigana: '？', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'そうだん'),
        PhraseAnswer(
            translation: NA.t('tadanojoudandesuyo'),
            phraseParts: [
              FuriText(text: 'ただの'),
              FuriText(text: '冗', furigana: 'じょう', emphasize: true),
              FuriText(text: '談', furigana: '？', emphasize: true),
              FuriText(text: 'ですよ'),
            ],
            answer: 'じょうだん'),
        PhraseAnswer(
            translation: NA.t('senseitonomendanhasanjidesu'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'との'),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: '談', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三時', furigana: 'さんじ'),
              FuriText(text: 'です'),
            ],
            answer: 'めんだん'),
      ]),
  Kanji(
      translation: NA.t('能'),
      kanji: '能',
      onYomi: 'ノウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihongonouryokushikenwoukeru'),
            phraseParts: [
              FuriText(text: '日', furigana: 'に', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '語', furigana: 'ご', emphasize: true),
              FuriText(text: '能', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: '試', furigana: 'し', emphasize: true),
              FuriText(text: '験', furigana: 'けん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'にほんごのうりょくしけん'),
        PhraseAnswer(
            translation: NA.t('kanojonihasainougaaru'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'には'),
              FuriText(text: '才', furigana: 'さい', emphasize: true),
              FuriText(text: '能', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'さいのう'),
        PhraseAnswer(
            translation: NA.t('sorehafukanoudesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '不', furigana: 'ふ', emphasize: true),
              FuriText(text: '可', furigana: 'か', emphasize: true),
              FuriText(text: '能', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ふかのう'),
      ]),
  Kanji(
      translation: NA.t('位'),
      kanji: '位',
      onYomi: 'イ',
      kunYomi: 'くらい, ぐらい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taikaideichiininatta'),
            phraseParts: [
              FuriText(text: '大会', furigana: 'たいかい'),
              FuriText(text: 'で'),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '位', furigana: '？', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'いちい'),
        PhraseAnswer(
            translation: NA.t('chizudeichiwokakuninsuru'),
            phraseParts: [
              FuriText(text: '地図', furigana: 'ちず'),
              FuriText(text: 'で'),
              FuriText(text: '位', furigana: '？', emphasize: true),
              FuriText(text: '置', furigana: 'ち', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'いち'),
        PhraseAnswer(
            translation: NA.t('chiimunojunigaagatta'),
            phraseParts: [
              FuriText(text: 'チーム', furigana: 'team'),
              FuriText(text: 'の'),
              FuriText(text: '順', furigana: 'じゅん', emphasize: true),
              FuriText(text: '位', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'じゅんい'),
      ]),
  Kanji(
      translation: NA.t('置'),
      kanji: '置',
      onYomi: 'チ',
      kunYomi: 'お(く), おき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokonioitekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '置', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'おいて'),
        PhraseAnswer(
            translation: NA.t('eakonwosetchisuru'),
            phraseParts: [
              FuriText(text: 'エアコン', furigana: 'air conditioner'),
              FuriText(text: 'を'),
              FuriText(text: '設', furigana: 'せっ', emphasize: true),
              FuriText(text: '置', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'せっち'),
        PhraseAnswer(
            translation: NA.t('monookiwokatazukeru'),
            phraseParts: [
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: '置', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '片付', furigana: 'かたづ'),
              FuriText(text: 'ける'),
            ],
            answer: 'ものおき'),
      ]),
  Kanji(
      translation: NA.t('流'),
      kanji: '流',
      onYomi: 'リュウ, ル',
      kunYomi: 'なが(れる), なが(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('namidaganagareta'),
            phraseParts: [
              FuriText(text: '涙', furigana: 'なみだ'),
              FuriText(text: 'が'),
              FuriText(text: '流', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'ながれた'),
        PhraseAnswer(
            translation: NA.t('kotoshiryuukounoiro'),
            phraseParts: [
              FuriText(text: '今年', furigana: 'ことし'),
              FuriText(text: '流', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '色', furigana: 'いろ'),
            ],
            answer: 'りゅうこう'),
        PhraseAnswer(
            translation: NA.t('toirenomizuwonagasu'),
            phraseParts: [
              FuriText(text: 'トイレ', furigana: 'toilet'),
              FuriText(text: 'の'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '流', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'ながす'),
      ]),
  Kanji(
      translation: NA.t('格'),
      kanji: '格',
      onYomi: 'カク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shikennigoukakushitai'),
            phraseParts: [
              FuriText(text: '試験', furigana: 'しけん'),
              FuriText(text: 'に'),
              FuriText(text: '合', furigana: 'ごう', emphasize: true),
              FuriText(text: '格', furigana: '？', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'ごうかく'),
        PhraseAnswer(
            translation: NA.t('kakakugaagatta'),
            phraseParts: [
              FuriText(text: '価', furigana: 'か', emphasize: true),
              FuriText(text: '格', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'かかく'),
        PhraseAnswer(
            translation: NA.t('kakuyasuchikettowokau'),
            phraseParts: [
              FuriText(text: '格', furigana: '？', emphasize: true),
              FuriText(text: '安', furigana: 'やす', emphasize: true),
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'かくやす'),
      ]),
  Kanji(
      translation: NA.t('疑'),
      kanji: '疑',
      onYomi: 'ギ',
      kunYomi: 'うたが(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachiwoutagaitakunai'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'を'),
              FuriText(text: '疑', furigana: '？', emphasize: true),
              FuriText(text: 'いたくない', emphasize: true),
            ],
            answer: 'うたがいたくない'),
        PhraseAnswer(
            translation: NA.t('gimongaarebakiitekudasai'),
            phraseParts: [
              FuriText(text: '疑', furigana: '？', emphasize: true),
              FuriText(text: '問', furigana: 'もん', emphasize: true),
              FuriText(text: 'があれば'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'いてください'),
            ],
            answer: 'ぎもん'),
        PhraseAnswer(
            translation: NA.t('karehayougishatoshitetsukamatta'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '容', furigana: 'よう', emphasize: true),
              FuriText(text: '疑', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'として'),
              FuriText(text: '捕', furigana: 'つか'),
              FuriText(text: 'まった'),
            ],
            answer: 'ようぎしゃ'),
      ]),
  Kanji(
      translation: NA.t('過'),
      kanji: '過',
      onYomi: 'カ',
      kunYomi: 'す(ぎる), す(ごす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yakusokunojikanwosugita'),
            phraseParts: [
              FuriText(text: '約束', furigana: 'やくそく'),
              FuriText(text: 'の'),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'を'),
              FuriText(text: '過', furigana: '？', emphasize: true),
              FuriText(text: 'ぎた', emphasize: true),
            ],
            answer: 'すぎた'),
        PhraseAnswer(
            translation: NA.t('tanoshiikyuujitsuwosugoshita'),
            phraseParts: [
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しい'),
              FuriText(text: '休日', furigana: 'きゅうじつ'),
              FuriText(text: 'を'),
              FuriText(text: '過', furigana: '？', emphasize: true),
              FuriText(text: 'ごした', emphasize: true),
            ],
            answer: 'すごした'),
        PhraseAnswer(
            translation: NA.t('kyuukougaekiwotsuukashita'),
            phraseParts: [
              FuriText(text: '急行', furigana: 'きゅうこう'),
              FuriText(text: 'が'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '過', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'つうか'),
      ]),
  Kanji(
      translation: NA.t('局'),
      kanji: '局',
      onYomi: 'キョク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yuubinkyokuniyoru'),
            phraseParts: [
              FuriText(text: '郵', furigana: 'ゆう', emphasize: true),
              FuriText(text: '便', furigana: 'びん', emphasize: true),
              FuriText(text: '局', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '寄', furigana: 'よ'),
              FuriText(text: 'る'),
            ],
            answer: 'ゆうびんきょく'),
        PhraseAnswer(
            translation: NA.t('yakkyokudemasukuwokau'),
            phraseParts: [
              FuriText(text: '薬', furigana: 'やっ', emphasize: true),
              FuriText(text: '局', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'マスク', furigana: 'mask'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'やっきょく'),
        PhraseAnswer(
            translation: NA.t('kekkyokuikanakatta'),
            phraseParts: [
              FuriText(text: '結', furigana: 'けっ', emphasize: true),
              FuriText(text: '局', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'かなかった'),
            ],
            answer: 'けっきょく'),
      ]),
  Kanji(
      translation: NA.t('放'),
      kanji: '放',
      onYomi: 'ホウ',
      kunYomi: 'はな(す), ほう(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tewohanasanaide'),
            phraseParts: [
              FuriText(text: '手', furigana: 'て'),
              FuriText(text: 'を'),
              FuriText(text: '放', furigana: '？', emphasize: true),
              FuriText(text: 'さないで', emphasize: true),
            ],
            answer: 'はなさないで'),
        PhraseAnswer(
            translation: NA.t('sonobangumihaashitahousousareru'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '番組', furigana: 'ばんぐみ'),
              FuriText(text: 'は'),
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: '放', furigana: '？', emphasize: true),
              FuriText(text: '送', furigana: 'そう', emphasize: true),
              FuriText(text: 'される'),
            ],
            answer: 'ほうそう'),
        PhraseAnswer(
            translation: NA.t('houkagonitomodachitoasobu'),
            phraseParts: [
              FuriText(text: '放', furigana: '？', emphasize: true),
              FuriText(text: '課', furigana: 'か', emphasize: true),
              FuriText(text: '後', furigana: 'ご', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'と'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'ほうかご'),
      ]),
  Kanji(
      translation: NA.t('常'),
      kanji: '常',
      onYomi: 'ジョウ',
      kunYomi: 'つね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nichijoukaiwaworenshuusuru'),
            phraseParts: [
              FuriText(text: '日', furigana: 'にち', emphasize: true),
              FuriText(text: '常', furigana: '？', emphasize: true),
              FuriText(text: '会話', furigana: 'かいわ'),
              FuriText(text: 'を'),
              FuriText(text: '練習', furigana: 'れんしゅう'),
              FuriText(text: 'する'),
            ],
            answer: 'にちじょう'),
        PhraseAnswer(
            translation: NA.t('hahahatsuneniisogashii'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'は'),
              FuriText(text: '常', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '忙', furigana: 'いそが'),
              FuriText(text: 'しい'),
            ],
            answer: 'つねに'),
        PhraseAnswer(
            translation: NA.t('hijouguchihaachiradesu'),
            phraseParts: [
              FuriText(text: '非', furigana: 'ひ', emphasize: true),
              FuriText(text: '常', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'ぐち', emphasize: true),
              FuriText(text: 'はあちらです'),
            ],
            answer: 'ひじょうぐち'),
      ]),
  Kanji(
      translation: NA.t('状'),
      kanji: '状',
      onYomi: 'ジョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shoutaijougatodoita'),
            phraseParts: [
              FuriText(text: '招', furigana: 'しょう', emphasize: true),
              FuriText(text: '待', furigana: 'たい', emphasize: true),
              FuriText(text: '状', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'しょうたいじょう'),
        PhraseAnswer(
            translation: NA.t('nengajouwokaku'),
            phraseParts: [
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '賀', furigana: 'が', emphasize: true),
              FuriText(text: '状', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ねんがじょう'),
        PhraseAnswer(
            translation: NA.t('joukyouwooshietekudasai'),
            phraseParts: [
              FuriText(text: '状', furigana: '？', emphasize: true),
              FuriText(text: '況', furigana: 'きょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'じょうきょう'),
      ]),
  Kanji(
      translation: NA.t('球'),
      kanji: '球',
      onYomi: 'キュウ',
      kunYomi: 'たま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chikyuuhamarui'),
            phraseParts: [
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: '球', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '丸', furigana: 'まる'),
              FuriText(text: 'い'),
            ],
            answer: 'ちきゅう'),
        PhraseAnswer(
            translation: NA.t('denkyuugakireta'),
            phraseParts: [
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: '球', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'れた'),
            ],
            answer: 'でんきゅう'),
        PhraseAnswer(
            translation: NA.t('hayaitamawonageru'),
            phraseParts: [
              FuriText(text: '速', furigana: 'はや'),
              FuriText(text: 'い'),
              FuriText(text: '球', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '投', furigana: 'な'),
              FuriText(text: 'げる'),
            ],
            answer: 'たま'),
      ]),
  Kanji(
      translation: NA.t('職'),
      kanji: '職',
      onYomi: 'ショク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('goshokugyouhanandesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '職', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'しょくぎょう'),
        PhraseAnswer(
            translation: NA.t('shuushokugakimatta'),
            phraseParts: [
              FuriText(text: '就', furigana: 'しゅう', emphasize: true),
              FuriText(text: '職', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'まった'),
            ],
            answer: 'しゅうしょく'),
        PhraseAnswer(
            translation: NA.t('shokubahaekikarachikai'),
            phraseParts: [
              FuriText(text: '職', furigana: '？', emphasize: true),
              FuriText(text: '場', furigana: 'ば', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'から'),
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'い'),
            ],
            answer: 'しょくば'),
      ]),
  Kanji(
      translation: NA.t('与'),
      kanji: '与',
      onYomi: 'ヨ',
      kunYomi: 'あた(える), あずか(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('inunimizuwoataeru'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '与', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'あたえる'),
        PhraseAnswer(
            translation: NA.t('kyuuyogaagatta'),
            phraseParts: [
              FuriText(text: '給', furigana: 'きゅう', emphasize: true),
              FuriText(text: '与', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'きゅうよ'),
        PhraseAnswer(
            translation: NA.t('iiinshouwoataetai'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '印象', furigana: 'いんしょう'),
              FuriText(text: 'を'),
              FuriText(text: '与', furigana: '？', emphasize: true),
              FuriText(text: 'えたい', emphasize: true),
            ],
            answer: 'あたえたい'),
      ]),
  Kanji(
      translation: NA.t('供'),
      kanji: '供',
      onYomi: 'キョウ, ク',
      kunYomi: 'そな(える), とも',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kodomogafutariimasu'),
            phraseParts: [
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: '供', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'います'),
            ],
            answer: 'こども'),
        PhraseAnswer(
            translation: NA.t('saabisuwoteikyousuru'),
            phraseParts: [
              FuriText(text: 'サービス', furigana: 'service'),
              FuriText(text: 'を'),
              FuriText(text: '提', furigana: 'てい', emphasize: true),
              FuriText(text: '供', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ていきょう'),
        PhraseAnswer(
            translation: NA.t('ohakanihanawosonaeru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '墓', furigana: 'はか'),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'を'),
              FuriText(text: '供', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'そなえる'),
      ]),
  Kanji(
      translation: NA.t('役'),
      kanji: '役',
      onYomi: 'ヤク, エキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konojishohayakunitatsu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '辞書', furigana: 'じしょ'),
              FuriText(text: 'は'),
              FuriText(text: '役', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '立', furigana: 'た', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
            ],
            answer: 'やくにたつ'),
        PhraseAnswer(
            translation: NA.t('shiyakushonishoruiwodasu'),
            phraseParts: [
              FuriText(text: '市', furigana: 'し', emphasize: true),
              FuriText(text: '役', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'しょ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '書類', furigana: 'しょるい'),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'す'),
            ],
            answer: 'しやくしょ'),
        PhraseAnswer(
            translation: NA.t('doramanoshuyakunierabareta'),
            phraseParts: [
              FuriText(text: 'ドラマ', furigana: 'drama'),
              FuriText(text: 'の'),
              FuriText(text: '主', furigana: 'しゅ', emphasize: true),
              FuriText(text: '役', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ばれた'),
            ],
            answer: 'しゅやく'),
      ]),
  Kanji(
      translation: NA.t('構'),
      kanji: '構',
      onYomi: 'コウ',
      kunYomi: 'かま(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iiekekkoudesu'),
            phraseParts: [
              FuriText(text: 'いいえ、'),
              FuriText(text: '結', furigana: 'けっ', emphasize: true),
              FuriText(text: '構', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'けっこう'),
        PhraseAnswer(
            translation: NA.t('ashitademokamaimasen'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'でも'),
              FuriText(text: '構', furigana: '？', emphasize: true),
              FuriText(text: 'いません', emphasize: true),
            ],
            answer: 'かまいません'),
        PhraseAnswer(
            translation: NA.t('bunshounokouseiwokangaeru'),
            phraseParts: [
              FuriText(text: '文章', furigana: 'ぶんしょう'),
              FuriText(text: 'の'),
              FuriText(text: '構', furigana: '？', emphasize: true),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'える'),
            ],
            answer: 'こうせい'),
      ]),
  Kanji(
      translation: NA.t('割'),
      kanji: '割',
      onYomi: 'カツ',
      kunYomi: 'わ(る), わり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koppuwowatteshimatta'),
            phraseParts: [
              FuriText(text: 'コップ', furigana: 'cup'),
              FuriText(text: 'を'),
              FuriText(text: '割', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'しまった'),
            ],
            answer: 'わって'),
        PhraseAnswer(
            translation: NA.t('waribikikenwotsukau'),
            phraseParts: [
              FuriText(text: '割', furigana: '？', emphasize: true),
              FuriText(text: '引', furigana: 'びき', emphasize: true),
              FuriText(text: '券', furigana: 'けん'),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
            ],
            answer: 'わりびき'),
        PhraseAnswer(
            translation: NA.t('kaikeihawarikannishiyou'),
            phraseParts: [
              FuriText(text: '会計', furigana: 'かいけい'),
              FuriText(text: 'は'),
              FuriText(text: '割', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '勘', furigana: 'かん', emphasize: true),
              FuriText(text: 'にしよう'),
            ],
            answer: 'わりかん'),
      ]),
  Kanji(
      translation: NA.t('身'),
      kanji: '身',
      onYomi: 'シン',
      kunYomi: 'み',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('goshusshinhadochiradesuka'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '身', furigana: '？', emphasize: true),
              FuriText(text: 'はどちらですか？'),
            ],
            answer: 'しゅっしん'),
        PhraseAnswer(
            translation: NA.t('hakononakamihanandesuka'),
            phraseParts: [
              FuriText(text: '箱', furigana: 'はこ'),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか', emphasize: true),
              FuriText(text: '身', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'なかみ'),
        PhraseAnswer(
            translation: NA.t('anihamadadokushindesu'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'あに'),
              FuriText(text: 'はまだ'),
              FuriText(text: '独', furigana: 'どく', emphasize: true),
              FuriText(text: '身', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'どくしん'),
      ]),
  Kanji(
      translation: NA.t('費'),
      kanji: '費',
      onYomi: 'ヒ',
      kunYomi: 'つい(やす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gakuhigatakai'),
            phraseParts: [
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: '費', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'がくひ'),
        PhraseAnswer(
            translation: NA.t('koutsuuhihaikuradesuka'),
            phraseParts: [
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '費', furigana: '？', emphasize: true),
              FuriText(text: 'はいくらですか？'),
            ],
            answer: 'こうつうひ'),
        PhraseAnswer(
            translation: NA.t('seikatsuhigatarinai'),
            phraseParts: [
              FuriText(text: '生', furigana: 'せい', emphasize: true),
              FuriText(text: '活', furigana: 'かつ', emphasize: true),
              FuriText(text: '費', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '足', furigana: 'た'),
              FuriText(text: 'りない'),
            ],
            answer: 'せいかつひ'),
      ]),
  Kanji(
      translation: NA.t('付'),
      kanji: '付',
      onYomi: 'フ',
      kunYomi: 'つ(ける), つ(く), つけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denkiwotsuketekudasai'),
            phraseParts: [
              FuriText(text: '電気', furigana: 'でんき'),
              FuriText(text: 'を'),
              FuriText(text: '付', furigana: '？', emphasize: true),
              FuriText(text: 'けて', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'つけて'),
        PhraseAnswer(
            translation: NA.t('shoruinihizukewokaku'),
            phraseParts: [
              FuriText(text: '書類', furigana: 'しょるい'),
              FuriText(text: 'に'),
              FuriText(text: '日', furigana: 'ひ', emphasize: true),
              FuriText(text: '付', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ひづけ'),
        PhraseAnswer(
            translation: NA.t('okanewokifusuru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'を'),
              FuriText(text: '寄', furigana: 'き', emphasize: true),
              FuriText(text: '付', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きふ'),
      ]),
  Kanji(
      translation: NA.t('由'),
      kanji: '由',
      onYomi: 'ユ, ユウ',
      kunYomi: 'よし, よ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chikokunoriyuuhanandesuka'),
            phraseParts: [
              FuriText(text: '遅刻', furigana: 'ちこく'),
              FuriText(text: 'の'),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: '由', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'りゆう'),
        PhraseAnswer(
            translation: NA.t('jiyuunajikangahoshii'),
            phraseParts: [
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '由', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'が'),
              FuriText(text: '欲', furigana: 'ほ'),
              FuriText(text: 'しい'),
            ],
            answer: 'じゆう'),
        PhraseAnswer(
            translation: NA.t('kyoutokeiyudeoosakaniiku'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: '経', furigana: 'けい', emphasize: true),
              FuriText(text: '由', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '大阪', furigana: 'おおさか'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'けいゆ'),
      ]),
  Kanji(
      translation: NA.t('説'),
      kanji: '説',
      onYomi: 'セツ, ゼイ',
      kunYomi: 'と(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('setsumeishowoyomu'),
            phraseParts: [
              FuriText(text: '説', furigana: '？', emphasize: true),
              FuriText(text: '明', furigana: 'めい', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'せつめいしょ'),
        PhraseAnswer(
            translation: NA.t('suirishousetsugasukidesu'),
            phraseParts: [
              FuriText(text: '推理', furigana: 'すいり'),
              FuriText(text: '小', furigana: 'しょう', emphasize: true),
              FuriText(text: '説', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'しょうせつ'),
        PhraseAnswer(
            translation: NA.t('oyawosettokusuru'),
            phraseParts: [
              FuriText(text: '親', furigana: 'おや'),
              FuriText(text: 'を'),
              FuriText(text: '説', furigana: '？', emphasize: true),
              FuriText(text: '得', furigana: 'とく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'せっとく'),
      ]),
  Kanji(
      translation: NA.t('優'),
      kanji: '優',
      onYomi: 'ユウ',
      kunYomi: 'やさ(しい), すぐ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sobohatotemoyasashii'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'はとても'),
              FuriText(text: '優', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'やさしい'),
        PhraseAnswer(
            translation: NA.t('kanojohayuumeinajoyuudesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '有名', furigana: 'ゆうめい'),
              FuriText(text: 'な'),
              FuriText(text: '女', furigana: 'じょ', emphasize: true),
              FuriText(text: '優', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'じょゆう'),
        PhraseAnswer(
            translation: NA.t('yuusensekinisuwaru'),
            phraseParts: [
              FuriText(text: '優', furigana: '？', emphasize: true),
              FuriText(text: '先', furigana: 'せん', emphasize: true),
              FuriText(text: '席', furigana: 'せき', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'る'),
            ],
            answer: 'ゆうせんせき'),
      ]),
  Kanji(
      translation: NA.t('夫'),
      kanji: '夫',
      onYomi: 'フ, フウ',
      kunYomi: 'おっと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ottoharyourigasukidesu'),
            phraseParts: [
              FuriText(text: '夫', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'おっと'),
        PhraseAnswer(
            translation: NA.t('daijoubudesuka'),
            phraseParts: [
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '丈', furigana: 'じょう', emphasize: true),
              FuriText(text: '夫', furigana: '？', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'だいじょうぶ'),
        PhraseAnswer(
            translation: NA.t('fuufuderyokousuru'),
            phraseParts: [
              FuriText(text: '夫', furigana: '？', emphasize: true),
              FuriText(text: '婦', furigana: 'ふ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'する'),
            ],
            answer: 'ふうふ'),
      ]),
  Kanji(
      translation: NA.t('収'),
      kanji: '収',
      onYomi: 'シュウ',
      kunYomi: 'おさ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shuunyuugafueta'),
            phraseParts: [
              FuriText(text: '収', furigana: '？', emphasize: true),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えた'),
            ],
            answer: 'しゅうにゅう'),
        PhraseAnswer(
            translation: NA.t('ryoushuushowokudasai'),
            phraseParts: [
              FuriText(text: '領', furigana: 'りょう', emphasize: true),
              FuriText(text: '収', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'をください'),
            ],
            answer: 'りょうしゅうしょ'),
        PhraseAnswer(
            translation: NA.t('gominokaishuuhagetsuyoubidesu'),
            phraseParts: [
              FuriText(text: 'ごみの'),
              FuriText(text: '回', furigana: 'かい', emphasize: true),
              FuriText(text: '収', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '月曜日', furigana: 'げつようび'),
              FuriText(text: 'です'),
            ],
            answer: 'かいしゅう'),
      ]),
  Kanji(
      translation: NA.t('断'),
      kanji: '断',
      onYomi: 'ダン',
      kunYomi: 'た(つ), ことわ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sasoiwokotowaru'),
            phraseParts: [
              FuriText(text: '誘', furigana: 'さそ'),
              FuriText(text: 'いを'),
              FuriText(text: '断', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ことわる'),
        PhraseAnswer(
            translation: NA.t('oudanhodouwowataru'),
            phraseParts: [
              FuriText(text: '横', furigana: 'おう', emphasize: true),
              FuriText(text: '断', furigana: '？', emphasize: true),
              FuriText(text: '歩', furigana: 'ほ', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'る'),
            ],
            answer: 'おうだんほどう'),
        PhraseAnswer(
            translation: NA.t('saigomadeyudanshinaide'),
            phraseParts: [
              FuriText(text: '最後', furigana: 'さいご'),
              FuriText(text: 'まで'),
              FuriText(text: '油', furigana: 'ゆ', emphasize: true),
              FuriText(text: '断', furigana: '？', emphasize: true),
              FuriText(text: 'しないで'),
            ],
            answer: 'ゆだん'),
      ]),
  Kanji(
      translation: NA.t('違'),
      kanji: '違',
      onYomi: 'イ',
      kunYomi: 'ちが(う), たが(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iiechigaimasu'),
            phraseParts: [
              FuriText(text: 'いいえ、'),
              FuriText(text: '違', furigana: '？', emphasize: true),
              FuriText(text: 'います', emphasize: true),
            ],
            answer: 'ちがいます'),
        PhraseAnswer(
            translation: NA.t('kotaewomachigaeta'),
            phraseParts: [
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えを'),
              FuriText(text: '間', furigana: 'ま', emphasize: true),
              FuriText(text: '違', furigana: '？', emphasize: true),
              FuriText(text: 'えた', emphasize: true),
            ],
            answer: 'まちがえた'),
        PhraseAnswer(
            translation: NA.t('chuushaihanwoshita'),
            phraseParts: [
              FuriText(text: '駐車', furigana: 'ちゅうしゃ'),
              FuriText(text: '違', furigana: '？', emphasize: true),
              FuriText(text: '反', furigana: 'はん', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'いはん'),
      ]),
  Kanji(
      translation: NA.t('消'),
      kanji: '消',
      onYomi: 'ショウ',
      kunYomi: 'き(える), け(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('terebiwokeshite'),
            phraseParts: [
              FuriText(text: 'テレビ', furigana: 'TV'),
              FuriText(text: 'を'),
              FuriText(text: '消', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
            ],
            answer: 'けして'),
        PhraseAnswer(
            translation: NA.t('deetagakieta'),
            phraseParts: [
              FuriText(text: 'データ', furigana: 'data'),
              FuriText(text: 'が'),
              FuriText(text: '消', furigana: '？', emphasize: true),
              FuriText(text: 'えた', emphasize: true),
            ],
            answer: 'きえた'),
        PhraseAnswer(
            translation: NA.t('shouboushagakita'),
            phraseParts: [
              FuriText(text: '消', furigana: '？', emphasize: true),
              FuriText(text: '防', furigana: 'ぼう', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'しょうぼうしゃ'),
      ]),
  Kanji(
      translation: NA.t('神'),
      kanji: '神',
      onYomi: 'シン, ジン',
      kunYomi: 'かみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamisamanionegaisuru'),
            phraseParts: [
              FuriText(text: '神', furigana: '？', emphasize: true),
              FuriText(text: '様', furigana: 'さま', emphasize: true),
              FuriText(text: 'にお'),
              FuriText(text: '願', furigana: 'ねが'),
              FuriText(text: 'いする'),
            ],
            answer: 'かみさま'),
        PhraseAnswer(
            translation: NA.t('jinjadeshashinwotoru'),
            phraseParts: [
              FuriText(text: '神', furigana: '？', emphasize: true),
              FuriText(text: '社', furigana: 'じゃ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '撮', furigana: 'と'),
              FuriText(text: 'る'),
            ],
            answer: 'じんじゃ'),
        PhraseAnswer(
            translation: NA.t('girishashinwawoyomu'),
            phraseParts: [
              FuriText(text: 'ギリシャ', furigana: 'Greek'),
              FuriText(text: '神', furigana: '？', emphasize: true),
              FuriText(text: '話', furigana: 'わ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'しんわ'),
      ]),
  Kanji(
      translation: NA.t('番'),
      kanji: '番',
      onYomi: 'バン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsugihawatashinobandesu'),
            phraseParts: [
              FuriText(text: '次', furigana: 'つぎ'),
              FuriText(text: 'は'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '番', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ばん'),
        PhraseAnswer(
            translation: NA.t('heyanobangouwooshietekudasai'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'の'),
              FuriText(text: '番', furigana: '？', emphasize: true),
              FuriText(text: '号', furigana: 'ごう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'ばんごう'),
        PhraseAnswer(
            translation: NA.t('hitoriderusubanwosuru'),
            phraseParts: [
              FuriText(text: '一人', furigana: 'ひとり'),
              FuriText(text: 'で'),
              FuriText(text: '留', furigana: 'る', emphasize: true),
              FuriText(text: '守', furigana: 'す', emphasize: true),
              FuriText(text: '番', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'るすばん'),
      ]),
  Kanji(
      translation: NA.t('規'),
      kanji: '規',
      onYomi: 'キ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kisokuwomamottekudasai'),
            phraseParts: [
              FuriText(text: '規', furigana: '？', emphasize: true),
              FuriText(text: '則', furigana: 'そく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'ってください'),
            ],
            answer: 'きそく'),
        PhraseAnswer(
            translation: NA.t('shinkitourokuhakochira'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '規', furigana: '？', emphasize: true),
              FuriText(text: '登録', furigana: 'とうろく'),
              FuriText(text: 'はこちら'),
            ],
            answer: 'しんき'),
        PhraseAnswer(
            translation: NA.t('kibonoookiikaisha'),
            phraseParts: [
              FuriText(text: '規', furigana: '？', emphasize: true),
              FuriText(text: '模', furigana: 'ぼ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
              FuriText(text: '会社', furigana: 'かいしゃ'),
            ],
            answer: 'きぼ'),
      ]),
  Kanji(
      translation: NA.t('術'),
      kanji: '術',
      onYomi: 'ジュツ',
      kunYomi: 'すべ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chichigashujutsuwouketa'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'が'),
              FuriText(text: '手', furigana: 'しゅ', emphasize: true),
              FuriText(text: '術', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'けた'),
            ],
            answer: 'しゅじゅつ'),
        PhraseAnswer(
            translation: NA.t('nihonnogijutsuhasugoi'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '技', furigana: 'ぎ', emphasize: true),
              FuriText(text: '術', furigana: '？', emphasize: true),
              FuriText(text: 'はすごい'),
            ],
            answer: 'ぎじゅつ'),
        PhraseAnswer(
            translation: NA.t('geijutsunoakidesune'),
            phraseParts: [
              FuriText(text: '芸', furigana: 'げい', emphasize: true),
              FuriText(text: '術', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '秋', furigana: 'あき'),
              FuriText(text: 'ですね'),
            ],
            answer: 'げいじゅつ'),
      ]),
  Kanji(
      translation: NA.t('備'),
      kanji: '備',
      onYomi: 'ビ',
      kunYomi: 'そな(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryokounojunbiwosuru'),
            phraseParts: [
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'の'),
              FuriText(text: '準', furigana: 'じゅん', emphasize: true),
              FuriText(text: '備', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'じゅんび'),
        PhraseAnswer(
            translation: NA.t('jishinnisonaeru'),
            phraseParts: [
              FuriText(text: '地震', furigana: 'じしん'),
              FuriText(text: 'に'),
              FuriText(text: '備', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'そなえる'),
        PhraseAnswer(
            translation: NA.t('konojimuhasetsubigaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'ジム', furigana: 'gym'),
              FuriText(text: 'は'),
              FuriText(text: '設', furigana: 'せつ', emphasize: true),
              FuriText(text: '備', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'せつび'),
      ]),
  Kanji(
      translation: NA.t('宅'),
      kanji: '宅',
      onYomi: 'タク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseinootakuniukagau'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'のお'),
              FuriText(text: '宅', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '伺', furigana: 'うかが'),
              FuriText(text: 'う'),
            ],
            answer: 'たく'),
        PhraseAnswer(
            translation: NA.t('chichinokitakuhaosoi'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'の'),
              FuriText(text: '帰', furigana: 'き', emphasize: true),
              FuriText(text: '宅', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '遅', furigana: 'おそ'),
              FuriText(text: 'い'),
            ],
            answer: 'きたく'),
        PhraseAnswer(
            translation: NA.t('takuhaibingatodoita'),
            phraseParts: [
              FuriText(text: '宅', furigana: '？', emphasize: true),
              FuriText(text: '配', furigana: 'はい', emphasize: true),
              FuriText(text: '便', furigana: 'びん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'たくはいびん'),
      ]),
  Kanji(
      translation: NA.t('害'),
      kanji: '害',
      onYomi: 'ガイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taifuunohigaigaookii'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'の'),
              FuriText(text: '被', furigana: 'ひ', emphasize: true),
              FuriText(text: '害', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'ひがい'),
        PhraseAnswer(
            translation: NA.t('gaichuuwotaijisuru'),
            phraseParts: [
              FuriText(text: '害', furigana: '？', emphasize: true),
              FuriText(text: '虫', furigana: 'ちゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '退治', furigana: 'たいじ'),
              FuriText(text: 'する'),
            ],
            answer: 'がいちゅう'),
        PhraseAnswer(
            translation: NA.t('tabakohakaradaniyuugaidesu'),
            phraseParts: [
              FuriText(text: 'たばこは'),
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'に'),
              FuriText(text: '有', furigana: 'ゆう', emphasize: true),
              FuriText(text: '害', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ゆうがい'),
      ]),
  Kanji(
      translation: NA.t('配'),
      kanji: '配',
      onYomi: 'ハイ',
      kunYomi: 'くば(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseigapurintowokubaru'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'が'),
              FuriText(text: 'プリント', furigana: 'handout'),
              FuriText(text: 'を'),
              FuriText(text: '配', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'くばる'),
        PhraseAnswer(
            translation: NA.t('hahagashinpaishiteiru'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'が'),
              FuriText(text: '心', furigana: 'しん', emphasize: true),
              FuriText(text: '配', furigana: '？', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'しんぱい'),
        PhraseAnswer(
            translation: NA.t('pizanohaitatsuwotanomu'),
            phraseParts: [
              FuriText(text: 'ピザ', furigana: 'pizza'),
              FuriText(text: 'の'),
              FuriText(text: '配', furigana: '？', emphasize: true),
              FuriText(text: '達', furigana: 'たつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '頼', furigana: 'たの'),
              FuriText(text: 'む'),
            ],
            answer: 'はいたつ'),
      ]),
  Kanji(
      translation: NA.t('警'),
      kanji: '警',
      onYomi: 'ケイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('keisatsuwoyondekudasai'),
            phraseParts: [
              FuriText(text: '警', furigana: '？', emphasize: true),
              FuriText(text: '察', furigana: 'さつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '呼', furigana: 'よ'),
              FuriText(text: 'んでください'),
            ],
            answer: 'けいさつ'),
        PhraseAnswer(
            translation: NA.t('ooamekeihougadeteiru'),
            phraseParts: [
              FuriText(text: '大雨', furigana: 'おおあめ'),
              FuriText(text: '警', furigana: '？', emphasize: true),
              FuriText(text: '報', furigana: 'ほう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'ている'),
            ],
            answer: 'けいほう'),
        PhraseAnswer(
            translation: NA.t('keibiingatatteiru'),
            phraseParts: [
              FuriText(text: '警', furigana: '？', emphasize: true),
              FuriText(text: '備', furigana: 'び', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '立', furigana: 'た'),
              FuriText(text: 'っている'),
            ],
            answer: 'けいびいん'),
      ]),
  Kanji(
      translation: NA.t('育'),
      kanji: '育',
      onYomi: 'イク',
      kunYomi: 'そだ(つ), そだ(てる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kodomowosodateru'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'を'),
              FuriText(text: '育', furigana: '？', emphasize: true),
              FuriText(text: 'てる', emphasize: true),
            ],
            answer: 'そだてる'),
        PhraseAnswer(
            translation: NA.t('yasaigayokusodatsu'),
            phraseParts: [
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'がよく'),
              FuriText(text: '育', furigana: '？', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
            ],
            answer: 'そだつ'),
        PhraseAnswer(
            translation: NA.t('taiikukandebasukewosuru'),
            phraseParts: [
              FuriText(text: '体', furigana: 'たい', emphasize: true),
              FuriText(text: '育', furigana: '？', emphasize: true),
              FuriText(text: '館', furigana: 'かん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'バスケ', furigana: 'basketball'),
              FuriText(text: 'をする'),
            ],
            answer: 'たいいくかん'),
      ]),
  Kanji(
      translation: NA.t('席'),
      kanji: '席',
      onYomi: 'セキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('otoshiyorinisekiwoyuzuru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '年寄', furigana: 'としよ'),
              FuriText(text: 'りに'),
              FuriText(text: '席', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '譲', furigana: 'ゆず'),
              FuriText(text: 'る'),
            ],
            answer: 'せき'),
        PhraseAnswer(
            translation: NA.t('kaiginishussekisuru'),
            phraseParts: [
              FuriText(text: '会議', furigana: 'かいぎ'),
              FuriText(text: 'に'),
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '席', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しゅっせき'),
        PhraseAnswer(
            translation: NA.t('kazedekessekishita'),
            phraseParts: [
              FuriText(text: '風邪', furigana: 'かぜ'),
              FuriText(text: 'で'),
              FuriText(text: '欠', furigana: 'けっ', emphasize: true),
              FuriText(text: '席', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'けっせき'),
      ]),
  Kanji(
      translation: NA.t('訪'),
      kanji: '訪',
      onYomi: 'ホウ',
      kunYomi: 'たず(ねる), おとず(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoutowootozureta'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: 'を'),
              FuriText(text: '訪', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'おとずれた'),
        PhraseAnswer(
            translation: NA.t('mukashinotomodachiwotazuneta'),
            phraseParts: [
              FuriText(text: '昔', furigana: 'むかし'),
              FuriText(text: 'の'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'を'),
              FuriText(text: '訪', furigana: '？', emphasize: true),
              FuriText(text: 'ねた', emphasize: true),
            ],
            answer: 'たずねた'),
        PhraseAnswer(
            translation: NA.t('kateihoumonnohidesu'),
            phraseParts: [
              FuriText(text: '家庭', furigana: 'かてい'),
              FuriText(text: '訪', furigana: '？', emphasize: true),
              FuriText(text: '問', furigana: 'もん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'です'),
            ],
            answer: 'ほうもん'),
      ]),
  Kanji(
      translation: NA.t('乗'),
      kanji: '乗',
      onYomi: 'ジョウ, ショウ',
      kunYomi: 'の(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mainichibasuninoru'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: 'バス', furigana: 'bus'),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'のる'),
        PhraseAnswer(
            translation: NA.t('norikaegaooi'),
            phraseParts: [
              FuriText(text: '乗', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '換', furigana: 'か', emphasize: true),
              FuriText(text: 'え', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'のりかえ'),
        PhraseAnswer(
            translation: NA.t('joushakenwokau'),
            phraseParts: [
              FuriText(text: '乗', furigana: '？', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: '券', furigana: 'けん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'じょうしゃけん'),
      ]),
  Kanji(
      translation: NA.t('残'),
      kanji: '残',
      onYomi: 'ザン',
      kunYomi: 'のこ(る), のこ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gohanwonokosanaide'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '残', furigana: '？', emphasize: true),
              FuriText(text: 'さないで', emphasize: true),
            ],
            answer: 'のこさないで'),
        PhraseAnswer(
            translation: NA.t('sorehazannendesune'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '残', furigana: '？', emphasize: true),
              FuriText(text: '念', furigana: 'ねん', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'ざんねん'),
        PhraseAnswer(
            translation: NA.t('shukudaigamadanokotteiru'),
            phraseParts: [
              FuriText(text: '宿題', furigana: 'しゅくだい'),
              FuriText(text: 'がまだ'),
              FuriText(text: '残', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'のこって'),
      ]),
  Kanji(
      translation: NA.t('想'),
      kanji: '想',
      onYomi: 'ソウ, ソ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('risounoiewomitsuketa'),
            phraseParts: [
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: '想', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'つけた'),
            ],
            answer: 'りそう'),
        PhraseAnswer(
            translation: NA.t('souzoumodekinai'),
            phraseParts: [
              FuriText(text: '想', furigana: '？', emphasize: true),
              FuriText(text: '像', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'もできない'),
            ],
            answer: 'そうぞう'),
        PhraseAnswer(
            translation: NA.t('honnokansouwokaku'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'の'),
              FuriText(text: '感', furigana: 'かん', emphasize: true),
              FuriText(text: '想', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'かんそう'),
      ]),
  Kanji(
      translation: NA.t('声'),
      kanji: '声',
      onYomi: 'セイ, ショウ',
      kunYomi: 'こえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koegachiisakutekikoenai'),
            phraseParts: [
              FuriText(text: '声', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '小', furigana: 'ちい'),
              FuriText(text: 'さくて'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'こえない'),
            ],
            answer: 'こえ'),
        PhraseAnswer(
            translation: NA.t('oogoedeutau'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '声', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'う'),
            ],
            answer: 'おおごえ'),
        PhraseAnswer(
            translation: NA.t('douganoonseigadenai'),
            phraseParts: [
              FuriText(text: '動画', furigana: 'どうが'),
              FuriText(text: 'の'),
              FuriText(text: '音', furigana: 'おん', emphasize: true),
              FuriText(text: '声', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'ない'),
            ],
            answer: 'おんせい'),
      ]),
  Kanji(
      translation: NA.t('助'),
      kanji: '助',
      onYomi: 'ジョ',
      kunYomi: 'たす(ける), たす(かる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('darekatasukete'),
            phraseParts: [
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'か'),
              FuriText(text: '助', furigana: '？', emphasize: true),
              FuriText(text: 'けて', emphasize: true),
              FuriText(text: '！'),
            ],
            answer: 'たすけて'),
        PhraseAnswer(
            translation: NA.t('joshusekinisuwaru'),
            phraseParts: [
              FuriText(text: '助', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'しゅ', emphasize: true),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'る'),
            ],
            answer: 'じょしゅ'),
        PhraseAnswer(
            translation: NA.t('hontounitasukarimashita'),
            phraseParts: [
              FuriText(text: '本当', furigana: 'ほんとう'),
              FuriText(text: 'に'),
              FuriText(text: '助', furigana: '？', emphasize: true),
              FuriText(text: 'かりました', emphasize: true),
            ],
            answer: 'たすかりました'),
      ]),
  Kanji(
      translation: NA.t('労'),
      kanji: '労',
      onYomi: 'ロウ',
      kunYomi: 'いたわ(る), ねぎら(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oyanikurouwokaketa'),
            phraseParts: [
              FuriText(text: '親', furigana: 'おや'),
              FuriText(text: 'に'),
              FuriText(text: '苦', furigana: 'く', emphasize: true),
              FuriText(text: '労', furigana: '？', emphasize: true),
              FuriText(text: 'をかけた'),
            ],
            answer: 'くろう'),
        PhraseAnswer(
            translation: NA.t('roudoujikanganagai'),
            phraseParts: [
              FuriText(text: '労', furigana: '？', emphasize: true),
              FuriText(text: '働', furigana: 'どう', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'が'),
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
            ],
            answer: 'ろうどう'),
        PhraseAnswer(
            translation: NA.t('karoudetaoreta'),
            phraseParts: [
              FuriText(text: '過', furigana: 'か', emphasize: true),
              FuriText(text: '労', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '倒', furigana: 'たお'),
              FuriText(text: 'れた'),
            ],
            answer: 'かろう'),
      ]),
  Kanji(
      translation: NA.t('例'),
      kanji: '例',
      onYomi: 'レイ',
      kunYomi: 'たと(えば)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tatoebadonnashigoto'),
            phraseParts: [
              FuriText(text: '例', furigana: '？', emphasize: true),
              FuriText(text: 'えば', emphasize: true),
              FuriText(text: '、どんな'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: '？'),
            ],
            answer: 'たとえば'),
        PhraseAnswer(
            translation: NA.t('reiwomisetekudasai'),
            phraseParts: [
              FuriText(text: '例', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'せてください'),
            ],
            answer: 'れい'),
        PhraseAnswer(
            translation: NA.t('reigaihaarimasen'),
            phraseParts: [
              FuriText(text: '例', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: 'はありません'),
            ],
            answer: 'れいがい'),
      ]),
  Kanji(
      translation: NA.t('然'),
      kanji: '然',
      onYomi: 'ゼン, ネン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shizenwomamorou'),
            phraseParts: [
              FuriText(text: '自', furigana: 'し', emphasize: true),
              FuriText(text: '然', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'ろう'),
            ],
            answer: 'しぜん'),
        PhraseAnswer(
            translation: NA.t('totsuzenamegafuridashita'),
            phraseParts: [
              FuriText(text: '突', furigana: 'とつ', emphasize: true),
              FuriText(text: '然', furigana: '？', emphasize: true),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: 'ふ'),
              FuriText(text: 'り'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'した'),
            ],
            answer: 'とつぜん'),
        PhraseAnswer(
            translation: NA.t('tennenonsennihairu'),
            phraseParts: [
              FuriText(text: '天', furigana: 'てん', emphasize: true),
              FuriText(text: '然', furigana: '？', emphasize: true),
              FuriText(text: '温泉', furigana: 'おんせん'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'てんねん'),
      ]),
  Kanji(
      translation: NA.t('限'),
      kanji: '限',
      onYomi: 'ゲン',
      kunYomi: 'かぎ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kikangenteinoajidesu'),
            phraseParts: [
              FuriText(text: '期間', furigana: 'きかん'),
              FuriText(text: '限', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '味', furigana: 'あじ'),
              FuriText(text: 'です'),
            ],
            answer: 'げんてい'),
        PhraseAnswer(
            translation: NA.t('jikangakagirareteiru'),
            phraseParts: [
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'が'),
              FuriText(text: '限', furigana: '？', emphasize: true),
              FuriText(text: 'られて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'かぎられて'),
        PhraseAnswer(
            translation: NA.t('mongenhajuujidesu'),
            phraseParts: [
              FuriText(text: '門', furigana: 'もん', emphasize: true),
              FuriText(text: '限', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '十時', furigana: 'じゅうじ'),
              FuriText(text: 'です'),
            ],
            answer: 'もんげん'),
      ]),
  Kanji(
      translation: NA.t('追'),
      kanji: '追',
      onYomi: 'ツイ',
      kunYomi: 'お(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('inuganekowooikakeru'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'が'),
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'を'),
              FuriText(text: '追', furigana: '？', emphasize: true),
              FuriText(text: 'いかける', emphasize: true),
            ],
            answer: 'おいかける'),
        PhraseAnswer(
            translation: NA.t('yumewoou'),
            phraseParts: [
              FuriText(text: '夢', furigana: 'ゆめ'),
              FuriText(text: 'を'),
              FuriText(text: '追', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'おう'),
        PhraseAnswer(
            translation: NA.t('nomimonowotsuikasuru'),
            phraseParts: [
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'み'),
              FuriText(text: '物', furigana: 'もの'),
              FuriText(text: 'を'),
              FuriText(text: '追', furigana: '？', emphasize: true),
              FuriText(text: '加', furigana: 'か', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ついか'),
      ]),
  Kanji(
      translation: NA.t('商'),
      kanji: '商',
      onYomi: 'ショウ',
      kunYomi: 'あきな(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shoutengaiwoaruku'),
            phraseParts: [
              FuriText(text: '商', furigana: '？', emphasize: true),
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: '街', furigana: 'がい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'しょうてんがい'),
        PhraseAnswer(
            translation: NA.t('chichihashoubaiwoshiteiru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '商', furigana: '？', emphasize: true),
              FuriText(text: '売', furigana: 'ばい', emphasize: true),
              FuriText(text: 'をしている'),
            ],
            answer: 'しょうばい'),
        PhraseAnswer(
            translation: NA.t('shinshouhinwotamesu'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '商', furigana: '？', emphasize: true),
              FuriText(text: '品', furigana: 'ひん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '試', furigana: 'ため'),
              FuriText(text: 'す'),
            ],
            answer: 'しんしょうひん'),
      ]),
  Kanji(
      translation: NA.t('葉'),
      kanji: '葉',
      onYomi: 'ヨウ',
      kunYomi: 'は',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('akihakinohagaochiru'),
            phraseParts: [
              FuriText(text: '秋', furigana: 'あき'),
              FuriText(text: 'は'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'の'),
              FuriText(text: '葉', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '落', furigana: 'お'),
              FuriText(text: 'ちる'),
            ],
            answer: 'は'),
        PhraseAnswer(
            translation: NA.t('atarashiikotobawooboeru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '言', furigana: 'こと', emphasize: true),
              FuriText(text: '葉', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: 'おぼ'),
              FuriText(text: 'える'),
            ],
            answer: 'ことば'),
        PhraseAnswer(
            translation: NA.t('kyoutonokouyouhakireidesu'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: 'の'),
              FuriText(text: '紅', furigana: 'こう', emphasize: true),
              FuriText(text: '葉', furigana: '？', emphasize: true),
              FuriText(text: 'はきれいです'),
            ],
            answer: 'こうよう'),
      ]),
  Kanji(
      translation: NA.t('伝'),
      kanji: '伝',
      onYomi: 'デン',
      kunYomi: 'つた(わる), つた(える), つた(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minasanniyoroshikuotsutaekudasai'),
            phraseParts: [
              FuriText(text: '皆', furigana: 'みな'),
              FuriText(text: 'さんによろしくお'),
              FuriText(text: '伝', furigana: '？', emphasize: true),
              FuriText(text: 'え', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'つたえ'),
        PhraseAnswer(
            translation: NA.t('kimochigatsutawaru'),
            phraseParts: [
              FuriText(text: '気持', furigana: 'きも'),
              FuriText(text: 'ちが'),
              FuriText(text: '伝', furigana: '？', emphasize: true),
              FuriText(text: 'わる', emphasize: true),
            ],
            answer: 'つたわる'),
        PhraseAnswer(
            translation: NA.t('dentouwomamoru'),
            phraseParts: [
              FuriText(text: '伝', furigana: '？', emphasize: true),
              FuriText(text: '統', furigana: 'とう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'でんとう'),
      ]),
  Kanji(
      translation: NA.t('働'),
      kanji: '働',
      onYomi: 'ドウ',
      kunYomi: 'はたら(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('byouindehataraiteimasu'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'はたらいて'),
        PhraseAnswer(
            translation: NA.t('uchihatomobatarakidesu'),
            phraseParts: [
              FuriText(text: 'うちは'),
              FuriText(text: '共', furigana: 'とも', emphasize: true),
              FuriText(text: '働', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ともばたらき'),
        PhraseAnswer(
            translation: NA.t('roudoujoukenwokakuninsuru'),
            phraseParts: [
              FuriText(text: '労', furigana: 'ろう', emphasize: true),
              FuriText(text: '働', furigana: '？', emphasize: true),
              FuriText(text: '条件', furigana: 'じょうけん'),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'ろうどう'),
      ]),
  Kanji(
      translation: NA.t('形'),
      kanji: '形',
      onYomi: 'ケイ, ギョウ',
      kunYomi: 'かた, かたち, なり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('haatonokatachinokukkii'),
            phraseParts: [
              FuriText(text: 'ハート', furigana: 'heart'),
              FuriText(text: 'の'),
              FuriText(text: '形', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'クッキー', furigana: 'cookie'),
            ],
            answer: 'かたち'),
        PhraseAnswer(
            translation: NA.t('musumehaningyoudeasobu'),
            phraseParts: [
              FuriText(text: '娘', furigana: 'むすめ'),
              FuriText(text: 'は'),
              FuriText(text: '人', furigana: 'にん', emphasize: true),
              FuriText(text: '形', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'にんぎょう'),
        PhraseAnswer(
            translation: NA.t('sankakukeiwokaku'),
            phraseParts: [
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '角', furigana: 'かく', emphasize: true),
              FuriText(text: '形', furigana: '？', emphasize: true),
              FuriText(text: 'をかく'),
            ],
            answer: 'さんかくけい'),
      ]),
  Kanji(
      translation: NA.t('景'),
      kanji: '景',
      onYomi: 'ケイ, ケ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iikeshikidesune'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '景', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'しき', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'けしき'),
        PhraseAnswer(
            translation: NA.t('yakeiwominiikou'),
            phraseParts: [
              FuriText(text: '夜', furigana: 'や', emphasize: true),
              FuriText(text: '景', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'やけい'),
        PhraseAnswer(
            translation: NA.t('keikigawarui'),
            phraseParts: [
              FuriText(text: '景', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'い'),
            ],
            answer: 'けいき'),
      ]),
  Kanji(
      translation: NA.t('落'),
      kanji: '落',
      onYomi: 'ラク',
      kunYomi: 'お(ちる), お(とす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saifuwootoshita'),
            phraseParts: [
              FuriText(text: '財布', furigana: 'さいふ'),
              FuriText(text: 'を'),
              FuriText(text: '落', furigana: '？', emphasize: true),
              FuriText(text: 'とした', emphasize: true),
            ],
            answer: 'おとした'),
        PhraseAnswer(
            translation: NA.t('kaidankaraochita'),
            phraseParts: [
              FuriText(text: '階段', furigana: 'かいだん'),
              FuriText(text: 'から'),
              FuriText(text: '落', furigana: '？', emphasize: true),
              FuriText(text: 'ちた', emphasize: true),
            ],
            answer: 'おちた'),
        PhraseAnswer(
            translation: NA.t('kabenirakugakiwosuru'),
            phraseParts: [
              FuriText(text: '壁', furigana: 'かべ'),
              FuriText(text: 'に'),
              FuriText(text: '落', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'が', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'らくがき'),
      ]),
  Kanji(
      translation: NA.t('退'),
      kanji: '退',
      onYomi: 'タイ',
      kunYomi: 'しりぞ(く), ひ(く), の(ける), ど(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taiinomedetou'),
            phraseParts: [
              FuriText(text: '退', furigana: '？', emphasize: true),
              FuriText(text: '院', furigana: 'いん', emphasize: true),
              FuriText(text: 'おめでとう'),
            ],
            answer: 'たいいん'),
        PhraseAnswer(
            translation: NA.t('taikutsunaeigadatta'),
            phraseParts: [
              FuriText(text: '退', furigana: '？', emphasize: true),
              FuriText(text: '屈', furigana: 'くつ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'だった'),
            ],
            answer: 'たいくつ'),
        PhraseAnswer(
            translation: NA.t('senshuwointaisuru'),
            phraseParts: [
              FuriText(text: '選手', furigana: 'せんしゅ'),
              FuriText(text: 'を'),
              FuriText(text: '引', furigana: 'いん', emphasize: true),
              FuriText(text: '退', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いんたい'),
      ]),
  Kanji(
      translation: NA.t('頭'),
      kanji: '頭',
      onYomi: 'トウ, ズ, ト',
      kunYomi: 'あたま, かしら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanojohaatamagaii'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '頭', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'あたま'),
        PhraseAnswer(
            translation: NA.t('asakarazutsuugasuru'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: 'から'),
              FuriText(text: '頭', furigana: '？', emphasize: true),
              FuriText(text: '痛', furigana: 'つう', emphasize: true),
              FuriText(text: 'がする'),
            ],
            answer: 'ずつう'),
        PhraseAnswer(
            translation: NA.t('retsunosentouninarabu'),
            phraseParts: [
              FuriText(text: '列', furigana: 'れつ'),
              FuriText(text: 'の'),
              FuriText(text: '先', furigana: 'せん', emphasize: true),
              FuriText(text: '頭', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '並', furigana: 'なら'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'せんとう'),
      ]),
  Kanji(
      translation: NA.t('負'),
      kanji: '負',
      onYomi: 'フ',
      kunYomi: 'ま(ける), お(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shiainimaketa'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'に'),
              FuriText(text: '負', furigana: '？', emphasize: true),
              FuriText(text: 'けた', emphasize: true),
            ],
            answer: 'まけた'),
        PhraseAnswer(
            translation: NA.t('karadanifutangakakaru'),
            phraseParts: [
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'に'),
              FuriText(text: '負', furigana: '？', emphasize: true),
              FuriText(text: '担', furigana: 'たん', emphasize: true),
              FuriText(text: 'がかかる'),
            ],
            answer: 'ふたん'),
        PhraseAnswer(
            translation: NA.t('jankendeshoubushiyou'),
            phraseParts: [
              FuriText(text: 'じゃんけんで'),
              FuriText(text: '勝', furigana: 'しょう', emphasize: true),
              FuriText(text: '負', furigana: '？', emphasize: true),
              FuriText(text: 'しよう'),
            ],
            answer: 'しょうぶ'),
      ]),
  Kanji(
      translation: NA.t('渡'),
      kanji: '渡',
      onYomi: 'ト',
      kunYomi: 'わた(る), わた(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hashiwowataru'),
            phraseParts: [
              FuriText(text: '橋', furigana: 'はし'),
              FuriText(text: 'を'),
              FuriText(text: '渡', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'わたる'),
        PhraseAnswer(
            translation: NA.t('tegamiwowatasu'),
            phraseParts: [
              FuriText(text: '手紙', furigana: 'てがみ'),
              FuriText(text: 'を'),
              FuriText(text: '渡', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'わたす'),
        PhraseAnswer(
            translation: NA.t('kaigaihenotokougafueta'),
            phraseParts: [
              FuriText(text: '海外', furigana: 'かいがい'),
              FuriText(text: 'への'),
              FuriText(text: '渡', furigana: '？', emphasize: true),
              FuriText(text: '航', furigana: 'こう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えた'),
            ],
            answer: 'とこう'),
      ]),
  Kanji(
      translation: NA.t('失'),
      kanji: '失',
      onYomi: 'シツ',
      kunYomi: 'うしな(う), う(せる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shigotowoushinatta'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'を'),
              FuriText(text: '失', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'うしなった'),
        PhraseAnswer(
            translation: NA.t('osakinishitsureishimasu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '先', furigana: 'さき'),
              FuriText(text: 'に'),
              FuriText(text: '失', furigana: '？', emphasize: true),
              FuriText(text: '礼', furigana: 'れい', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'しつれい'),
        PhraseAnswer(
            translation: NA.t('shippaishitemodaijoubu'),
            phraseParts: [
              FuriText(text: '失', furigana: '？', emphasize: true),
              FuriText(text: '敗', furigana: 'ぱい', emphasize: true),
              FuriText(text: 'しても'),
              FuriText(text: '大丈夫', furigana: 'だいじょうぶ'),
            ],
            answer: 'しっぱい'),
      ]),
  Kanji(
      translation: NA.t('差'),
      kanji: '差',
      onYomi: 'サ',
      kunYomi: 'さ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kasawosasu'),
            phraseParts: [
              FuriText(text: '傘', furigana: 'かさ'),
              FuriText(text: 'を'),
              FuriText(text: '差', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'さす'),
        PhraseAnswer(
            translation: NA.t('nihontonojisahananjikandesuka'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'との'),
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: '差', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時間', furigana: 'なんじかん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'じさ'),
        PhraseAnswer(
            translation: NA.t('sabetsuwonakushitai'),
            phraseParts: [
              FuriText(text: '差', furigana: '？', emphasize: true),
              FuriText(text: '別', furigana: 'べつ', emphasize: true),
              FuriText(text: 'をなくしたい'),
            ],
            answer: 'さべつ'),
      ]),
  Kanji(
      translation: NA.t('末'),
      kanji: '末',
      onYomi: 'マツ',
      kunYomi: 'すえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihasuekkodesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '末', furigana: '？', emphasize: true),
              FuriText(text: 'っ', emphasize: true),
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'すえっこ'),
        PhraseAnswer(
            translation: NA.t('nenmatsuhaisogashii'),
            phraseParts: [
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '末', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '忙', furigana: 'いそが'),
              FuriText(text: 'しい'),
            ],
            answer: 'ねんまつ'),
        PhraseAnswer(
            translation: NA.t('yachinhagetsumatsuniharau'),
            phraseParts: [
              FuriText(text: '家賃', furigana: 'やちん'),
              FuriText(text: 'は'),
              FuriText(text: '月', furigana: 'げつ', emphasize: true),
              FuriText(text: '末', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '払', furigana: 'はら'),
              FuriText(text: 'う'),
            ],
            answer: 'げつまつ'),
      ]),
  Kanji(
      translation: NA.t('守'),
      kanji: '守',
      onYomi: 'シュ, ス',
      kunYomi: 'まも(る), もり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('himitsuwomamoru'),
            phraseParts: [
              FuriText(text: '秘密', furigana: 'ひみつ'),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'まもる'),
        PhraseAnswer(
            translation: NA.t('chichihaimarusudesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: '留', furigana: 'る', emphasize: true),
              FuriText(text: '守', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'るす'),
        PhraseAnswer(
            translation: NA.t('konochiimuhashubigaumai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'チーム', furigana: 'team'),
              FuriText(text: 'は'),
              FuriText(text: '守', furigana: '？', emphasize: true),
              FuriText(text: '備', furigana: 'び', emphasize: true),
              FuriText(text: 'がうまい'),
            ],
            answer: 'しゅび'),
      ]),
  Kanji(
      translation: NA.t('若'),
      kanji: '若',
      onYomi: 'ジャク',
      kunYomi: 'わか(い), も(し)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('wakaitokihayaseteita'),
            phraseParts: [
              FuriText(text: '若', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '時', furigana: 'とき'),
              FuriText(text: 'は'),
              FuriText(text: '痩', furigana: 'や'),
              FuriText(text: 'せていた'),
            ],
            answer: 'わかい'),
        PhraseAnswer(
            translation: NA.t('shibuyahawakamononomachidesu'),
            phraseParts: [
              FuriText(text: '渋谷', furigana: 'しぶや'),
              FuriText(text: 'は'),
              FuriText(text: '若', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'もの', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '街', furigana: 'まち'),
              FuriText(text: 'です'),
            ],
            answer: 'わかもの'),
        PhraseAnswer(
            translation: NA.t('toshiyoriwakakumieru'),
            phraseParts: [
              FuriText(text: '年', furigana: 'とし'),
              FuriText(text: 'より'),
              FuriText(text: '若', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'わかく'),
      ]),
  Kanji(
      translation: NA.t('種'),
      kanji: '種',
      onYomi: 'シュ',
      kunYomi: 'たね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanihananotanewomaku'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'の'),
              FuriText(text: '種', furigana: '？', emphasize: true),
              FuriText(text: 'をまく'),
            ],
            answer: 'たね'),
        PhraseAnswer(
            translation: NA.t('pannoshuruigaooi'),
            phraseParts: [
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'の'),
              FuriText(text: '種', furigana: '？', emphasize: true),
              FuriText(text: '類', furigana: 'るい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'しゅるい'),
        PhraseAnswer(
            translation: NA.t('korehaatarashiihinshunoichigodesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '品', furigana: 'ひん', emphasize: true),
              FuriText(text: '種', furigana: '？', emphasize: true),
              FuriText(text: 'のいちごです'),
            ],
            answer: 'ひんしゅ'),
      ]),
  Kanji(
      translation: NA.t('美'),
      kanji: '美',
      onYomi: 'ビ, ミ',
      kunYomi: 'うつく(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nanteutsukushiihanadeshou'),
            phraseParts: [
              FuriText(text: 'なんて'),
              FuriText(text: '美', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'でしょう'),
            ],
            answer: 'うつくしい'),
        PhraseAnswer(
            translation: NA.t('oneesanhabijindesune'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '姉', furigana: 'ねえ'),
              FuriText(text: 'さんは'),
              FuriText(text: '美', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'びじん'),
        PhraseAnswer(
            translation: NA.t('bijutsunojugyougasukidesu'),
            phraseParts: [
              FuriText(text: '美', furigana: '？', emphasize: true),
              FuriText(text: '術', furigana: 'じゅつ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'びじゅつ'),
      ]),
  Kanji(
      translation: NA.t('命'),
      kanji: '命',
      onYomi: 'メイ, ミョウ',
      kunYomi: 'いのち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ishagainochiwosukutta'),
            phraseParts: [
              FuriText(text: '医者', furigana: 'いしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '命', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '救', furigana: 'すく'),
              FuriText(text: 'った'),
            ],
            answer: 'いのち'),
        PhraseAnswer(
            translation: NA.t('isshoukenmeihataraku'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '生', furigana: 'しょう', emphasize: true),
              FuriText(text: '懸', furigana: 'けん', emphasize: true),
              FuriText(text: '命', furigana: '？', emphasize: true),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'いっしょうけんめい'),
        PhraseAnswer(
            translation: NA.t('inunojumyouhamijikai'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'の'),
              FuriText(text: '寿', furigana: 'じゅ', emphasize: true),
              FuriText(text: '命', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '短', furigana: 'みじか'),
              FuriText(text: 'い'),
            ],
            answer: 'じゅみょう'),
      ]),
  Kanji(
      translation: NA.t('福'),
      kanji: '福',
      onYomi: 'フク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koufukunajinseiwookuru'),
            phraseParts: [
              FuriText(text: '幸', furigana: 'こう', emphasize: true),
              FuriText(text: '福', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人生', furigana: 'じんせい'),
              FuriText(text: 'を'),
              FuriText(text: '送', furigana: 'おく'),
              FuriText(text: 'る'),
            ],
            answer: 'こうふく'),
        PhraseAnswer(
            translation: NA.t('oshougatsunifukubukurowokau'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '正月', furigana: 'しょうがつ'),
              FuriText(text: 'に'),
              FuriText(text: '福', furigana: '？', emphasize: true),
              FuriText(text: '袋', furigana: 'ぶくろ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ふくぶくろ'),
        PhraseAnswer(
            translation: NA.t('fukuokanoraamenhaoishii'),
            phraseParts: [
              FuriText(text: '福', furigana: '？', emphasize: true),
              FuriText(text: '岡', furigana: 'おか', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ラーメン', furigana: 'ramen'),
              FuriText(text: 'はおいしい'),
            ],
            answer: 'ふくおか'),
      ]),
  Kanji(
      translation: NA.t('望'),
      kanji: '望',
      onYomi: 'ボウ',
      kunYomi: 'のぞ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sekainoheiwawonozomu'),
            phraseParts: [
              FuriText(text: '世界', furigana: 'せかい'),
              FuriText(text: 'の'),
              FuriText(text: '平和', furigana: 'へいわ'),
              FuriText(text: 'を'),
              FuriText(text: '望', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'のぞむ'),
        PhraseAnswer(
            translation: NA.t('kibouwosutenaide'),
            phraseParts: [
              FuriText(text: '希', furigana: 'き', emphasize: true),
              FuriText(text: '望', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '捨', furigana: 'す'),
              FuriText(text: 'てないで'),
            ],
            answer: 'きぼう'),
        PhraseAnswer(
            translation: NA.t('karenihashitsuboushita'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'には'),
              FuriText(text: '失', furigana: 'しつ', emphasize: true),
              FuriText(text: '望', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しつぼう'),
      ]),
  Kanji(
      translation: NA.t('非'),
      kanji: '非',
      onYomi: 'ヒ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hijounizannendesu'),
            phraseParts: [
              FuriText(text: '非', furigana: '？', emphasize: true),
              FuriText(text: '常', furigana: 'じょう', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '残念', furigana: 'ざんねん'),
              FuriText(text: 'です'),
            ],
            answer: 'ひじょうに'),
        PhraseAnswer(
            translation: NA.t('zehiasobinikitekudasai'),
            phraseParts: [
              FuriText(text: '是', furigana: 'ぜ', emphasize: true),
              FuriText(text: '非', furigana: '？', emphasize: true),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'びに'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'てください'),
            ],
            answer: 'ぜひ'),
        PhraseAnswer(
            translation: NA.t('konopeejihahikoukaidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'ページ', furigana: 'page'),
              FuriText(text: 'は'),
              FuriText(text: '非', furigana: '？', emphasize: true),
              FuriText(text: '公', furigana: 'こう', emphasize: true),
              FuriText(text: '開', furigana: 'かい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ひこうかい'),
      ]),
  Kanji(
      translation: NA.t('観'),
      kanji: '観',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kankoudekimashita'),
            phraseParts: [
              FuriText(text: '観', furigana: '？', emphasize: true),
              FuriText(text: '光', furigana: 'こう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'ました'),
            ],
            answer: 'かんこう'),
        PhraseAnswer(
            translation: NA.t('kankyakugahakushusuru'),
            phraseParts: [
              FuriText(text: '観', furigana: '？', emphasize: true),
              FuriText(text: '客', furigana: 'きゃく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '拍手', furigana: 'はくしゅ'),
              FuriText(text: 'する'),
            ],
            answer: 'かんきゃく'),
        PhraseAnswer(
            translation: NA.t('ariwokansatsusuru'),
            phraseParts: [
              FuriText(text: 'アリ', furigana: 'ant'),
              FuriText(text: 'を'),
              FuriText(text: '観', furigana: '？', emphasize: true),
              FuriText(text: '察', furigana: 'さつ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かんさつ'),
      ]),
  Kanji(
      translation: NA.t('察'),
      kanji: '察',
      onYomi: 'サツ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('keisatsushohadokodesuka'),
            phraseParts: [
              FuriText(text: '警', furigana: 'けい', emphasize: true),
              FuriText(text: '察', furigana: '？', emphasize: true),
              FuriText(text: '署', furigana: 'しょ', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'けいさつしょ'),
        PhraseAnswer(
            translation: NA.t('ishanoshinsatsuwoukeru'),
            phraseParts: [
              FuriText(text: '医者', furigana: 'いしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '診', furigana: 'しん', emphasize: true),
              FuriText(text: '察', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'しんさつ'),
        PhraseAnswer(
            translation: NA.t('hoshiwokansatsusurunogasukidesu'),
            phraseParts: [
              FuriText(text: '星', furigana: 'ほし'),
              FuriText(text: 'を'),
              FuriText(text: '観', furigana: 'かん', emphasize: true),
              FuriText(text: '察', furigana: '？', emphasize: true),
              FuriText(text: 'するのが'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'かんさつ'),
      ]),
  Kanji(
      translation: NA.t('段'),
      kanji: '段',
      onYomi: 'ダン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaidanwotsukau'),
            phraseParts: [
              FuriText(text: '階', furigana: 'かい', emphasize: true),
              FuriText(text: '段', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
            ],
            answer: 'かいだん'),
        PhraseAnswer(
            translation: NA.t('nedangatakasugiru'),
            phraseParts: [
              FuriText(text: '値', furigana: 'ね', emphasize: true),
              FuriText(text: '段', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'すぎる'),
            ],
            answer: 'ねだん'),
        PhraseAnswer(
            translation: NA.t('fudanhananjininemasuka'),
            phraseParts: [
              FuriText(text: '普', furigana: 'ふ', emphasize: true),
              FuriText(text: '段', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'に'),
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'ますか？'),
            ],
            answer: 'ふだん'),
      ]),
  Kanji(
      translation: NA.t('横'),
      kanji: '横',
      onYomi: 'オウ',
      kunYomi: 'よこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashinoyokonisuwatte'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '横', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'って'),
            ],
            answer: 'よこ'),
        PhraseAnswer(
            translation: NA.t('yokohamanisundeimasu'),
            phraseParts: [
              FuriText(text: '横', furigana: '？', emphasize: true),
              FuriText(text: '浜', furigana: 'はま', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'よこはま'),
        PhraseAnswer(
            translation: NA.t('dourowooudansuru'),
            phraseParts: [
              FuriText(text: '道路', furigana: 'どうろ'),
              FuriText(text: 'を'),
              FuriText(text: '横', furigana: '？', emphasize: true),
              FuriText(text: '断', furigana: 'だん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'おうだん'),
      ]),
  Kanji(
      translation: NA.t('深'),
      kanji: '深',
      onYomi: 'シン',
      kunYomi: 'ふか(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokawahafukai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'は'),
              FuriText(text: '深', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'ふかい'),
        PhraseAnswer(
            translation: NA.t('shinyamadehataraita'),
            phraseParts: [
              FuriText(text: '深', furigana: '？', emphasize: true),
              FuriText(text: '夜', furigana: 'や', emphasize: true),
              FuriText(text: 'まで'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'いた'),
            ],
            answer: 'しんや'),
        PhraseAnswer(
            translation: NA.t('yukkurishinkokyuushitekudasai'),
            phraseParts: [
              FuriText(text: 'ゆっくり'),
              FuriText(text: '深', furigana: '？', emphasize: true),
              FuriText(text: '呼', furigana: 'こ', emphasize: true),
              FuriText(text: '吸', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'しんこきゅう'),
      ]),
  Kanji(
      translation: NA.t('申'),
      kanji: '申',
      onYomi: 'シン',
      kunYomi: 'もう(す), さる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tanakatomoushimasu'),
            phraseParts: [
              FuriText(text: '田中', furigana: 'たなか'),
              FuriText(text: 'と'),
              FuriText(text: '申', furigana: '？', emphasize: true),
              FuriText(text: 'します', emphasize: true),
            ],
            answer: 'もうします'),
        PhraseAnswer(
            translation: NA.t('moushikomihaashitamadedesu'),
            phraseParts: [
              FuriText(text: '申', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: '込', furigana: 'こ', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'までです'),
            ],
            answer: 'もうしこみ'),
        PhraseAnswer(
            translation: NA.t('bizawoshinseisuru'),
            phraseParts: [
              FuriText(text: 'ビザ', furigana: 'visa'),
              FuriText(text: 'を'),
              FuriText(text: '申', furigana: '？', emphasize: true),
              FuriText(text: '請', furigana: 'せい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しんせい'),
      ]),
  Kanji(
      translation: NA.t('様'),
      kanji: '様',
      onYomi: 'ヨウ',
      kunYomi: 'さま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('okyakusamakochirahedouzo'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '客', furigana: 'きゃく', emphasize: true),
              FuriText(text: '様', furigana: '？', emphasize: true),
              FuriText(text: '、こちらへどうぞ'),
            ],
            answer: 'きゃくさま'),
        PhraseAnswer(
            translation: NA.t('karenoyousugaokashii'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'の'),
              FuriText(text: '様', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'す', emphasize: true),
              FuriText(text: 'がおかしい'),
            ],
            answer: 'ようす'),
        PhraseAnswer(
            translation: NA.t('hanamoyounoshatsuwokiru'),
            phraseParts: [
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: '模', furigana: 'も', emphasize: true),
              FuriText(text: '様', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'シャツ', furigana: 'shirt'),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'もよう'),
      ]),
  Kanji(
      translation: NA.t('財'),
      kanji: '財',
      onYomi: 'ザイ, サイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saifuwowasureta'),
            phraseParts: [
              FuriText(text: '財', furigana: '？', emphasize: true),
              FuriText(text: '布', furigana: 'ふ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れた'),
            ],
            answer: 'さいふ'),
        PhraseAnswer(
            translation: NA.t('sofunozaisanwowakeru'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'の'),
              FuriText(text: '財', furigana: '？', emphasize: true),
              FuriText(text: '産', furigana: 'さん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '分', furigana: 'わ'),
              FuriText(text: 'ける'),
            ],
            answer: 'ざいさん'),
        PhraseAnswer(
            translation: NA.t('konooterahabunkazaidesu'),
            phraseParts: [
              FuriText(text: 'このお'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'は'),
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '化', furigana: 'か', emphasize: true),
              FuriText(text: '財', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ぶんかざい'),
      ]),
  Kanji(
      translation: NA.t('港'),
      kanji: '港',
      onYomi: 'コウ',
      kunYomi: 'みなと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minatonifunegatsuita'),
            phraseParts: [
              FuriText(text: '港', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '着', furigana: 'つ'),
              FuriText(text: 'いた'),
            ],
            answer: 'みなと'),
        PhraseAnswer(
            translation: NA.t('hayamenikuukounitsuita'),
            phraseParts: [
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'めに'),
              FuriText(text: '空', furigana: 'くう', emphasize: true),
              FuriText(text: '港', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '着', furigana: 'つ'),
              FuriText(text: 'いた'),
            ],
            answer: 'くうこう'),
        PhraseAnswer(
            translation: NA.t('koubehaminatomachidesu'),
            phraseParts: [
              FuriText(text: '神戸', furigana: 'こうべ'),
              FuriText(text: 'は'),
              FuriText(text: '港', furigana: '？', emphasize: true),
              FuriText(text: '町', furigana: 'まち', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'みなとまち'),
      ]),
  Kanji(
      translation: NA.t('識'),
      kanji: '識',
      onYomi: 'シキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chichihakurumanochishikigaaru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'の'),
              FuriText(text: '知', furigana: 'ち', emphasize: true),
              FuriText(text: '識', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ちしき'),
        PhraseAnswer(
            translation: NA.t('sonnanojoushikidayo'),
            phraseParts: [
              FuriText(text: 'そんなの'),
              FuriText(text: '常', furigana: 'じょう', emphasize: true),
              FuriText(text: '識', furigana: '？', emphasize: true),
              FuriText(text: 'だよ'),
            ],
            answer: 'じょうしき'),
        PhraseAnswer(
            translation: NA.t('kanjanoishikigamodotta'),
            phraseParts: [
              FuriText(text: '患者', furigana: 'かんじゃ'),
              FuriText(text: 'の'),
              FuriText(text: '意', furigana: 'い', emphasize: true),
              FuriText(text: '識', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '戻', furigana: 'もど'),
              FuriText(text: 'った'),
            ],
            answer: 'いしき'),
      ]),
  Kanji(
      translation: NA.t('呼'),
      kanji: '呼',
      onYomi: 'コ',
      kunYomi: 'よ(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('namaewoyobareta'),
            phraseParts: [
              FuriText(text: '名前', furigana: 'なまえ'),
              FuriText(text: 'を'),
              FuriText(text: '呼', furigana: '？', emphasize: true),
              FuriText(text: 'ばれた', emphasize: true),
            ],
            answer: 'よばれた'),
        PhraseAnswer(
            translation: NA.t('kyuukyuushawoyondekudasai'),
            phraseParts: [
              FuriText(text: '救急車', furigana: 'きゅうきゅうしゃ'),
              FuriText(text: 'を'),
              FuriText(text: '呼', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'よんで'),
        PhraseAnswer(
            translation: NA.t('kokyuugakurushii'),
            phraseParts: [
              FuriText(text: '呼', furigana: '？', emphasize: true),
              FuriText(text: '吸', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '苦', furigana: 'くる'),
              FuriText(text: 'しい'),
            ],
            answer: 'こきゅう'),
      ]),
  Kanji(
      translation: NA.t('達'),
      kanji: '達',
      onYomi: 'タツ, ダ',
      kunYomi: 'たち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mukashinotomodachiniatta'),
            phraseParts: [
              FuriText(text: '昔', furigana: 'むかし'),
              FuriText(text: 'の'),
              FuriText(text: '友', furigana: 'とも', emphasize: true),
              FuriText(text: '達', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'った'),
            ],
            answer: 'ともだち'),
        PhraseAnswer(
            translation: NA.t('mokuhyouwotasseishita'),
            phraseParts: [
              FuriText(text: '目標', furigana: 'もくひょう'),
              FuriText(text: 'を'),
              FuriText(text: '達', furigana: '？', emphasize: true),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'たっせい'),
        PhraseAnswer(
            translation: NA.t('kononimotsuwosokutatsudeokuritai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'を'),
              FuriText(text: '速', furigana: 'そく', emphasize: true),
              FuriText(text: '達', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '送', furigana: 'おく'),
              FuriText(text: 'りたい'),
            ],
            answer: 'そくたつ'),
      ]),
  Kanji(
      translation: NA.t('良'),
      kanji: '良',
      onYomi: 'リョウ',
      kunYomi: 'よ(い), い(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bujideyokatta'),
            phraseParts: [
              FuriText(text: '無事', furigana: 'ぶじ'),
              FuriText(text: 'で'),
              FuriText(text: '良', furigana: '？', emphasize: true),
              FuriText(text: 'かった', emphasize: true),
            ],
            answer: 'よかった'),
        PhraseAnswer(
            translation: NA.t('minnatonakayokushitene'),
            phraseParts: [
              FuriText(text: 'みんなと'),
              FuriText(text: '仲', furigana: 'なか', emphasize: true),
              FuriText(text: '良', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: 'してね'),
            ],
            answer: 'なかよく'),
        PhraseAnswer(
            translation: NA.t('korehafuryouhindesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '不', furigana: 'ふ', emphasize: true),
              FuriText(text: '良', furigana: '？', emphasize: true),
              FuriText(text: '品', furigana: 'ひん', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ふりょうひん'),
      ]),
  Kanji(
      translation: NA.t('阪'),
      kanji: '阪',
      onYomi: 'ハン',
      kunYomi: 'さか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oosakadetakoyakiwotabeta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '阪', furigana: '？', emphasize: true),
              FuriText(text: 'でたこ'),
              FuriText(text: '焼', furigana: 'や'),
              FuriText(text: 'きを'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べた'),
            ],
            answer: 'おおさか'),
        PhraseAnswer(
            translation: NA.t('oosakabenhaomoshiroi'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '阪', furigana: '？', emphasize: true),
              FuriText(text: '弁', furigana: 'べん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '面白', furigana: 'おもしろ'),
              FuriText(text: 'い'),
            ],
            answer: 'おおさかべん'),
        PhraseAnswer(
            translation: NA.t('chichihahanshintaigaasunofandesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '阪', furigana: '？', emphasize: true),
              FuriText(text: '神', furigana: 'しん', emphasize: true),
              FuriText(text: 'タイガース', furigana: 'Tigers'),
              FuriText(text: 'の'),
              FuriText(text: 'ファン', furigana: 'fan'),
              FuriText(text: 'です'),
            ],
            answer: 'はんしん'),
      ]),
  Kanji(
      translation: NA.t('候'),
      kanji: '候',
      onYomi: 'コウ',
      kunYomi: 'そうろう',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokohakikougaii'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '候', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'きこう'),
        PhraseAnswer(
            translation: NA.t('akutenkoudehikoukigaokureta'),
            phraseParts: [
              FuriText(text: '悪', furigana: 'あく', emphasize: true),
              FuriText(text: '天', furigana: 'てん', emphasize: true),
              FuriText(text: '候', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '飛行機', furigana: 'ひこうき'),
              FuriText(text: 'が'),
              FuriText(text: '遅', furigana: 'おく'),
              FuriText(text: 'れた'),
            ],
            answer: 'あくてんこう'),
        PhraseAnswer(
            translation: NA.t('kouhohamittsuarimasu'),
            phraseParts: [
              FuriText(text: '候', furigana: '？', emphasize: true),
              FuriText(text: '補', furigana: 'ほ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三', furigana: 'みっ'),
              FuriText(text: 'つあります'),
            ],
            answer: 'こうほ'),
      ]),
  Kanji(
      translation: NA.t('程'),
      kanji: '程',
      onYomi: 'テイ',
      kunYomi: 'ほど',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('aruteidowakarimasu'),
            phraseParts: [
              FuriText(text: 'ある'),
              FuriText(text: '程', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'わかります'),
            ],
            answer: 'ていど'),
        PhraseAnswer(
            translation: NA.t('kaiginonitteiwokimeru'),
            phraseParts: [
              FuriText(text: '会議', furigana: 'かいぎ'),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'にっ', emphasize: true),
              FuriText(text: '程', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'める'),
            ],
            answer: 'にってい'),
        PhraseAnswer(
            translation: NA.t('sakihodohaarigatougozaimashita'),
            phraseParts: [
              FuriText(text: '先', furigana: 'さき', emphasize: true),
              FuriText(text: '程', furigana: '？', emphasize: true),
              FuriText(text: 'はありがとうございました'),
            ],
            answer: 'さきほど'),
      ]),
  Kanji(
      translation: NA.t('満'),
      kanji: '満',
      onYomi: 'マン',
      kunYomi: 'み(ちる), み(たす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maiasanomanindenshagatsurai'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: 'の'),
              FuriText(text: '満', furigana: '？', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'がつらい'),
            ],
            answer: 'まんいん'),
        PhraseAnswer(
            translation: NA.t('imanoshigotonimanzokushiteiru'),
            phraseParts: [
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: 'の'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'に'),
              FuriText(text: '満', furigana: '？', emphasize: true),
              FuriText(text: '足', furigana: 'ぞく', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'まんぞく'),
        PhraseAnswer(
            translation: NA.t('joukenwomitasu'),
            phraseParts: [
              FuriText(text: '条件', furigana: 'じょうけん'),
              FuriText(text: 'を'),
              FuriText(text: '満', furigana: '？', emphasize: true),
              FuriText(text: 'たす', emphasize: true),
            ],
            answer: 'みたす'),
      ]),
  Kanji(
      translation: NA.t('敗'),
      kanji: '敗',
      onYomi: 'ハイ',
      kunYomi: 'やぶ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('matashippaishita'),
            phraseParts: [
              FuriText(text: 'また'),
              FuriText(text: '失', furigana: 'しっ', emphasize: true),
              FuriText(text: '敗', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しっぱい'),
        PhraseAnswer(
            translation: NA.t('kesshoudeyabureta'),
            phraseParts: [
              FuriText(text: '決勝', furigana: 'けっしょう'),
              FuriText(text: 'で'),
              FuriText(text: '敗', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'やぶれた'),
        PhraseAnswer(
            translation: NA.t('haiinharenshuubusokuda'),
            phraseParts: [
              FuriText(text: '敗', furigana: '？', emphasize: true),
              FuriText(text: '因', furigana: 'いん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '練習', furigana: 'れんしゅう'),
              FuriText(text: '不足', furigana: 'ぶそく'),
              FuriText(text: 'だ'),
            ],
            answer: 'はいいん'),
      ]),
  Kanji(
      translation: NA.t('値'),
      kanji: '値',
      onYomi: 'チ',
      kunYomi: 'ね, あたい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gasoringaneagarishita'),
            phraseParts: [
              FuriText(text: 'ガソリン', furigana: 'gasoline'),
              FuriText(text: 'が'),
              FuriText(text: '値', furigana: '？', emphasize: true),
              FuriText(text: '上', furigana: 'あ', emphasize: true),
              FuriText(text: 'がり', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ねあがり'),
        PhraseAnswer(
            translation: NA.t('konohonhayomukachigaaru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'は'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
              FuriText(text: '価', furigana: 'か', emphasize: true),
              FuriText(text: '値', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'かち'),
        PhraseAnswer(
            translation: NA.t('nedanwomitekarakau'),
            phraseParts: [
              FuriText(text: '値', furigana: '？', emphasize: true),
              FuriText(text: '段', furigana: 'だん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'てから'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ねだん'),
      ]),
  Kanji(
      translation: NA.t('突'),
      kanji: '突',
      onYomi: 'トツ',
      kunYomi: 'つ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('totsuzendenkigakieta'),
            phraseParts: [
              FuriText(text: '突', furigana: '？', emphasize: true),
              FuriText(text: '然', furigana: 'ぜん', emphasize: true),
              FuriText(text: '電気', furigana: 'でんき'),
              FuriText(text: 'が'),
              FuriText(text: '消', furigana: 'き'),
              FuriText(text: 'えた'),
            ],
            answer: 'とつぜん'),
        PhraseAnswer(
            translation: NA.t('tsukiatariwomiginimagaru'),
            phraseParts: [
              FuriText(text: '突', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '当', furigana: 'あ', emphasize: true),
              FuriText(text: 'たり', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '右', furigana: 'みぎ'),
              FuriText(text: 'に'),
              FuriText(text: '曲', furigana: 'ま'),
              FuriText(text: 'がる'),
            ],
            answer: 'つきあたり'),
        PhraseAnswer(
            translation: NA.t('kurumatobasugashoutotsushita'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'と'),
              FuriText(text: 'バス', furigana: 'bus'),
              FuriText(text: 'が'),
              FuriText(text: '衝', furigana: 'しょう', emphasize: true),
              FuriText(text: '突', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しょうとつ'),
      ]),
  Kanji(
      translation: NA.t('光'),
      kanji: '光',
      onYomi: 'コウ',
      kunYomi: 'ひか(る), ひかり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hoshigahikatteiru'),
            phraseParts: [
              FuriText(text: '星', furigana: 'ほし'),
              FuriText(text: 'が'),
              FuriText(text: '光', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'ひかって'),
        PhraseAnswer(
            translation: NA.t('tsukinohikarigaakarui'),
            phraseParts: [
              FuriText(text: '月', furigana: 'つき'),
              FuriText(text: 'の'),
              FuriText(text: '光', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '明', furigana: 'あか'),
              FuriText(text: 'るい'),
            ],
            answer: 'ひかり'),
        PhraseAnswer(
            translation: NA.t('nikkouwoabiru'),
            phraseParts: [
              FuriText(text: '日', furigana: 'にっ', emphasize: true),
              FuriText(text: '光', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '浴', furigana: 'あ'),
              FuriText(text: 'びる'),
            ],
            answer: 'にっこう'),
      ]),
  Kanji(
      translation: NA.t('路'),
      kanji: '路',
      onYomi: 'ロ, ル',
      kunYomi: 'みち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('dourogakondeiru'),
            phraseParts: [
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: '路', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '混', furigana: 'こ'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'どうろ'),
        PhraseAnswer(
            translation: NA.t('senronihairanaidekudasai'),
            phraseParts: [
              FuriText(text: '線', furigana: 'せん', emphasize: true),
              FuriText(text: '路', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'らないでください'),
            ],
            answer: 'せんろ'),
        PhraseAnswer(
            translation: NA.t('tsuurogawanosekigaiidesu'),
            phraseParts: [
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '路', furigana: '？', emphasize: true),
              FuriText(text: '側', furigana: 'がわ'),
              FuriText(text: 'の'),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'がいいです'),
            ],
            answer: 'つうろ'),
      ]),
  Kanji(
      translation: NA.t('科'),
      kanji: '科',
      onYomi: 'カ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('netsugaarunodenaikaniiku'),
            phraseParts: [
              FuriText(text: '熱', furigana: 'ねつ'),
              FuriText(text: 'があるので'),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: '科', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ないか'),
        PhraseAnswer(
            translation: NA.t('kagakunohonwoyomu'),
            phraseParts: [
              FuriText(text: '科', furigana: '？', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'かがく'),
        PhraseAnswer(
            translation: NA.t('kyoukashowowasureta'),
            phraseParts: [
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: '科', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れた'),
            ],
            answer: 'きょうかしょ'),
      ]),
  Kanji(
      translation: NA.t('積'),
      kanji: '積',
      onYomi: 'セキ',
      kunYomi: 'つ(む), つ(もる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukigatsumotta'),
            phraseParts: [
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'が'),
              FuriText(text: '積', furigana: '？', emphasize: true),
              FuriText(text: 'もった', emphasize: true),
            ],
            answer: 'つもった'),
        PhraseAnswer(
            translation: NA.t('heyanomensekiwokeisansuru'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'の'),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: '積', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '計算', furigana: 'けいさん'),
              FuriText(text: 'する'),
            ],
            answer: 'めんせき'),
        PhraseAnswer(
            translation: NA.t('kanojohasekkyokutekidesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '積', furigana: '？', emphasize: true),
              FuriText(text: '極', furigana: 'きょく', emphasize: true),
              FuriText(text: '的', furigana: 'てき', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せっきょくてき'),
      ]),
  Kanji(
      translation: NA.t('他'),
      kanji: '他',
      onYomi: 'タ',
      kunYomi: 'ほか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hokanomisemomitemiyou'),
            phraseParts: [
              FuriText(text: '他', furigana: '？', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'も'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'てみよう'),
            ],
            answer: 'ほかの'),
        PhraseAnswer(
            translation: NA.t('taninniiwanaidekudasai'),
            phraseParts: [
              FuriText(text: '他', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'にん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないでください'),
            ],
            answer: 'たにん'),
        PhraseAnswer(
            translation: NA.t('sonotanoshitsumonhaarimasuka'),
            phraseParts: [
              FuriText(text: 'その', emphasize: true),
              FuriText(text: '他', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '質問', furigana: 'しつもん'),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'そのた'),
      ]),
  Kanji(
      translation: NA.t('処'),
      kanji: '処',
      onYomi: 'ショ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gomiwoshorisuru'),
            phraseParts: [
              FuriText(text: 'ごみを'),
              FuriText(text: '処', furigana: '？', emphasize: true),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しょり'),
        PhraseAnswer(
            translation: NA.t('furuifukuwoshobunsuru'),
            phraseParts: [
              FuriText(text: '古', furigana: 'ふる'),
              FuriText(text: 'い'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'を'),
              FuriText(text: '処', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しょぶん'),
        PhraseAnswer(
            translation: NA.t('byouindeshohousenwomorau'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'で'),
              FuriText(text: '処', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: '箋', furigana: 'せん', emphasize: true),
              FuriText(text: 'をもらう'),
            ],
            answer: 'しょほうせん'),
      ]),
  Kanji(
      translation: NA.t('太'),
      kanji: '太',
      onYomi: 'タイ, タ',
      kunYomi: 'ふと(い), ふと(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shougatsunifutotta'),
            phraseParts: [
              FuriText(text: '正月', furigana: 'しょうがつ'),
              FuriText(text: 'に'),
              FuriText(text: '太', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'ふとった'),
        PhraseAnswer(
            translation: NA.t('taiyougamabushii'),
            phraseParts: [
              FuriText(text: '太', furigana: '？', emphasize: true),
              FuriText(text: '陽', furigana: 'よう', emphasize: true),
              FuriText(text: 'がまぶしい'),
            ],
            answer: 'たいよう'),
        PhraseAnswer(
            translation: NA.t('marutawohakobu'),
            phraseParts: [
              FuriText(text: '丸', furigana: 'まる', emphasize: true),
              FuriText(text: '太', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '運', furigana: 'はこ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'まるた'),
      ]),
  Kanji(
      translation: NA.t('客'),
      kanji: '客',
      onYomi: 'キャク, カク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhaokyakusangaooi'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '客', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'おきゃくさん'),
        PhraseAnswer(
            translation: NA.t('joukyakuhazeninbujidatta'),
            phraseParts: [
              FuriText(text: '乗', furigana: 'じょう', emphasize: true),
              FuriText(text: '客', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '全員', furigana: 'ぜんいん'),
              FuriText(text: '無事', furigana: 'ぶじ'),
              FuriText(text: 'だった'),
            ],
            answer: 'じょうきゃく'),
        PhraseAnswer(
            translation: NA.t('kankoukyakugafueteiru'),
            phraseParts: [
              FuriText(text: '観', furigana: 'かん', emphasize: true),
              FuriText(text: '光', furigana: 'こう', emphasize: true),
              FuriText(text: '客', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えている'),
            ],
            answer: 'かんこうきゃく'),
      ]),
  Kanji(
      translation: NA.t('否'),
      kanji: '否',
      onYomi: 'ヒ',
      kunYomi: 'いな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('karehauwasawohiteishita'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'はうわさを'),
              FuriText(text: '否', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ひてい'),
        PhraseAnswer(
            translation: NA.t('keisatsugayukuefumeishanoanpiwokakuninsuru'),
            phraseParts: [
              FuriText(text: '警察', furigana: 'けいさつ'),
              FuriText(text: 'が'),
              FuriText(text: '行方', furigana: 'ゆくえ'),
              FuriText(text: '不明者', furigana: 'ふめいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '安', furigana: 'あん', emphasize: true),
              FuriText(text: '否', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'あんぴ'),
        PhraseAnswer(
            translation: NA.t('youkyuuwokyohisuru'),
            phraseParts: [
              FuriText(text: '要求', furigana: 'ようきゅう'),
              FuriText(text: 'を'),
              FuriText(text: '拒', furigana: 'きょ', emphasize: true),
              FuriText(text: '否', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きょひ'),
      ]),
  Kanji(
      translation: NA.t('師'),
      kanji: '師',
      onYomi: 'シ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoushininarunogayumedesu'),
            phraseParts: [
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: '師', furigana: '？', emphasize: true),
              FuriText(text: 'になるのが'),
              FuriText(text: '夢', furigana: 'ゆめ'),
              FuriText(text: 'です'),
            ],
            answer: 'きょうし'),
        PhraseAnswer(
            translation: NA.t('kangoshisanwoyobu'),
            phraseParts: [
              FuriText(text: '看', furigana: 'かん', emphasize: true),
              FuriText(text: '護', furigana: 'ご', emphasize: true),
              FuriText(text: '師', furigana: '？', emphasize: true),
              FuriText(text: 'さんを'),
              FuriText(text: '呼', furigana: 'よ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'かんごし'),
        PhraseAnswer(
            translation: NA.t('ishinisoudanshitekudasai'),
            phraseParts: [
              FuriText(text: '医', furigana: 'い', emphasize: true),
              FuriText(text: '師', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '相談', furigana: 'そうだん'),
              FuriText(text: 'してください'),
            ],
            answer: 'いし'),
      ]),
  Kanji(
      translation: NA.t('登'),
      kanji: '登',
      onYomi: 'トウ, ト',
      kunYomi: 'のぼ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fujisanninobotta'),
            phraseParts: [
              FuriText(text: '富士山', furigana: 'ふじさん'),
              FuriText(text: 'に'),
              FuriText(text: '登', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'のぼった'),
        PhraseAnswer(
            translation: NA.t('kaiintourokuwosuru'),
            phraseParts: [
              FuriText(text: '会員', furigana: 'かいいん'),
              FuriText(text: '登', furigana: '？', emphasize: true),
              FuriText(text: '録', furigana: 'ろく', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'とうろく'),
        PhraseAnswer(
            translation: NA.t('raishuuchichitotozanniiku'),
            phraseParts: [
              FuriText(text: '来週', furigana: 'らいしゅう'),
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'と'),
              FuriText(text: '登', furigana: '？', emphasize: true),
              FuriText(text: '山', furigana: 'ざん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'とざん'),
      ]),
  Kanji(
      translation: NA.t('易'),
      kanji: '易',
      onYomi: 'エキ, イ',
      kunYomi: 'やさ(しい), やす(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohonhayasashiinihongodekakareteiru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'は'),
              FuriText(text: '易', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'で'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'かれている'),
            ],
            answer: 'やさしい'),
        PhraseAnswer(
            translation: NA.t('bouekigaishadehataraku'),
            phraseParts: [
              FuriText(text: '貿', furigana: 'ぼう', emphasize: true),
              FuriText(text: '易', furigana: '？', emphasize: true),
              FuriText(text: '会社', furigana: 'がいしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'ぼうえき'),
        PhraseAnswer(
            translation: NA.t('sorehayouinakotodehanai'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '容', furigana: 'よう', emphasize: true),
              FuriText(text: '易', furigana: '？', emphasize: true),
              FuriText(text: 'なことではない'),
            ],
            answer: 'ようい'),
      ]),
  Kanji(
      translation: NA.t('速'),
      kanji: '速',
      onYomi: 'ソク',
      kunYomi: 'はや(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('otoutohaashigahayai'),
            phraseParts: [
              FuriText(text: '弟', furigana: 'おとうと'),
              FuriText(text: 'は'),
              FuriText(text: '足', furigana: 'あし'),
              FuriText(text: 'が'),
              FuriText(text: '速', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'はやい'),
        PhraseAnswer(
            translation: NA.t('sokudowootoshitekudasai'),
            phraseParts: [
              FuriText(text: '速', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '落', furigana: 'お'),
              FuriText(text: 'としてください'),
            ],
            answer: 'そくど'),
        PhraseAnswer(
            translation: NA.t('kousokudourodeiku'),
            phraseParts: [
              FuriText(text: '高', furigana: 'こう', emphasize: true),
              FuriText(text: '速', furigana: '？', emphasize: true),
              FuriText(text: '道路', furigana: 'どうろ'),
              FuriText(text: 'で'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'こうそく'),
      ]),
  Kanji(
      translation: NA.t('存'),
      kanji: '存',
      onYomi: 'ソン, ゾン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohitowogozonjidesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'をご'),
              FuriText(text: '存', furigana: '？', emphasize: true),
              FuriText(text: 'じ', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ぞんじ'),
        PhraseAnswer(
            translation: NA.t('fairuwohozonsuru'),
            phraseParts: [
              FuriText(text: 'ファイル', furigana: 'file'),
              FuriText(text: 'を'),
              FuriText(text: '保', furigana: 'ほ', emphasize: true),
              FuriText(text: '存', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ほぞん'),
        PhraseAnswer(
            translation: NA.t('uchuujinhasonzaisurutoomou'),
            phraseParts: [
              FuriText(text: '宇宙人', furigana: 'うちゅうじん'),
              FuriText(text: 'は'),
              FuriText(text: '存', furigana: '？', emphasize: true),
              FuriText(text: '在', furigana: 'ざい', emphasize: true),
              FuriText(text: 'すると'),
              FuriText(text: '思', furigana: 'おも'),
              FuriText(text: 'う'),
            ],
            answer: 'そんざい'),
      ]),
  Kanji(
      translation: NA.t('飛'),
      kanji: '飛',
      onYomi: 'ヒ',
      kunYomi: 'と(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('torigasorawotobu'),
            phraseParts: [
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'が'),
              FuriText(text: '空', furigana: 'そら'),
              FuriText(text: 'を'),
              FuriText(text: '飛', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'とぶ'),
        PhraseAnswer(
            translation: NA.t('hikoukinochikettowokau'),
            phraseParts: [
              FuriText(text: '飛', furigana: '？', emphasize: true),
              FuriText(text: '行', furigana: 'こう', emphasize: true),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ひこうき'),
        PhraseAnswer(
            translation: NA.t('douronitobidasanaide'),
            phraseParts: [
              FuriText(text: '道路', furigana: 'どうろ'),
              FuriText(text: 'に'),
              FuriText(text: '飛', furigana: '？', emphasize: true),
              FuriText(text: 'び', emphasize: true),
              FuriText(text: '出', furigana: 'だ', emphasize: true),
              FuriText(text: 'さないで', emphasize: true),
            ],
            answer: 'とびださないで'),
      ]),
  Kanji(
      translation: NA.t('殺'),
      kanji: '殺',
      onYomi: 'サツ, サイ',
      kunYomi: 'ころ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kawokoroshita'),
            phraseParts: [
              FuriText(text: '蚊', furigana: 'か'),
              FuriText(text: 'を'),
              FuriText(text: '殺', furigana: '？', emphasize: true),
              FuriText(text: 'した', emphasize: true),
            ],
            answer: 'ころした'),
        PhraseAnswer(
            translation: NA.t('satsujinjikennodoramawomiru'),
            phraseParts: [
              FuriText(text: '殺', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '事件', furigana: 'じけん'),
              FuriText(text: 'の'),
              FuriText(text: 'ドラマ', furigana: 'drama'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'さつじん'),
        PhraseAnswer(
            translation: NA.t('satchuuzaiwomaku'),
            phraseParts: [
              FuriText(text: '殺', furigana: '？', emphasize: true),
              FuriText(text: '虫', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '剤', furigana: 'ざい', emphasize: true),
              FuriText(text: 'をまく'),
            ],
            answer: 'さっちゅうざい'),
      ]),
  Kanji(
      translation: NA.t('号'),
      kanji: '号',
      onYomi: 'ゴウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denwabangouwokoukansuru'),
            phraseParts: [
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: '番', furigana: 'ばん', emphasize: true),
              FuriText(text: '号', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '交換', furigana: 'こうかん'),
              FuriText(text: 'する'),
            ],
            answer: 'ばんごう'),
        PhraseAnswer(
            translation: NA.t('akashingoudetomaru'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: '信', furigana: 'しん', emphasize: true),
              FuriText(text: '号', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まる'),
            ],
            answer: 'しんごう'),
        PhraseAnswer(
            translation: NA.t('shinkansennosangoushaninoru'),
            phraseParts: [
              FuriText(text: '新幹線', furigana: 'しんかんせん'),
              FuriText(text: 'の'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '号', furigana: '？', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'る'),
            ],
            answer: 'さんごうしゃ'),
      ]),
  Kanji(
      translation: NA.t('単'),
      kanji: '単',
      onYomi: 'タン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kantannaryouriwotsukuru'),
            phraseParts: [
              FuriText(text: '簡', furigana: 'かん', emphasize: true),
              FuriText(text: '単', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'かんたん'),
        PhraseAnswer(
            translation: NA.t('mainichitangowooboeru'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: '単', furigana: '？', emphasize: true),
              FuriText(text: '語', furigana: 'ご', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: 'おぼ'),
              FuriText(text: 'える'),
            ],
            answer: 'たんご'),
        PhraseAnswer(
            translation: NA.t('daigakunotaniwootoshita'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'の'),
              FuriText(text: '単', furigana: '？', emphasize: true),
              FuriText(text: '位', furigana: 'い', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '落', furigana: 'お'),
              FuriText(text: 'とした'),
            ],
            answer: 'たんい'),
      ]),
  Kanji(
      translation: NA.t('破'),
      kanji: '破',
      onYomi: 'ハ',
      kunYomi: 'やぶ(る), やぶ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tegamiwoyaburu'),
            phraseParts: [
              FuriText(text: '手紙', furigana: 'てがみ'),
              FuriText(text: 'を'),
              FuriText(text: '破', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'やぶる'),
        PhraseAnswer(
            translation: NA.t('zubongayabureta'),
            phraseParts: [
              FuriText(text: 'ズボン', furigana: 'pants'),
              FuriText(text: 'が'),
              FuriText(text: '破', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'やぶれた'),
        PhraseAnswer(
            translation: NA.t('jishindeiegahakaisareta'),
            phraseParts: [
              FuriText(text: '地震', furigana: 'じしん'),
              FuriText(text: 'で'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'が'),
              FuriText(text: '破', furigana: '？', emphasize: true),
              FuriText(text: '壊', furigana: 'かい', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'はかい'),
      ]),
  Kanji(
      translation: NA.t('除'),
      kanji: '除',
      onYomi: 'ジョ, ジ',
      kunYomi: 'のぞ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maishuuheyawosoujisuru'),
            phraseParts: [
              FuriText(text: '毎週', furigana: 'まいしゅう'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'を'),
              FuriText(text: '掃', furigana: 'そう', emphasize: true),
              FuriText(text: '除', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'そうじ'),
        PhraseAnswer(
            translation: NA.t('shashinwosakujosuru'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '削', furigana: 'さく', emphasize: true),
              FuriText(text: '除', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さくじょ'),
        PhraseAnswer(
            translation: NA.t('nichiyoubiwonozoitemainichieigyoushiteimasu'),
            phraseParts: [
              FuriText(text: '日曜日', furigana: 'にちようび'),
              FuriText(text: 'を'),
              FuriText(text: '除', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: '営業', furigana: 'えいぎょう'),
              FuriText(text: 'しています'),
            ],
            answer: 'のぞいて'),
      ]),
  Kanji(
      translation: NA.t('完'),
      kanji: '完',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hashigakanseishita'),
            phraseParts: [
              FuriText(text: '橋', furigana: 'はし'),
              FuriText(text: 'が'),
              FuriText(text: '完', furigana: '？', emphasize: true),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かんせい'),
        PhraseAnswer(
            translation: NA.t('kanzenniwasureteita'),
            phraseParts: [
              FuriText(text: '完', furigana: '？', emphasize: true),
              FuriText(text: '全', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れていた'),
            ],
            answer: 'かんぜんに'),
        PhraseAnswer(
            translation: NA.t('kiminonihongohakanpekida'),
            phraseParts: [
              FuriText(text: '君', furigana: 'きみ'),
              FuriText(text: 'の'),
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'は'),
              FuriText(text: '完', furigana: '？', emphasize: true),
              FuriText(text: '璧', furigana: 'ぺき', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'かんぺき'),
      ]),
  Kanji(
      translation: NA.t('降'),
      kanji: '降',
      onYomi: 'コウ, ゴ',
      kunYomi: 'お(りる), ふ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukigafutteiru'),
            phraseParts: [
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'ふって'),
        PhraseAnswer(
            translation: NA.t('tsuginoekidedenshawooriru'),
            phraseParts: [
              FuriText(text: '次', furigana: 'つぎ'),
              FuriText(text: 'の'),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'を'),
              FuriText(text: '降', furigana: '？', emphasize: true),
              FuriText(text: 'りる', emphasize: true),
            ],
            answer: 'おりる'),
        PhraseAnswer(
            translation: NA.t('sanjiikounaradaijoubudesu'),
            phraseParts: [
              FuriText(text: '三時', furigana: 'さんじ'),
              FuriText(text: '以', furigana: 'い', emphasize: true),
              FuriText(text: '降', furigana: '？', emphasize: true),
              FuriText(text: 'なら'),
              FuriText(text: '大丈夫', furigana: 'だいじょうぶ'),
              FuriText(text: 'です'),
            ],
            answer: 'いこう'),
      ]),
  Kanji(
      translation: NA.t('責'),
      kanji: '責',
      onYomi: 'セキ',
      kunYomi: 'せ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jibunwosemenaide'),
            phraseParts: [
              FuriText(text: '自分', furigana: 'じぶん'),
              FuriText(text: 'を'),
              FuriText(text: '責', furigana: '？', emphasize: true),
              FuriText(text: 'めないで', emphasize: true),
            ],
            answer: 'せめないで'),
        PhraseAnswer(
            translation: NA.t('sekininshawoyondekudasai'),
            phraseParts: [
              FuriText(text: '責', furigana: '？', emphasize: true),
              FuriText(text: '任', furigana: 'にん', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '呼', furigana: 'よ'),
              FuriText(text: 'んでください'),
            ],
            answer: 'せきにんしゃ'),
        PhraseAnswer(
            translation: NA.t('sorehamusekininda'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '無', furigana: 'む', emphasize: true),
              FuriText(text: '責', furigana: '？', emphasize: true),
              FuriText(text: '任', furigana: 'にん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'むせきにん'),
      ]),
  Kanji(
      translation: NA.t('捕'),
      kanji: '捕',
      onYomi: 'ホ',
      kunYomi: 'つか(まえる), つか(まる), と(らえる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanningatsukamatta'),
            phraseParts: [
              FuriText(text: '犯人', furigana: 'はんにん'),
              FuriText(text: 'が'),
              FuriText(text: '捕', furigana: '？', emphasize: true),
              FuriText(text: 'まった', emphasize: true),
            ],
            answer: 'つかまった'),
        PhraseAnswer(
            translation: NA.t('nekoganezumiwotsukamaeta'),
            phraseParts: [
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'が'),
              FuriText(text: 'ネズミ', furigana: 'mouse'),
              FuriText(text: 'を'),
              FuriText(text: '捕', furigana: '？', emphasize: true),
              FuriText(text: 'まえた', emphasize: true),
            ],
            answer: 'つかまえた'),
        PhraseAnswer(
            translation: NA.t('hanningataihosareta'),
            phraseParts: [
              FuriText(text: '犯人', furigana: 'はんにん'),
              FuriText(text: 'が'),
              FuriText(text: '逮', furigana: 'たい', emphasize: true),
              FuriText(text: '捕', furigana: '？', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'たいほ'),
      ]),
  Kanji(
      translation: NA.t('危'),
      kanji: '危',
      onYomi: 'キ',
      kunYomi: 'あぶ(ない), あや(うい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('abunaikurumagakuruyo'),
            phraseParts: [
              FuriText(text: '危', furigana: '？', emphasize: true),
              FuriText(text: 'ない', emphasize: true),
              FuriText(text: '！'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'く'),
              FuriText(text: 'るよ'),
            ],
            answer: 'あぶない'),
        PhraseAnswer(
            translation: NA.t('yomichihakikendesu'),
            phraseParts: [
              FuriText(text: '夜道', furigana: 'よみち'),
              FuriText(text: 'は'),
              FuriText(text: '危', furigana: '？', emphasize: true),
              FuriText(text: '険', furigana: 'けん', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きけん'),
        PhraseAnswer(
            translation: NA.t('ayaukuchikokusurutokorodatta'),
            phraseParts: [
              FuriText(text: '危', furigana: '？', emphasize: true),
              FuriText(text: 'うく', emphasize: true),
              FuriText(text: '遅刻', furigana: 'ちこく'),
              FuriText(text: 'するところだった'),
            ],
            answer: 'あやうく'),
      ]),
  Kanji(
      translation: NA.t('給'),
      kanji: '給',
      onYomi: 'キュウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyuuryougayasui'),
            phraseParts: [
              FuriText(text: '給', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '安', furigana: 'やす'),
              FuriText(text: 'い'),
            ],
            answer: 'きゅうりょう'),
        PhraseAnswer(
            translation: NA.t('gakkounokyuushokuhaoishii'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '給', furigana: '？', emphasize: true),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: 'はおいしい'),
            ],
            answer: 'きゅうしょく'),
        PhraseAnswer(
            translation: NA.t('jikyuuhasenendesu'),
            phraseParts: [
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: '給', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '千円', furigana: 'せんえん'),
              FuriText(text: 'です'),
            ],
            answer: 'じきゅう'),
      ]),
  Kanji(
      translation: NA.t('苦'),
      kanji: '苦',
      onYomi: 'ク',
      kunYomi: 'くる(しい), にが(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tabesugitekurushii'),
            phraseParts: [
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べすぎて'),
              FuriText(text: '苦', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'くるしい'),
        PhraseAnswer(
            translation: NA.t('konokusurihanigai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'は'),
              FuriText(text: '苦', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'にがい'),
        PhraseAnswer(
            translation: NA.t('omisenikujouwoiu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'に'),
              FuriText(text: '苦', furigana: '？', emphasize: true),
              FuriText(text: '情', furigana: 'じょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'う'),
            ],
            answer: 'くじょう'),
      ]),
  Kanji(
      translation: NA.t('迎'),
      kanji: '迎',
      onYomi: 'ゲイ',
      kunYomi: 'むか(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekimademukaenikite'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'まで'),
              FuriText(text: '迎', furigana: '？', emphasize: true),
              FuriText(text: 'えに', emphasize: true),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'て'),
            ],
            answer: 'むかえに'),
        PhraseAnswer(
            translation: NA.t('shinnyuuseinokangeikaiwohiraku'),
            phraseParts: [
              FuriText(text: '新入生', furigana: 'しんにゅうせい'),
              FuriText(text: 'の'),
              FuriText(text: '歓', furigana: 'かん', emphasize: true),
              FuriText(text: '迎', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'ひら'),
              FuriText(text: 'く'),
            ],
            answer: 'かんげいかい'),
        PhraseAnswer(
            translation: NA.t('hoterunosougeibasuninoru'),
            phraseParts: [
              FuriText(text: 'ホテル', furigana: 'hotel'),
              FuriText(text: 'の'),
              FuriText(text: '送', furigana: 'そう', emphasize: true),
              FuriText(text: '迎', furigana: '？', emphasize: true),
              FuriText(text: 'バス', furigana: 'bus'),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'る'),
            ],
            answer: 'そうげい'),
      ]),
  Kanji(
      translation: NA.t('園'),
      kanji: '園',
      onYomi: 'エン',
      kunYomi: 'その',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('doubutsuendepandawomita'),
            phraseParts: [
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: '園', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'パンダ', furigana: 'panda'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'どうぶつえん'),
        PhraseAnswer(
            translation: NA.t('musukohayouchiennikayotteiru'),
            phraseParts: [
              FuriText(text: '息子', furigana: 'むすこ'),
              FuriText(text: 'は'),
              FuriText(text: '幼', furigana: 'よう', emphasize: true),
              FuriText(text: '稚', furigana: 'ち', emphasize: true),
              FuriText(text: '園', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '通', furigana: 'かよ'),
              FuriText(text: 'っている'),
            ],
            answer: 'ようちえん'),
        PhraseAnswer(
            translation: NA.t('kouennobenchinisuwaru'),
            phraseParts: [
              FuriText(text: '公', furigana: 'こう', emphasize: true),
              FuriText(text: '園', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ベンチ', furigana: 'bench'),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'る'),
            ],
            answer: 'こうえん'),
      ]),
  Kanji(
      translation: NA.t('辞'),
      kanji: '辞',
      onYomi: 'ジ',
      kunYomi: 'や(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaishawoyameru'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'を'),
              FuriText(text: '辞', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'やめる'),
        PhraseAnswer(
            translation: NA.t('jishodeshiraberu'),
            phraseParts: [
              FuriText(text: '辞', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'じしょ'),
        PhraseAnswer(
            translation: NA.t('buchounijihyouwodashita'),
            phraseParts: [
              FuriText(text: '部長', furigana: 'ぶちょう'),
              FuriText(text: 'に'),
              FuriText(text: '辞', furigana: '？', emphasize: true),
              FuriText(text: '表', furigana: 'ひょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'した'),
            ],
            answer: 'じひょう'),
      ]),
  Kanji(
      translation: NA.t('因'),
      kanji: '因',
      onYomi: 'イン',
      kunYomi: 'よ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('zutsuunogeningawakaranai'),
            phraseParts: [
              FuriText(text: '頭痛', furigana: 'ずつう'),
              FuriText(text: 'の'),
              FuriText(text: '原', furigana: 'げん', emphasize: true),
              FuriText(text: '因', furigana: '？', emphasize: true),
              FuriText(text: 'がわからない'),
            ],
            answer: 'げんいん'),
        PhraseAnswer(
            translation: NA.t('keisatsugashiinwoshiraberu'),
            phraseParts: [
              FuriText(text: '警察', furigana: 'けいさつ'),
              FuriText(text: 'が'),
              FuriText(text: '死', furigana: 'し', emphasize: true),
              FuriText(text: '因', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'しいん'),
        PhraseAnswer(
            translation: NA.t('shiainohaiinwokangaeru'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'の'),
              FuriText(text: '敗', furigana: 'はい', emphasize: true),
              FuriText(text: '因', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'える'),
            ],
            answer: 'はいいん'),
      ]),
  Kanji(
      translation: NA.t('馬'),
      kanji: '馬',
      onYomi: 'バ',
      kunYomi: 'うま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hajimeteumaninotta'),
            phraseParts: [
              FuriText(text: '初', furigana: 'はじ'),
              FuriText(text: 'めて'),
              FuriText(text: '馬', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'った'),
            ],
            answer: 'うま'),
        PhraseAnswer(
            translation: NA.t('chichihakeibagasukidesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '競', furigana: 'けい', emphasize: true),
              FuriText(text: '馬', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'けいば'),
        PhraseAnswer(
            translation: NA.t('joubawonaraitai'),
            phraseParts: [
              FuriText(text: '乗', furigana: 'じょう', emphasize: true),
              FuriText(text: '馬', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'いたい'),
            ],
            answer: 'じょうば'),
      ]),
  Kanji(
      translation: NA.t('愛'),
      kanji: '愛',
      onYomi: 'アイ',
      kunYomi: 'いと(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anatawoaishiteimasu'),
            phraseParts: [
              FuriText(text: 'あなたを'),
              FuriText(text: '愛', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'あいして'),
        PhraseAnswer(
            translation: NA.t('renaieigagasukidesu'),
            phraseParts: [
              FuriText(text: '恋', furigana: 'れん', emphasize: true),
              FuriText(text: '愛', furigana: '？', emphasize: true),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'れんあい'),
        PhraseAnswer(
            translation: NA.t('konoinuhakawaiine'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'は'),
              FuriText(text: '可', furigana: 'か', emphasize: true),
              FuriText(text: '愛', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ね'),
            ],
            answer: 'かわいい'),
      ]),
  Kanji(
      translation: NA.t('富'),
      kanji: '富',
      onYomi: 'フ, フウ',
      kunYomi: 'と(む), とみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('menyuugahoufudesu'),
            phraseParts: [
              FuriText(text: 'メニュー', furigana: 'menu'),
              FuriText(text: 'が'),
              FuriText(text: '豊', furigana: 'ほう', emphasize: true),
              FuriText(text: '富', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ほうふ'),
        PhraseAnswer(
            translation: NA.t('shinkansenkarafujisangamieta'),
            phraseParts: [
              FuriText(text: '新幹線', furigana: 'しんかんせん'),
              FuriText(text: 'から'),
              FuriText(text: '富', furigana: '？', emphasize: true),
              FuriText(text: '士', furigana: 'じ', emphasize: true),
              FuriText(text: '山', furigana: 'さん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'えた'),
            ],
            answer: 'ふじさん'),
        PhraseAnswer(
            translation: NA.t('hinpunosagaookii'),
            phraseParts: [
              FuriText(text: '貧', furigana: 'ひん', emphasize: true),
              FuriText(text: '富', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '差', furigana: 'さ'),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'ひんぷ'),
      ]),
  Kanji(
      translation: NA.t('彼'),
      kanji: '彼',
      onYomi: 'ヒ',
      kunYomi: 'かれ, かの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('karehanihonjindesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '日本人', furigana: 'にほんじん'),
              FuriText(text: 'です'),
            ],
            answer: 'かれ'),
        PhraseAnswer(
            translation: NA.t('kareshihaimasuka'),
            phraseParts: [
              FuriText(text: '彼', furigana: '？', emphasize: true),
              FuriText(text: '氏', furigana: 'し', emphasize: true),
              FuriText(text: 'はいますか？'),
            ],
            answer: 'かれし'),
        PhraseAnswer(
            translation: NA.t('kanojonidenwashita'),
            phraseParts: [
              FuriText(text: '彼', furigana: '？', emphasize: true),
              FuriText(text: '女', furigana: 'じょ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'した'),
            ],
            answer: 'かのじょ'),
      ]),
  Kanji(
      translation: NA.t('未'),
      kanji: '未',
      onYomi: 'ミ, ビ',
      kunYomi: 'いま(だ), ま(だ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mirainokotohawakaranai'),
            phraseParts: [
              FuriText(text: '未', furigana: '？', emphasize: true),
              FuriText(text: '来', furigana: 'らい', emphasize: true),
              FuriText(text: 'のことはわからない'),
            ],
            answer: 'みらい'),
        PhraseAnswer(
            translation: NA.t('miseinenhaosakewonomemasen'),
            phraseParts: [
              FuriText(text: '未', furigana: '？', emphasize: true),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '酒', furigana: 'さけ'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'めません'),
            ],
            answer: 'みせいねん'),
        PhraseAnswer(
            translation: NA.t('nitteihamadamiteidesu'),
            phraseParts: [
              FuriText(text: '日程', furigana: 'にってい'),
              FuriText(text: 'はまだ'),
              FuriText(text: '未', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'みてい'),
      ]),
  Kanji(
      translation: NA.t('舞'),
      kanji: '舞',
      onYomi: 'ブ',
      kunYomi: 'ま(う), まい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('butainitatsu'),
            phraseParts: [
              FuriText(text: '舞', furigana: '？', emphasize: true),
              FuriText(text: '台', furigana: 'たい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '立', furigana: 'た'),
              FuriText(text: 'つ'),
            ],
            answer: 'ぶたい'),
        PhraseAnswer(
            translation: NA.t('byouinheomimainiiku'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'へ'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '見', furigana: 'み', emphasize: true),
              FuriText(text: '舞', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'おみまい'),
        PhraseAnswer(
            translation: NA.t('kabukiwomitakotogaarimasuka'),
            phraseParts: [
              FuriText(text: '歌', furigana: 'か', emphasize: true),
              FuriText(text: '舞', furigana: '？', emphasize: true),
              FuriText(text: '伎', furigana: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'たことがありますか？'),
            ],
            answer: 'かぶき'),
      ]),
  Kanji(
      translation: NA.t('亡'),
      kanji: '亡',
      onYomi: 'ボウ, モウ',
      kunYomi: 'な(くなる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyonensofuganakunatta'),
            phraseParts: [
              FuriText(text: '去年', furigana: 'きょねん'),
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'が'),
              FuriText(text: '亡', furigana: '？', emphasize: true),
              FuriText(text: 'くなった', emphasize: true),
            ],
            answer: 'なくなった'),
        PhraseAnswer(
            translation: NA.t('koutsuujikodefutarigashiboushita'),
            phraseParts: [
              FuriText(text: '交通', furigana: 'こうつう'),
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'で'),
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'が'),
              FuriText(text: '死', furigana: 'し', emphasize: true),
              FuriText(text: '亡', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しぼう'),
        PhraseAnswer(
            translation: NA.t('hanninhakaigainitouboushita'),
            phraseParts: [
              FuriText(text: '犯人', furigana: 'はんにん'),
              FuriText(text: 'は'),
              FuriText(text: '海外', furigana: 'かいがい'),
              FuriText(text: 'に'),
              FuriText(text: '逃', furigana: 'とう', emphasize: true),
              FuriText(text: '亡', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'とうぼう'),
      ]),
  Kanji(
      translation: NA.t('冷'),
      kanji: '冷',
      onYomi: 'レイ',
      kunYomi: 'つめ(たい), ひ(やす), さ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsumetaimizuganomitai'),
            phraseParts: [
              FuriText(text: '冷', furigana: '？', emphasize: true),
              FuriText(text: 'たい', emphasize: true),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'が'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'みたい'),
            ],
            answer: 'つめたい'),
        PhraseAnswer(
            translation: NA.t('biiruwohiyasu'),
            phraseParts: [
              FuriText(text: 'ビール', furigana: 'beer'),
              FuriText(text: 'を'),
              FuriText(text: '冷', furigana: '？', emphasize: true),
              FuriText(text: 'やす', emphasize: true),
            ],
            answer: 'ひやす'),
        PhraseAnswer(
            translation: NA.t('reizoukonigyuunyuugaaru'),
            phraseParts: [
              FuriText(text: '冷', furigana: '？', emphasize: true),
              FuriText(text: '蔵', furigana: 'ぞう', emphasize: true),
              FuriText(text: '庫', furigana: 'こ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '牛乳', furigana: 'ぎゅうにゅう'),
              FuriText(text: 'がある'),
            ],
            answer: 'れいぞうこ'),
        PhraseAnswer(
            translation: NA.t('hayakutabenaitosamemasuyo'),
            phraseParts: [
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'く'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べないと'),
              FuriText(text: '冷', furigana: '？', emphasize: true),
              FuriText(text: 'めます', emphasize: true),
              FuriText(text: 'よ'),
            ],
            answer: 'さめます'),
      ]),
  Kanji(
      translation: NA.t('適'),
      kanji: '適',
      onYomi: 'テキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tekitounieranda'),
            phraseParts: [
              FuriText(text: '適', furigana: '？', emphasize: true),
              FuriText(text: '当', furigana: 'とう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'んだ'),
            ],
            answer: 'てきとう'),
        PhraseAnswer(
            translation: NA.t('tekidonaundouhakaradaniii'),
            phraseParts: [
              FuriText(text: '適', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '運動', furigana: 'うんどう'),
              FuriText(text: 'は'),
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'にいい'),
            ],
            answer: 'てきど'),
        PhraseAnswer(
            translation: NA.t('konoheyahakaitekidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'は'),
              FuriText(text: '快', furigana: 'かい', emphasize: true),
              FuriText(text: '適', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'かいてき'),
      ]),
  Kanji(
      translation: NA.t('婦'),
      kanji: '婦',
      onYomi: 'フ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anehashufudesu'),
            phraseParts: [
              FuriText(text: '姉', furigana: 'あね'),
              FuriText(text: 'は'),
              FuriText(text: '主', furigana: 'しゅ', emphasize: true),
              FuriText(text: '婦', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しゅふ'),
        PhraseAnswer(
            translation: NA.t('nakanoiifuufudesune'),
            phraseParts: [
              FuriText(text: '仲', furigana: 'なか'),
              FuriText(text: 'のいい'),
              FuriText(text: '夫', furigana: 'ふう', emphasize: true),
              FuriText(text: '婦', furigana: '？', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'ふうふ'),
        PhraseAnswer(
            translation: NA.t('fujinfukuuribahasangaidesu'),
            phraseParts: [
              FuriText(text: '婦', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '服', furigana: 'ふく', emphasize: true),
              FuriText(text: '売', furigana: 'う'),
              FuriText(text: 'り'),
              FuriText(text: '場', furigana: 'ば'),
              FuriText(text: 'は'),
              FuriText(text: '三階', furigana: 'さんがい'),
              FuriText(text: 'です'),
            ],
            answer: 'ふじんふく'),
      ]),
  Kanji(
      translation: NA.t('寄'),
      kanji: '寄',
      onYomi: 'キ',
      kunYomi: 'よ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaerinisuupaaniyoru'),
            phraseParts: [
              FuriText(text: '帰', furigana: 'かえ'),
              FuriText(text: 'りに'),
              FuriText(text: 'スーパー', furigana: 'supermarket'),
              FuriText(text: 'に'),
              FuriText(text: '寄', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'よる'),
        PhraseAnswer(
            translation: NA.t('otoshiyoriwotaisetsunisuru'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '年', furigana: 'とし', emphasize: true),
              FuriText(text: '寄', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'にする'),
            ],
            answer: 'おとしより'),
        PhraseAnswer(
            translation: NA.t('gakkounihonwokifusuru'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'に'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '寄', furigana: '？', emphasize: true),
              FuriText(text: '付', furigana: 'ふ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きふ'),
      ]),
  Kanji(
      translation: NA.t('込'),
      kanji: '込',
      onYomi: '',
      kunYomi: 'こ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denshagakondeiru'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '込', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'こんで'),
        PhraseAnswer(
            translation: NA.t('ginkouniokanewofurikomu'),
            phraseParts: [
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: 'にお'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'を'),
              FuriText(text: '振', furigana: 'ふ', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '込', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'ふりこむ'),
        PhraseAnswer(
            translation: NA.t('puurunitobikomu'),
            phraseParts: [
              FuriText(text: 'プール', furigana: 'pool'),
              FuriText(text: 'に'),
              FuriText(text: '飛', furigana: 'と', emphasize: true),
              FuriText(text: 'び', emphasize: true),
              FuriText(text: '込', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'とびこむ'),
      ]),
  Kanji(
      translation: NA.t('顔'),
      kanji: '顔',
      onYomi: 'ガン',
      kunYomi: 'かお',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('asakaowoarau'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: '、'),
              FuriText(text: '顔', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '洗', furigana: 'あら'),
              FuriText(text: 'う'),
            ],
            answer: 'かお'),
        PhraseAnswer(
            translation: NA.t('kanojohaegaogasutekidesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '笑', furigana: 'え', emphasize: true),
              FuriText(text: '顔', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '素敵', furigana: 'すてき'),
              FuriText(text: 'です'),
            ],
            answer: 'えがお'),
        PhraseAnswer(
            translation: NA.t('kaoirogawaruidesuyo'),
            phraseParts: [
              FuriText(text: '顔', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'いですよ'),
            ],
            answer: 'かおいろ'),
      ]),
  Kanji(
      translation: NA.t('類'),
      kanji: '類',
      onYomi: 'ルイ',
      kunYomi: 'たぐ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hitsuyounashoruiwodasu'),
            phraseParts: [
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'な'),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: '類', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'す'),
            ],
            answer: 'しょるい'),
        PhraseAnswer(
            translation: NA.t('hananoshuruiwoshiraberu'),
            phraseParts: [
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'の'),
              FuriText(text: '種', furigana: 'しゅ', emphasize: true),
              FuriText(text: '類', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'しゅるい'),
        PhraseAnswer(
            translation: NA.t('jinruinorekishihanagai'),
            phraseParts: [
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '類', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '歴史', furigana: 'れきし'),
              FuriText(text: 'は'),
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
            ],
            answer: 'じんるい'),
      ]),
  Kanji(
      translation: NA.t('余'),
      kanji: '余',
      onYomi: 'ヨ',
      kunYomi: 'あま(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gohangaamatta'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'が'),
              FuriText(text: '余', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'あまった'),
        PhraseAnswer(
            translation: NA.t('okaneniyoyuuganai'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'に'),
              FuriText(text: '余', furigana: '？', emphasize: true),
              FuriText(text: '裕', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'よゆう'),
        PhraseAnswer(
            translation: NA.t('yokeinakotowoiwanaide'),
            phraseParts: [
              FuriText(text: '余', furigana: '？', emphasize: true),
              FuriText(text: '計', furigana: 'けい', emphasize: true),
              FuriText(text: 'なことを'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないで'),
            ],
            answer: 'よけい'),
      ]),
  Kanji(
      translation: NA.t('王'),
      kanji: '王',
      onYomi: 'オウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('raionhadoubutsunoousamada'),
            phraseParts: [
              FuriText(text: 'ライオン', furigana: 'lion'),
              FuriText(text: 'は'),
              FuriText(text: '動物', furigana: 'どうぶつ'),
              FuriText(text: 'の'),
              FuriText(text: '王', furigana: '？', emphasize: true),
              FuriText(text: '様', furigana: 'さま', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'おうさま'),
        PhraseAnswer(
            translation: NA.t('erizabesujoouhayuumeidesu'),
            phraseParts: [
              FuriText(text: 'エリザベス', furigana: 'Elizabeth'),
              FuriText(text: '女', furigana: 'じょ', emphasize: true),
              FuriText(text: '王', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '有名', furigana: 'ゆうめい'),
              FuriText(text: 'です'),
            ],
            answer: 'じょおう'),
        PhraseAnswer(
            translation: NA.t('ehonnioujisamagadetekuru'),
            phraseParts: [
              FuriText(text: '絵本', furigana: 'えほん'),
              FuriText(text: 'に'),
              FuriText(text: '王', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'じ', emphasize: true),
              FuriText(text: '様', furigana: 'さま'),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'てくる'),
            ],
            answer: 'おうじ'),
      ]),
  Kanji(
      translation: NA.t('返'),
      kanji: '返',
      onYomi: 'ヘン',
      kunYomi: 'かえ(す), かえ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toshokannihonwokaesu'),
            phraseParts: [
              FuriText(text: '図書館', furigana: 'としょかん'),
              FuriText(text: 'に'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '返', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'かえす'),
        PhraseAnswer(
            translation: NA.t('meerunohenjigakonai'),
            phraseParts: [
              FuriText(text: 'メール', furigana: 'email'),
              FuriText(text: 'の'),
              FuriText(text: '返', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'こ'),
              FuriText(text: 'ない'),
            ],
            answer: 'へんじ'),
        PhraseAnswer(
            translation: NA.t('konokutsuwohenpinshitai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'を'),
              FuriText(text: '返', furigana: '？', emphasize: true),
              FuriText(text: '品', furigana: 'ぴん', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'へんぴん'),
      ]),
  Kanji(
      translation: NA.t('妻'),
      kanji: '妻',
      onYomi: 'サイ',
      kunYomi: 'つま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsumatoeigawominiiku'),
            phraseParts: [
              FuriText(text: '妻', furigana: '？', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'つま'),
        PhraseAnswer(
            translation: NA.t('otonarinogofusaihashinsetsudesu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '隣', furigana: 'となり'),
              FuriText(text: 'のご'),
              FuriText(text: '夫', furigana: 'ふ', emphasize: true),
              FuriText(text: '妻', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '親切', furigana: 'しんせつ'),
              FuriText(text: 'です'),
            ],
            answer: 'ふさい'),
        PhraseAnswer(
            translation: NA.t('aisaibentouwotaberu'),
            phraseParts: [
              FuriText(text: '愛', furigana: 'あい', emphasize: true),
              FuriText(text: '妻', furigana: '？', emphasize: true),
              FuriText(text: '弁当', furigana: 'べんとう'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'あいさい'),
      ]),
  Kanji(
      translation: NA.t('背'),
      kanji: '背',
      onYomi: 'ハイ',
      kunYomi: 'せ, せい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senakagakayui'),
            phraseParts: [
              FuriText(text: '背', furigana: '？', emphasize: true),
              FuriText(text: '中', furigana: 'なか', emphasize: true),
              FuriText(text: 'がかゆい'),
            ],
            answer: 'せなか'),
        PhraseAnswer(
            translation: NA.t('shashinnohaikeigakireidesu'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'の'),
              FuriText(text: '背', furigana: '？', emphasize: true),
              FuriText(text: '景', furigana: 'けい', emphasize: true),
              FuriText(text: 'がきれいです'),
            ],
            answer: 'はいけい'),
        PhraseAnswer(
            translation: NA.t('mousukoshisegatakakunaritai'),
            phraseParts: [
              FuriText(text: 'もう'),
              FuriText(text: '少', furigana: 'すこ'),
              FuriText(text: 'し'),
              FuriText(text: '背', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'くなりたい'),
            ],
            answer: 'せ'),
      ]),
  Kanji(
      translation: NA.t('熱'),
      kanji: '熱',
      onYomi: 'ネツ',
      kunYomi: 'あつ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoochahaatsui'),
            phraseParts: [
              FuriText(text: 'このお'),
              FuriText(text: '茶', furigana: 'ちゃ'),
              FuriText(text: 'は'),
              FuriText(text: '熱', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'あつい'),
        PhraseAnswer(
            translation: NA.t('kinoukaranetsugaaru'),
            phraseParts: [
              FuriText(text: '昨日', furigana: 'きのう'),
              FuriText(text: 'から'),
              FuriText(text: '熱', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ねつ'),
        PhraseAnswer(
            translation: NA.t('kanojohanesshinnibenkyoushiteiru'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '熱', furigana: '？', emphasize: true),
              FuriText(text: '心', furigana: 'しん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'している'),
            ],
            answer: 'ねっしん'),
      ]),
  Kanji(
      translation: NA.t('宿'),
      kanji: '宿',
      onYomi: 'シュク',
      kunYomi: 'やど',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('onsennoyadowoyoyakushita'),
            phraseParts: [
              FuriText(text: '温泉', furigana: 'おんせん'),
              FuriText(text: 'の'),
              FuriText(text: '宿', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '予約', furigana: 'よやく'),
              FuriText(text: 'した'),
            ],
            answer: 'やど'),
        PhraseAnswer(
            translation: NA.t('natsuyasuminoshukudaigaowaranai'),
            phraseParts: [
              FuriText(text: '夏休', furigana: 'なつやす'),
              FuriText(text: 'みの'),
              FuriText(text: '宿', furigana: '？', emphasize: true),
              FuriText(text: '題', furigana: 'だい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わらない'),
            ],
            answer: 'しゅくだい'),
        PhraseAnswer(
            translation: NA.t('shinjukuekihaookii'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '宿', furigana: '？', emphasize: true),
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'は'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'しんじゅく'),
      ]),
  Kanji(
      translation: NA.t('薬'),
      kanji: '薬',
      onYomi: 'ヤク',
      kunYomi: 'くすり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shokugonikusuriwonomu'),
            phraseParts: [
              FuriText(text: '食後', furigana: 'しょくご'),
              FuriText(text: 'に'),
              FuriText(text: '薬', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'くすり'),
        PhraseAnswer(
            translation: NA.t('konochikakuniyakkyokuhaarimasuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'くに'),
              FuriText(text: '薬', furigana: '？', emphasize: true),
              FuriText(text: '局', furigana: 'きょく', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'やっきょく'),
        PhraseAnswer(
            translation: NA.t('megusuriwosasu'),
            phraseParts: [
              FuriText(text: '目', furigana: 'め', emphasize: true),
              FuriText(text: '薬', furigana: '？', emphasize: true),
              FuriText(text: 'をさす'),
            ],
            answer: 'めぐすり'),
      ]),
  Kanji(
      translation: NA.t('険'),
      kanji: '険',
      onYomi: 'ケン',
      kunYomi: 'けわ(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokohakikendesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '危', furigana: 'き', emphasize: true),
              FuriText(text: '険', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きけん'),
        PhraseAnswer(
            translation: NA.t('hokennihaitteimasuka'),
            phraseParts: [
              FuriText(text: '保', furigana: 'ほ', emphasize: true),
              FuriText(text: '険', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'っていますか？'),
            ],
            answer: 'ほけん'),
        PhraseAnswer(
            translation: NA.t('konoyamahakewashii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'は'),
              FuriText(text: '険', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'けわしい'),
      ]),
  Kanji(
      translation: NA.t('頼'),
      kanji: '頼',
      onYomi: 'ライ',
      kunYomi: 'たの(む), たよ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachinitetsudaiwotanomu'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'に'),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'いを'),
              FuriText(text: '頼', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'たのむ'),
        PhraseAnswer(
            translation: NA.t('anihatayorininaru'),
            phraseParts: [
              FuriText(text: '兄', furigana: 'あに'),
              FuriText(text: 'は'),
              FuriText(text: '頼', furigana: '？', emphasize: true),
              FuriText(text: 'りに', emphasize: true),
              FuriText(text: 'なる'),
            ],
            answer: 'たよりに'),
        PhraseAnswer(
            translation: NA.t('karewoshinraishiteimasu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'を'),
              FuriText(text: '信', furigana: 'しん', emphasize: true),
              FuriText(text: '頼', furigana: '？', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'しんらい'),
      ]),
  Kanji(
      translation: NA.t('覚'),
      kanji: '覚',
      onYomi: 'カク',
      kunYomi: 'おぼ(える), さ(める), さ(ます)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanjiwooboeru'),
            phraseParts: [
              FuriText(text: '漢字', furigana: 'かんじ'),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'おぼえる'),
        PhraseAnswer(
            translation: NA.t('asagojinimegasameta'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: '五時', furigana: 'ごじ'),
              FuriText(text: 'に'),
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'が'),
              FuriText(text: '覚', furigana: '？', emphasize: true),
              FuriText(text: 'めた', emphasize: true),
            ],
            answer: 'さめた'),
        PhraseAnswer(
            translation: NA.t('samukuteyubinokankakuganai'),
            phraseParts: [
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'くて'),
              FuriText(text: '指', furigana: 'ゆび'),
              FuriText(text: 'の'),
              FuriText(text: '感', furigana: 'かん', emphasize: true),
              FuriText(text: '覚', furigana: '？', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'かんかく'),
      ]),
  Kanji(
      translation: NA.t('船'),
      kanji: '船',
      onYomi: 'セン',
      kunYomi: 'ふね, ふな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('funedeshimaniiku'),
            phraseParts: [
              FuriText(text: '船', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '島', furigana: 'しま'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ふね'),
        PhraseAnswer(
            translation: NA.t('kodomonifuusenwoageru'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'に'),
              FuriText(text: '風', furigana: 'ふう', emphasize: true),
              FuriText(text: '船', furigana: '？', emphasize: true),
              FuriText(text: 'をあげる'),
            ],
            answer: 'ふうせん'),
        PhraseAnswer(
            translation: NA.t('funayoishita'),
            phraseParts: [
              FuriText(text: '船', furigana: '？', emphasize: true),
              FuriText(text: '酔', furigana: 'よ', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ふなよい'),
      ]),
  Kanji(
      translation: NA.t('途'),
      kanji: '途',
      onYomi: 'ト',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tochuudemichinimayotta'),
            phraseParts: [
              FuriText(text: '途', furigana: '？', emphasize: true),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'に'),
              FuriText(text: '迷', furigana: 'まよ'),
              FuriText(text: 'った'),
            ],
            answer: 'とちゅう'),
        PhraseAnswer(
            translation: NA.t('iewodetatotanamegafuttekita'),
            phraseParts: [
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
              FuriText(text: '途', furigana: '？', emphasize: true),
              FuriText(text: '端', furigana: 'たん', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: 'ふ'),
              FuriText(text: 'ってきた'),
            ],
            answer: 'とたん'),
        PhraseAnswer(
            translation: NA.t('chuutohanpahayokunai'),
            phraseParts: [
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '途', furigana: '？', emphasize: true),
              FuriText(text: '半', furigana: 'はん', emphasize: true),
              FuriText(text: '端', furigana: 'ぱ', emphasize: true),
              FuriText(text: 'はよくない'),
            ],
            answer: 'ちゅうとはんぱ'),
      ]),
  Kanji(
      translation: NA.t('許'),
      kanji: '許',
      onYomi: 'キョ',
      kunYomi: 'ゆる(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('doukayurushitekudasai'),
            phraseParts: [
              FuriText(text: 'どうか'),
              FuriText(text: '許', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'ゆるして'),
        PhraseAnswer(
            translation: NA.t('oyanokyokawomorau'),
            phraseParts: [
              FuriText(text: '親', furigana: 'おや'),
              FuriText(text: 'の'),
              FuriText(text: '許', furigana: '？', emphasize: true),
              FuriText(text: '可', furigana: 'か', emphasize: true),
              FuriText(text: 'をもらう'),
            ],
            answer: 'きょか'),
        PhraseAnswer(
            translation: NA.t('kurumanomenkyowotoritai'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'の'),
              FuriText(text: '免', furigana: 'めん', emphasize: true),
              FuriText(text: '許', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'りたい'),
            ],
            answer: 'めんきょ'),
      ]),
  Kanji(
      translation: NA.t('抜'),
      kanji: '抜',
      onYomi: 'バツ',
      kunYomi: 'ぬ(く), ぬ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('haishadehawonuita'),
            phraseParts: [
              FuriText(text: '歯医者', furigana: 'はいしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '歯', furigana: 'は'),
              FuriText(text: 'を'),
              FuriText(text: '抜', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'ぬいた'),
        PhraseAnswer(
            translation: NA.t('saikinkamigayokunukeru'),
            phraseParts: [
              FuriText(text: '最近', furigana: 'さいきん'),
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'がよく'),
              FuriText(text: '抜', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'ぬける'),
        PhraseAnswer(
            translation: NA.t('karenoutahabatsugunniumai'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'の'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'は'),
              FuriText(text: '抜', furigana: '？', emphasize: true),
              FuriText(text: '群', furigana: 'ぐん', emphasize: true),
              FuriText(text: 'にうまい'),
            ],
            answer: 'ばつぐん'),
      ]),
  Kanji(
      translation: NA.t('便'),
      kanji: '便',
      onYomi: 'ベン, ビン',
      kunYomi: 'たよ(り)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sumahohabenridesu'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'は'),
              FuriText(text: '便', furigana: '？', emphasize: true),
              FuriText(text: '利', furigana: 'り', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'べんり'),
        PhraseAnswer(
            translation: NA.t('yuubingatodoita'),
            phraseParts: [
              FuriText(text: '郵', furigana: 'ゆう', emphasize: true),
              FuriText(text: '便', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'ゆうびん'),
        PhraseAnswer(
            translation: NA.t('basuganakutefubenda'),
            phraseParts: [
              FuriText(text: 'バス', furigana: 'bus'),
              FuriText(text: 'がなくて'),
              FuriText(text: '不', furigana: 'ふ', emphasize: true),
              FuriText(text: '便', furigana: '？', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ふべん'),
      ]),
  Kanji(
      translation: NA.t('留'),
      kanji: '留',
      onYomi: 'リュウ, ル',
      kunYomi: 'と(まる), と(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihonniryuugakushitai'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'に'),
              FuriText(text: '留', furigana: '？', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'りゅうがく'),
        PhraseAnswer(
            translation: NA.t('botanwotomeru'),
            phraseParts: [
              FuriText(text: 'ボタン', furigana: 'button'),
              FuriText(text: 'を'),
              FuriText(text: '留', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'とめる'),
        PhraseAnswer(
            translation: NA.t('rusudennimesseejiwonokosu'),
            phraseParts: [
              FuriText(text: '留', furigana: '？', emphasize: true),
              FuriText(text: '守', furigana: 'す', emphasize: true),
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: 'メッセージ', furigana: 'message'),
              FuriText(text: 'を'),
              FuriText(text: '残', furigana: 'のこ'),
              FuriText(text: 'す'),
            ],
            answer: 'るすでん'),
      ]),
  Kanji(
      translation: NA.t('罪'),
      kanji: '罪',
      onYomi: 'ザイ',
      kunYomi: 'つみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsumiwomitomeru'),
            phraseParts: [
              FuriText(text: '罪', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '認', furigana: 'みと'),
              FuriText(text: 'める'),
            ],
            answer: 'つみ'),
        PhraseAnswer(
            translation: NA.t('hanzainosukunaimachi'),
            phraseParts: [
              FuriText(text: '犯', furigana: 'はん', emphasize: true),
              FuriText(text: '罪', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '少', furigana: 'すく'),
              FuriText(text: 'ない'),
              FuriText(text: '町', furigana: 'まち'),
            ],
            answer: 'はんざい'),
        PhraseAnswer(
            translation: NA.t('shachougashazaishita'),
            phraseParts: [
              FuriText(text: '社長', furigana: 'しゃちょう'),
              FuriText(text: 'が'),
              FuriText(text: '謝', furigana: 'しゃ', emphasize: true),
              FuriText(text: '罪', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しゃざい'),
      ]),
  Kanji(
      translation: NA.t('努'),
      kanji: '努',
      onYomi: 'ド',
      kunYomi: 'つと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yumenotamenidoryokusuru'),
            phraseParts: [
              FuriText(text: '夢', furigana: 'ゆめ'),
              FuriText(text: 'のために'),
              FuriText(text: '努', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'どりょく'),
        PhraseAnswer(
            translation: NA.t('kanojohadoryokukadesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '努', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'どりょくか'),
        PhraseAnswer(
            translation: NA.t('saabisunokoujounitsutomemasu'),
            phraseParts: [
              FuriText(text: 'サービス', furigana: 'service'),
              FuriText(text: 'の'),
              FuriText(text: '向上', furigana: 'こうじょう'),
              FuriText(text: 'に'),
              FuriText(text: '努', furigana: '？', emphasize: true),
              FuriText(text: 'めます', emphasize: true),
            ],
            answer: 'つとめます'),
      ]),
  Kanji(
      translation: NA.t('精'),
      kanji: '精',
      onYomi: 'セイ, ショウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('seishintekinitsukareta'),
            phraseParts: [
              FuriText(text: '精', furigana: '？', emphasize: true),
              FuriText(text: '神', furigana: 'しん', emphasize: true),
              FuriText(text: '的', furigana: 'てき'),
              FuriText(text: 'に'),
              FuriText(text: '疲', furigana: 'つか'),
              FuriText(text: 'れた'),
            ],
            answer: 'せいしん'),
        PhraseAnswer(
            translation: NA.t('seiippaiganbarimasu'),
            phraseParts: [
              FuriText(text: '精', furigana: '？', emphasize: true),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '杯', furigana: 'ぱい', emphasize: true),
              FuriText(text: '頑張', furigana: 'がんば'),
              FuriText(text: 'ります'),
            ],
            answer: 'せいいっぱい'),
        PhraseAnswer(
            translation: NA.t('ekideunchinwoseisansuru'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '運賃', furigana: 'うんちん'),
              FuriText(text: 'を'),
              FuriText(text: '精', furigana: '？', emphasize: true),
              FuriText(text: '算', furigana: 'さん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'せいさん'),
      ]),
  Kanji(
      translation: NA.t('散'),
      kanji: '散',
      onYomi: 'サン',
      kunYomi: 'ち(る), ち(らす)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakuragachitta'),
            phraseParts: [
              FuriText(text: '桜', furigana: 'さくら'),
              FuriText(text: 'が'),
              FuriText(text: '散', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'ちった'),
        PhraseAnswer(
            translation: NA.t('inunosanponiiku'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'の'),
              FuriText(text: '散', furigana: '？', emphasize: true),
              FuriText(text: '歩', furigana: 'ぽ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'さんぽ'),
        PhraseAnswer(
            translation: NA.t('sukinabandogakaisanshita'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: 'バンド', furigana: 'band'),
              FuriText(text: 'が'),
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: '散', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かいさん'),
      ]),
  Kanji(
      translation: NA.t('婚'),
      kanji: '婚',
      onYomi: 'コン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihakekkonshiteimasu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '結', furigana: 'けっ', emphasize: true),
              FuriText(text: '婚', furigana: '？', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'けっこん'),
        PhraseAnswer(
            translation: NA.t('ryoushinharikonshita'),
            phraseParts: [
              FuriText(text: '両親', furigana: 'りょうしん'),
              FuriText(text: 'は'),
              FuriText(text: '離', furigana: 'り', emphasize: true),
              FuriText(text: '婚', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'りこん'),
        PhraseAnswer(
            translation: NA.t('konyakuyubiwawomoratta'),
            phraseParts: [
              FuriText(text: '婚', furigana: '？', emphasize: true),
              FuriText(text: '約', furigana: 'やく', emphasize: true),
              FuriText(text: '指輪', furigana: 'ゆびわ'),
              FuriText(text: 'をもらった'),
            ],
            answer: 'こんやく'),
      ]),
  Kanji(
      translation: NA.t('喜'),
      kanji: '喜',
      onYomi: 'キ',
      kunYomi: 'よろこ(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('purezentonihahagayorokonda'),
            phraseParts: [
              FuriText(text: 'プレゼント', furigana: 'present'),
              FuriText(text: 'に'),
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'が'),
              FuriText(text: '喜', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'よろこんだ'),
        PhraseAnswer(
            translation: NA.t('yorokondetetsudaimasu'),
            phraseParts: [
              FuriText(text: '喜', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'います'),
            ],
            answer: 'よろこんで'),
        PhraseAnswer(
            translation: NA.t('korehakigekidesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '喜', furigana: '？', emphasize: true),
              FuriText(text: '劇', furigana: 'げき', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きげき'),
      ]),
  Kanji(
      translation: NA.t('浮'),
      kanji: '浮',
      onYomi: 'フ',
      kunYomi: 'う(く), う(かぶ), うわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('funegauminiukandeiru'),
            phraseParts: [
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'に'),
              FuriText(text: '浮', furigana: '？', emphasize: true),
              FuriText(text: 'かんで', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'うかんで'),
        PhraseAnswer(
            translation: NA.t('ukiwadeasobu'),
            phraseParts: [
              FuriText(text: '浮', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '輪', furigana: 'わ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'うきわ'),
        PhraseAnswer(
            translation: NA.t('karehauwakiwoshita'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '浮', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'うわき'),
      ]),
  Kanji(
      translation: NA.t('絶'),
      kanji: '絶',
      onYomi: 'ゼツ',
      kunYomi: 'た(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahazettaikatsu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '絶', furigana: '？', emphasize: true),
              FuriText(text: '対', furigana: 'たい', emphasize: true),
              FuriText(text: '勝', furigana: 'か'),
              FuriText(text: 'つ'),
            ],
            answer: 'ぜったい'),
        PhraseAnswer(
            translation: NA.t('kyouryuuhazetsumetsushita'),
            phraseParts: [
              FuriText(text: '恐竜', furigana: 'きょうりゅう'),
              FuriText(text: 'は'),
              FuriText(text: '絶', furigana: '？', emphasize: true),
              FuriText(text: '滅', furigana: 'めつ', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ぜつめつ'),
        PhraseAnswer(
            translation: NA.t('kowakutekizetsushita'),
            phraseParts: [
              FuriText(text: '怖', furigana: 'こわ'),
              FuriText(text: 'くて'),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '絶', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'きぜつ'),
      ]),
  Kanji(
      translation: NA.t('幸'),
      kanji: '幸',
      onYomi: 'コウ',
      kunYomi: 'さいわ(い), さち, しあわ(せ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('futarideshiawaseninattene'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'で'),
              FuriText(text: '幸', furigana: '？', emphasize: true),
              FuriText(text: 'せに', emphasize: true),
              FuriText(text: 'なってね'),
            ],
            answer: 'しあわせに'),
        PhraseAnswer(
            translation: NA.t('kouunwoinorimasu'),
            phraseParts: [
              FuriText(text: '幸', furigana: '？', emphasize: true),
              FuriText(text: '運', furigana: 'うん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '祈', furigana: 'いの'),
              FuriText(text: 'ります'),
            ],
            answer: 'こううん'),
        PhraseAnswer(
            translation: NA.t('saiwaikegahanakatta'),
            phraseParts: [
              FuriText(text: '幸', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'けがはなかった'),
            ],
            answer: 'さいわい'),
      ]),
  Kanji(
      translation: NA.t('押'),
      kanji: '押',
      onYomi: 'オウ',
      kunYomi: 'お(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konobotanwooshitekudasai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'ボタン', furigana: 'button'),
              FuriText(text: 'を'),
              FuriText(text: '押', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'おして'),
        PhraseAnswer(
            translation: NA.t('futonwooshiirenishimau'),
            phraseParts: [
              FuriText(text: '布団', furigana: 'ふとん'),
              FuriText(text: 'を'),
              FuriText(text: '押', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: '入', furigana: 'い', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: 'にしまう'),
            ],
            answer: 'おしいれ'),
        PhraseAnswer(
            translation: NA.t('ushirokaraosanaide'),
            phraseParts: [
              FuriText(text: '後', furigana: 'うし'),
              FuriText(text: 'ろから'),
              FuriText(text: '押', furigana: '？', emphasize: true),
              FuriText(text: 'さないで', emphasize: true),
            ],
            answer: 'おさないで'),
      ]),
  Kanji(
      translation: NA.t('倒'),
      kanji: '倒',
      onYomi: 'トウ',
      kunYomi: 'たお(れる), たお(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taifuudekigataoreta'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'で'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'が'),
              FuriText(text: '倒', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'たおれた'),
        PhraseAnswer(
            translation: NA.t('ryourihamendoukusai'),
            phraseParts: [
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'は'),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: '倒', furigana: '？', emphasize: true),
              FuriText(text: 'くさい'),
            ],
            answer: 'めんどう'),
        PhraseAnswer(
            translation: NA.t('hataraiteitakaishagatousanshita'),
            phraseParts: [
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'いていた'),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '倒', furigana: '？', emphasize: true),
              FuriText(text: '産', furigana: 'さん', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'とうさん'),
      ]),
  Kanji(
      translation: NA.t('等'),
      kanji: '等',
      onYomi: 'トウ',
      kunYomi: 'ひと(しい), など',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ittougaatatta'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '等', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '当', furigana: 'あ'),
              FuriText(text: 'たった'),
            ],
            answer: 'いっとう'),
        PhraseAnswer(
            translation: NA.t('byoudounashakaiwotsukuru'),
            phraseParts: [
              FuriText(text: '平', furigana: 'びょう', emphasize: true),
              FuriText(text: '等', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '社会', furigana: 'しゃかい'),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'びょうどう'),
        PhraseAnswer(
            translation: NA.t('keekiworokutoubunsuru'),
            phraseParts: [
              FuriText(text: 'ケーキ', furigana: 'cake'),
              FuriText(text: 'を'),
              FuriText(text: '六', furigana: 'ろく', emphasize: true),
              FuriText(text: '等', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ろくとうぶん'),
      ]),
  Kanji(
      translation: NA.t('老'),
      kanji: '老',
      onYomi: 'ロウ',
      kunYomi: 'お(いる), ふ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('roujinhoomudehataraku'),
            phraseParts: [
              FuriText(text: '老', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'ホーム', furigana: 'home'),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'ろうじん'),
        PhraseAnswer(
            translation: NA.t('rougonoseikatsugashinpaida'),
            phraseParts: [
              FuriText(text: '老', furigana: '？', emphasize: true),
              FuriText(text: '後', furigana: 'ご', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'が'),
              FuriText(text: '心配', furigana: 'しんぱい'),
              FuriText(text: 'だ'),
            ],
            answer: 'ろうご'),
        PhraseAnswer(
            translation: NA.t('keirounohihakugatsudesu'),
            phraseParts: [
              FuriText(text: '敬', furigana: 'けい', emphasize: true),
              FuriText(text: '老', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'は'),
              FuriText(text: '九月', furigana: 'くがつ'),
              FuriText(text: 'です'),
            ],
            answer: 'けいろう'),
      ]),
  Kanji(
      translation: NA.t('曲'),
      kanji: '曲',
      onYomi: 'キョク',
      kunYomi: 'ま(がる), ま(げる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsuginokadowohidarinimagaru'),
            phraseParts: [
              FuriText(text: '次', furigana: 'つぎ'),
              FuriText(text: 'の'),
              FuriText(text: '角', furigana: 'かど'),
              FuriText(text: 'を'),
              FuriText(text: '左', furigana: 'ひだり'),
              FuriText(text: 'に'),
              FuriText(text: '曲', furigana: '？', emphasize: true),
              FuriText(text: 'がる', emphasize: true),
            ],
            answer: 'まがる'),
        PhraseAnswer(
            translation: NA.t('konokyokugadaisukidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '曲', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大好', furigana: 'だいす'),
              FuriText(text: 'きです'),
            ],
            answer: 'きょく'),
        PhraseAnswer(
            translation: NA.t('supuunwomageru'),
            phraseParts: [
              FuriText(text: 'スプーン', furigana: 'spoon'),
              FuriText(text: 'を'),
              FuriText(text: '曲', furigana: '？', emphasize: true),
              FuriText(text: 'げる', emphasize: true),
            ],
            answer: 'まげる'),
      ]),
  Kanji(
      translation: NA.t('払'),
      kanji: '払',
      onYomi: '',
      kunYomi: 'はら(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaadodeharaemasuka'),
            phraseParts: [
              FuriText(text: 'カード', furigana: 'card'),
              FuriText(text: 'で'),
              FuriText(text: '払', furigana: '？', emphasize: true),
              FuriText(text: 'えます', emphasize: true),
              FuriText(text: 'か？'),
            ],
            answer: 'はらえます'),
        PhraseAnswer(
            translation: NA.t('shiharaiharaigetsudesu'),
            phraseParts: [
              FuriText(text: '支', furigana: 'し', emphasize: true),
              FuriText(text: '払', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '来月', furigana: 'らいげつ'),
              FuriText(text: 'です'),
            ],
            answer: 'しはらい'),
        PhraseAnswer(
            translation: NA.t('watashigazenbuharaimasu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'が'),
              FuriText(text: '全部', furigana: 'ぜんぶ'),
              FuriText(text: '払', furigana: '？', emphasize: true),
              FuriText(text: 'います', emphasize: true),
            ],
            answer: 'はらいます'),
      ]),
  Kanji(
      translation: NA.t('庭'),
      kanji: '庭',
      onYomi: 'テイ',
      kunYomi: 'にわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanisakuranokigaaru'),
            phraseParts: [
              FuriText(text: '庭', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '桜', furigana: 'さくら'),
              FuriText(text: 'の'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'がある'),
            ],
            answer: 'にわ'),
        PhraseAnswer(
            translation: NA.t('kouteidesakkaawosuru'),
            phraseParts: [
              FuriText(text: '校', furigana: 'こう', emphasize: true),
              FuriText(text: '庭', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'サッカー', furigana: 'soccer'),
              FuriText(text: 'をする'),
            ],
            answer: 'こうてい'),
        PhraseAnswer(
            translation: NA.t('kateiryourigatabetai'),
            phraseParts: [
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: '庭', furigana: '？', emphasize: true),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'が'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べたい'),
            ],
            answer: 'かてい'),
      ]),
  Kanji(
      translation: NA.t('徒'),
      kanji: '徒',
      onYomi: 'ト',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokurasunoseitohasanjuunindesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'クラス', furigana: 'class'),
              FuriText(text: 'の'),
              FuriText(text: '生', furigana: 'せい', emphasize: true),
              FuriText(text: '徒', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三十人', furigana: 'さんじゅうにん'),
              FuriText(text: 'です'),
            ],
            answer: 'せいと'),
        PhraseAnswer(
            translation: NA.t('ekikaratohogofundesu'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'から'),
              FuriText(text: '徒', furigana: '？', emphasize: true),
              FuriText(text: '歩', furigana: 'ほ', emphasize: true),
              FuriText(text: '五分', furigana: 'ごふん'),
              FuriText(text: 'です'),
            ],
            answer: 'とほ'),
        PhraseAnswer(
            translation: NA.t('kyoutogakyoukainiatsumaru'),
            phraseParts: [
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: '徒', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '教会', furigana: 'きょうかい'),
              FuriText(text: 'に'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'まる'),
            ],
            answer: 'きょうと'),
      ]),
  Kanji(
      translation: NA.t('勤'),
      kanji: '勤',
      onYomi: 'キン, ゴン',
      kunYomi: 'つと(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ginkounitsutometeimasu'),
            phraseParts: [
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: 'に'),
              FuriText(text: '勤', furigana: '？', emphasize: true),
              FuriText(text: 'めて', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'つとめて'),
        PhraseAnswer(
            translation: NA.t('denshadetsuukinsuru'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '勤', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'つうきん'),
        PhraseAnswer(
            translation: NA.t('oosakanitenkinninatta'),
            phraseParts: [
              FuriText(text: '大阪', furigana: 'おおさか'),
              FuriText(text: 'に'),
              FuriText(text: '転', furigana: 'てん', emphasize: true),
              FuriText(text: '勤', furigana: '？', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'てんきん'),
      ]),
  Kanji(
      translation: NA.t('遅'),
      kanji: '遅',
      onYomi: 'チ',
      kunYomi: 'おく(れる), おそ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('osokunattesumimasen'),
            phraseParts: [
              FuriText(text: '遅', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: 'なってすみません'),
            ],
            answer: 'おそく'),
        PhraseAnswer(
            translation: NA.t('denshagajuppunokureta'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '十分', furigana: 'じゅっぷん'),
              FuriText(text: '遅', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'おくれた'),
        PhraseAnswer(
            translation: NA.t('ashitahachikokushinaidene'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '遅', furigana: '？', emphasize: true),
              FuriText(text: '刻', furigana: 'こく', emphasize: true),
              FuriText(text: 'しないでね'),
            ],
            answer: 'ちこく'),
      ]),
  Kanji(
      translation: NA.t('居'),
      kanji: '居',
      onYomi: 'キョ, コ',
      kunYomi: 'い(る), お(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('imadeterebiwomiru'),
            phraseParts: [
              FuriText(text: '居', furigana: '？', emphasize: true),
              FuriText(text: '間', furigana: 'ま', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'テレビ', furigana: 'TV'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'いま'),
        PhraseAnswer(
            translation: NA.t('izakayadenomu'),
            phraseParts: [
              FuriText(text: '居', furigana: '？', emphasize: true),
              FuriText(text: '酒', furigana: 'ざか', emphasize: true),
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'いざかや'),
        PhraseAnswer(
            translation: NA.t('ryoushintodoukyoshiteimasu'),
            phraseParts: [
              FuriText(text: '両親', furigana: 'りょうしん'),
              FuriText(text: 'と'),
              FuriText(text: '同', furigana: 'どう', emphasize: true),
              FuriText(text: '居', furigana: '？', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'どうきょ'),
      ]),
  Kanji(
      translation: NA.t('雑'),
      kanji: '雑',
      onYomi: 'ザツ, ゾウ',
      kunYomi: 'まじ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konbinidezasshiwokau'),
            phraseParts: [
              FuriText(text: 'コンビニ', furigana: 'store'),
              FuriText(text: 'で'),
              FuriText(text: '雑', furigana: '？', emphasize: true),
              FuriText(text: '誌', furigana: 'し', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ざっし'),
        PhraseAnswer(
            translation: NA.t('fukuzatsunamondaidesune'),
            phraseParts: [
              FuriText(text: '複', furigana: 'ふく', emphasize: true),
              FuriText(text: '雑', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'ですね'),
            ],
            answer: 'ふくざつ'),
        PhraseAnswer(
            translation: NA.t('zoukindeyukawofuku'),
            phraseParts: [
              FuriText(text: '雑', furigana: '？', emphasize: true),
              FuriText(text: '巾', furigana: 'きん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '床', furigana: 'ゆか'),
              FuriText(text: 'を'),
              FuriText(text: '拭', furigana: 'ふ'),
              FuriText(text: 'く'),
            ],
            answer: 'ぞうきん'),
      ]),
  Kanji(
      translation: NA.t('招'),
      kanji: '招',
      onYomi: 'ショウ',
      kunYomi: 'まね(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachiwoienimaneku'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'を'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'に'),
              FuriText(text: '招', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'まねく'),
        PhraseAnswer(
            translation: NA.t('kekkonshikinishoutaisareta'),
            phraseParts: [
              FuriText(text: '結婚式', furigana: 'けっこんしき'),
              FuriText(text: 'に'),
              FuriText(text: '招', furigana: '？', emphasize: true),
              FuriText(text: '待', furigana: 'たい', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'しょうたい'),
        PhraseAnswer(
            translation: NA.t('misenimanekinekogaaru'),
            phraseParts: [
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'に'),
              FuriText(text: '招', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '猫', furigana: 'ねこ', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'まねきねこ'),
      ]),
  Kanji(
      translation: NA.t('困'),
      kanji: '困',
      onYomi: 'コン',
      kunYomi: 'こま(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('okaneganakutekomatteimasu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'がなくて'),
              FuriText(text: '困', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'こまって'),
        PhraseAnswer(
            translation: NA.t('komattatokihadenwashitene'),
            phraseParts: [
              FuriText(text: '困', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
              FuriText(text: '時', furigana: 'とき'),
              FuriText(text: 'は'),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'してね'),
            ],
            answer: 'こまった'),
        PhraseAnswer(
            translation: NA.t('mizuganakerebaseikatsuhakonnanda'),
            phraseParts: [
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'がなければ'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'は'),
              FuriText(text: '困', furigana: '？', emphasize: true),
              FuriText(text: '難', furigana: 'なん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'こんなん'),
      ]),
  Kanji(
      translation: NA.t('欠'),
      kanji: '欠',
      onYomi: 'ケツ, ケン',
      kunYomi: 'か(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('osaragakaketeiru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '皿', furigana: 'さら'),
              FuriText(text: 'が'),
              FuriText(text: '欠', furigana: '？', emphasize: true),
              FuriText(text: 'けて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'かけて'),
        PhraseAnswer(
            translation: NA.t('ashitanojugyouhakessekishimasu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'の'),
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'は'),
              FuriText(text: '欠', furigana: '？', emphasize: true),
              FuriText(text: '席', furigana: 'せき', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'けっせき'),
        PhraseAnswer(
            translation: NA.t('mizuhaseikatsunikakasenai'),
            phraseParts: [
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'は'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'に'),
              FuriText(text: '欠', furigana: '？', emphasize: true),
              FuriText(text: 'かせない', emphasize: true),
            ],
            answer: 'かかせない'),
      ]),
  Kanji(
      translation: NA.t('更'),
      kanji: '更',
      onYomi: 'コウ',
      kunYomi: 'さら(に), ふ(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahasaranisamukunaru'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '更', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'くなる'),
            ],
            answer: 'さらに'),
        PhraseAnswer(
            translation: NA.t('menkyowokoushinsuru'),
            phraseParts: [
              FuriText(text: '免許', furigana: 'めんきょ'),
              FuriText(text: 'を'),
              FuriText(text: '更', furigana: '？', emphasize: true),
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こうしん'),
        PhraseAnswer(
            translation: NA.t('yofukashihakaradaniwarui'),
            phraseParts: [
              FuriText(text: '夜', furigana: 'よ', emphasize: true),
              FuriText(text: '更', furigana: '？', emphasize: true),
              FuriText(text: 'かし', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'に'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'い'),
            ],
            answer: 'よふかし'),
      ]),
  Kanji(
      translation: NA.t('刻'),
      kanji: '刻',
      onYomi: 'コク',
      kunYomi: 'きざ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tamanegiwokizamu'),
            phraseParts: [
              FuriText(text: '玉', furigana: 'たま'),
              FuriText(text: 'ねぎを'),
              FuriText(text: '刻', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'きざむ'),
        PhraseAnswer(
            translation: NA.t('denshanojikokuhyouwomiru'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: '刻', furigana: '？', emphasize: true),
              FuriText(text: '表', furigana: 'ひょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'じこくひょう'),
        PhraseAnswer(
            translation: NA.t('neboushitechikokushita'),
            phraseParts: [
              FuriText(text: '寝坊', furigana: 'ねぼう'),
              FuriText(text: 'して'),
              FuriText(text: '遅', furigana: 'ち', emphasize: true),
              FuriText(text: '刻', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ちこく'),
      ]),
  Kanji(
      translation: NA.t('賛'),
      kanji: '賛',
      onYomi: 'サン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihasanseidesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '賛', furigana: '？', emphasize: true),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'さんせい'),
        PhraseAnswer(
            translation: NA.t('ikennosanpigawakareru'),
            phraseParts: [
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'の'),
              FuriText(text: '賛', furigana: '？', emphasize: true),
              FuriText(text: '否', furigana: 'ぴ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '分', furigana: 'わ'),
              FuriText(text: 'かれる'),
            ],
            answer: 'さんぴ'),
        PhraseAnswer(
            translation: NA.t('shinkyokugazessanhatsubaichuudesu'),
            phraseParts: [
              FuriText(text: '新曲', furigana: 'しんきょく'),
              FuriText(text: 'が'),
              FuriText(text: '絶', furigana: 'ぜっ', emphasize: true),
              FuriText(text: '賛', furigana: '？', emphasize: true),
              FuriText(text: '発売中', furigana: 'はつばいちゅう'),
              FuriText(text: 'です'),
            ],
            answer: 'ぜっさん'),
      ]),
  Kanji(
      translation: NA.t('抱'),
      kanji: '抱',
      onYomi: 'ホウ',
      kunYomi: 'だ(く), いだ(く), かか(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('akachanwodaku'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'ちゃんを'),
              FuriText(text: '抱', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'だく'),
        PhraseAnswer(
            translation: NA.t('nayamiwokakaeteiru'),
            phraseParts: [
              FuriText(text: '悩', furigana: 'なや'),
              FuriText(text: 'みを'),
              FuriText(text: '抱', furigana: '？', emphasize: true),
              FuriText(text: 'えて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'かかえて'),
        PhraseAnswer(
            translation: NA.t('shinnennohoufuhanandesuka'),
            phraseParts: [
              FuriText(text: '新年', furigana: 'しんねん'),
              FuriText(text: 'の'),
              FuriText(text: '抱', furigana: '？', emphasize: true),
              FuriText(text: '負', furigana: 'ふ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ほうふ'),
      ]),
  Kanji(
      translation: NA.t('犯'),
      kanji: '犯',
      onYomi: 'ハン',
      kunYomi: 'おか(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanninhadareda'),
            phraseParts: [
              FuriText(text: '犯', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'にん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'だ？'),
            ],
            answer: 'はんにん'),
        PhraseAnswer(
            translation: NA.t('onajimisuwookashita'),
            phraseParts: [
              FuriText(text: '同', furigana: 'おな'),
              FuriText(text: 'じ'),
              FuriText(text: 'ミス', furigana: 'mistake'),
              FuriText(text: 'を'),
              FuriText(text: '犯', furigana: '？', emphasize: true),
              FuriText(text: 'した', emphasize: true),
            ],
            answer: 'おかした'),
        PhraseAnswer(
            translation: NA.t('bouhankamerawotsukeru'),
            phraseParts: [
              FuriText(text: '防', furigana: 'ぼう', emphasize: true),
              FuriText(text: '犯', furigana: '？', emphasize: true),
              FuriText(text: 'カメラ', furigana: 'camera'),
              FuriText(text: 'を'),
              FuriText(text: '付', furigana: 'つ'),
              FuriText(text: 'ける'),
            ],
            answer: 'ぼうはん'),
      ]),
  Kanji(
      translation: NA.t('恐'),
      kanji: '恐',
      onYomi: 'キョウ',
      kunYomi: 'おそ(れる), こわ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('osoroshiijikengaokita'),
            phraseParts: [
              FuriText(text: '恐', furigana: '？', emphasize: true),
              FuriText(text: 'ろしい', emphasize: true),
              FuriText(text: '事件', furigana: 'じけん'),
              FuriText(text: 'が'),
              FuriText(text: '起', furigana: 'お'),
              FuriText(text: 'きた'),
            ],
            answer: 'おそろしい'),
        PhraseAnswer(
            translation: NA.t('osorakuamegafurudeshou'),
            phraseParts: [
              FuriText(text: '恐', furigana: '？', emphasize: true),
              FuriText(text: 'らく', emphasize: true),
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'が'),
              FuriText(text: '降', furigana: 'ふ'),
              FuriText(text: 'るでしょう'),
            ],
            answer: 'おそらく'),
        PhraseAnswer(
            translation: NA.t('musukohakyouryuugasukidesu'),
            phraseParts: [
              FuriText(text: '息子', furigana: 'むすこ'),
              FuriText(text: 'は'),
              FuriText(text: '恐', furigana: '？', emphasize: true),
              FuriText(text: '竜', furigana: 'りゅう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'きょうりゅう'),
      ]),
  Kanji(
      translation: NA.t('息'),
      kanji: '息',
      onYomi: 'ソク',
      kunYomi: 'いき, むす(こ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ookikuikiwosuttekudasai'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きく'),
              FuriText(text: '息', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '吸', furigana: 'す'),
              FuriText(text: 'ってください'),
            ],
            answer: 'いき'),
        PhraseAnswer(
            translation: NA.t('musukohachuugakuseidesu'),
            phraseParts: [
              FuriText(text: '息', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '中学生', furigana: 'ちゅうがくせい'),
              FuriText(text: 'です'),
            ],
            answer: 'むすこ'),
        PhraseAnswer(
            translation: NA.t('sukoshikyuusokuwotorimashou'),
            phraseParts: [
              FuriText(text: '少', furigana: 'すこ'),
              FuriText(text: 'し'),
              FuriText(text: '休', furigana: 'きゅう', emphasize: true),
              FuriText(text: '息', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'りましょう'),
            ],
            answer: 'きゅうそく'),
      ]),
  Kanji(
      translation: NA.t('遠'),
      kanji: '遠',
      onYomi: 'エン',
      kunYomi: 'とお(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekihakokokaratooidesuka'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'はここから'),
              FuriText(text: '遠', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'とおい'),
        PhraseAnswer(
            translation: NA.t('enryoshinaidekudasai'),
            phraseParts: [
              FuriText(text: '遠', furigana: '？', emphasize: true),
              FuriText(text: '慮', furigana: 'りょ', emphasize: true),
              FuriText(text: 'しないでください'),
            ],
            answer: 'えんりょ'),
        PhraseAnswer(
            translation: NA.t('eienniwasurenai'),
            phraseParts: [
              FuriText(text: '永', furigana: 'えい', emphasize: true),
              FuriText(text: '遠', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れない'),
            ],
            answer: 'えいえん'),
      ]),
  Kanji(
      translation: NA.t('戻'),
      kanji: '戻',
      onYomi: 'レイ',
      kunYomi: 'もど(る), もど(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sugunimodorimasu'),
            phraseParts: [
              FuriText(text: 'すぐに'),
              FuriText(text: '戻', furigana: '？', emphasize: true),
              FuriText(text: 'ります', emphasize: true),
            ],
            answer: 'もどります'),
        PhraseAnswer(
            translation: NA.t('honwomotonobashonimodosu'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '元', furigana: 'もと'),
              FuriText(text: 'の'),
              FuriText(text: '場所', furigana: 'ばしょ'),
              FuriText(text: 'に'),
              FuriText(text: '戻', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'もどす'),
        PhraseAnswer(
            translation: NA.t('chikettonoharaimodoshihadekimasen'),
            phraseParts: [
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'の'),
              FuriText(text: '払', furigana: 'はら', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '戻', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: 'はできません'),
            ],
            answer: 'はらいもどし'),
      ]),
  Kanji(
      translation: NA.t('願'),
      kanji: '願',
      onYomi: 'ガン',
      kunYomi: 'ねが(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chottoonegaigaarimasu'),
            phraseParts: [
              FuriText(text: 'ちょっと'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '願', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'があります'),
            ],
            answer: 'おねがい'),
        PhraseAnswer(
            translation: NA.t('tanabataninegaigotowokaku'),
            phraseParts: [
              FuriText(text: '七夕', furigana: 'たなばた'),
              FuriText(text: 'に'),
              FuriText(text: '願', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '事', furigana: 'ごと', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ねがいごと'),
        PhraseAnswer(
            translation: NA.t('daigakuniganshowodasu'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '願', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'す'),
            ],
            answer: 'がんしょ'),
      ]),
  Kanji(
      translation: NA.t('絵'),
      kanji: '絵',
      onYomi: 'カイ, エ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoehadaregakaitano'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '絵', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'がかいたの？'),
            ],
            answer: 'え'),
        PhraseAnswer(
            translation: NA.t('kodomoniehonwoyomu'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'に'),
              FuriText(text: '絵', furigana: '？', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'えほん'),
        PhraseAnswer(
            translation: NA.t('bijutsukandekaigawomiru'),
            phraseParts: [
              FuriText(text: '美術館', furigana: 'びじゅつかん'),
              FuriText(text: 'で'),
              FuriText(text: '絵', furigana: '？', emphasize: true),
              FuriText(text: '画', furigana: 'が', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'かいが'),
      ]),
  Kanji(
      translation: NA.t('越'),
      kanji: '越',
      onYomi: 'エツ',
      kunYomi: 'こ(す), こ(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yamawokoeru'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'を'),
              FuriText(text: '越', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'こえる'),
        PhraseAnswer(
            translation: NA.t('raigetsuhikkoshimasu'),
            phraseParts: [
              FuriText(text: '来月', furigana: 'らいげつ'),
              FuriText(text: '引', furigana: 'ひ', emphasize: true),
              FuriText(text: 'っ', emphasize: true),
              FuriText(text: '越', furigana: '？', emphasize: true),
              FuriText(text: 'します', emphasize: true),
            ],
            answer: 'ひっこします'),
        PhraseAnswer(
            translation: NA.t('maenokurumawooikosu'),
            phraseParts: [
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'の'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '追', furigana: 'お', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '越', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'おいこす'),
      ]),
  Kanji(
      translation: NA.t('欲'),
      kanji: '欲',
      onYomi: 'ヨク',
      kunYomi: 'ほ(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiijitenshagahoshii'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '自転車', furigana: 'じてんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '欲', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'ほしい'),
        PhraseAnswer(
            translation: NA.t('atsukuteshokuyokuganai'),
            phraseParts: [
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'くて'),
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: '欲', furigana: '？', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'しょくよく'),
        PhraseAnswer(
            translation: NA.t('otoutohayokubaridesu'),
            phraseParts: [
              FuriText(text: '弟', furigana: 'おとうと'),
              FuriText(text: 'は'),
              FuriText(text: '欲', furigana: '？', emphasize: true),
              FuriText(text: '張', furigana: 'ば', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'よくばり'),
      ]),
  Kanji(
      translation: NA.t('痛'),
      kanji: '痛',
      onYomi: 'ツウ',
      kunYomi: 'いた(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tabesugiteonakagaitai'),
            phraseParts: [
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べすぎておなかが'),
              FuriText(text: '痛', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'いたい'),
        PhraseAnswer(
            translation: NA.t('chichihayoutsuudekomatteiru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '腰', furigana: 'よう', emphasize: true),
              FuriText(text: '痛', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '困', furigana: 'こま'),
              FuriText(text: 'っている'),
            ],
            answer: 'ようつう'),
        PhraseAnswer(
            translation: NA.t('itamidomewonomu'),
            phraseParts: [
              FuriText(text: '痛', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '止', furigana: 'ど', emphasize: true),
              FuriText(text: 'め', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'いたみどめ'),
      ]),
  Kanji(
      translation: NA.t('笑'),
      kanji: '笑',
      onYomi: 'ショウ',
      kunYomi: 'わら(う), え(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shashinwotoruyowaratte'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '撮', furigana: 'と'),
              FuriText(text: 'るよ、'),
              FuriText(text: '笑', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: '！'),
            ],
            answer: 'わらって'),
        PhraseAnswer(
            translation: NA.t('akachannoegaohakawaii'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'ちゃんの'),
              FuriText(text: '笑', furigana: '？', emphasize: true),
              FuriText(text: '顔', furigana: 'がお', emphasize: true),
              FuriText(text: 'はかわいい'),
            ],
            answer: 'えがお'),
        PhraseAnswer(
            translation: NA.t('minnagabakushoushita'),
            phraseParts: [
              FuriText(text: 'みんなが'),
              FuriText(text: '爆', furigana: 'ばく', emphasize: true),
              FuriText(text: '笑', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ばくしょう'),
      ]),
  Kanji(
      translation: NA.t('互'),
      kanji: '互',
      onYomi: 'ゴ',
      kunYomi: 'たが(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('otagainitasukeau'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '互', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '助', furigana: 'たす'),
              FuriText(text: 'け'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'う'),
            ],
            answer: 'おたがい'),
        PhraseAnswer(
            translation: NA.t('futarigakougonihanasu'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'が'),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '互', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'こうごに'),
        PhraseAnswer(
            translation: NA.t('sougorikaigataisetsudesu'),
            phraseParts: [
              FuriText(text: '相', furigana: 'そう', emphasize: true),
              FuriText(text: '互', furigana: '？', emphasize: true),
              FuriText(text: '理解', furigana: 'りかい'),
              FuriText(text: 'が'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'です'),
            ],
            answer: 'そうご'),
      ]),
  Kanji(
      translation: NA.t('束'),
      kanji: '束',
      onYomi: 'ソク',
      kunYomi: 'たば, つか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachitonoyakusokuwowasureta'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'との'),
              FuriText(text: '約', furigana: 'やく', emphasize: true),
              FuriText(text: '束', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れた'),
            ],
            answer: 'やくそく'),
        PhraseAnswer(
            translation: NA.t('tanjoubinihanatabawomoratta'),
            phraseParts: [
              FuriText(text: '誕生日', furigana: 'たんじょうび'),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな', emphasize: true),
              FuriText(text: '束', furigana: '？', emphasize: true),
              FuriText(text: 'をもらった'),
            ],
            answer: 'はなたば'),
        PhraseAnswer(
            translation: NA.t('kamiwoushirodetabaneru'),
            phraseParts: [
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '後', furigana: 'うし'),
              FuriText(text: 'ろで'),
              FuriText(text: '束', furigana: '？', emphasize: true),
              FuriText(text: 'ねる', emphasize: true),
            ],
            answer: 'たばねる'),
      ]),
  Kanji(
      translation: NA.t('似'),
      kanji: '似',
      onYomi: 'ジ',
      kunYomi: 'に(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihahahaniniteimasu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'に'),
              FuriText(text: '似', furigana: '？', emphasize: true),
              FuriText(text: 'て', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'にて'),
        PhraseAnswer(
            translation: NA.t('sonofukuyokuniatteiruyo'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: '、よく'),
              FuriText(text: '似', furigana: '？', emphasize: true),
              FuriText(text: '合', furigana: 'あ', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いるよ'),
            ],
            answer: 'にあって'),
        PhraseAnswer(
            translation: NA.t('ruijihinnigochuuikudasai'),
            phraseParts: [
              FuriText(text: '類', furigana: 'るい', emphasize: true),
              FuriText(text: '似', furigana: '？', emphasize: true),
              FuriText(text: '品', furigana: 'ひん', emphasize: true),
              FuriText(text: 'にご'),
              FuriText(text: '注意', furigana: 'ちゅうい'),
              FuriText(text: 'ください'),
            ],
            answer: 'るいじひん'),
      ]),
  Kanji(
      translation: NA.t('列'),
      kanji: '列',
      onYomi: 'レツ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('retsuninarandekudasai'),
            phraseParts: [
              FuriText(text: '列', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '並', furigana: 'なら'),
              FuriText(text: 'んでください'),
            ],
            answer: 'れつ'),
        PhraseAnswer(
            translation: NA.t('raamenyanigyouretsugadekiteiru'),
            phraseParts: [
              FuriText(text: 'ラーメン'),
              FuriText(text: '屋', furigana: 'や'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '列', furigana: '？', emphasize: true),
              FuriText(text: 'ができている'),
            ],
            answer: 'ぎょうれつ'),
        PhraseAnswer(
            translation: NA.t('mamonakuresshagatouchakushimasu'),
            phraseParts: [
              FuriText(text: 'まもなく'),
              FuriText(text: '列', furigana: '？', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '到着', furigana: 'とうちゃく'),
              FuriText(text: 'します'),
            ],
            answer: 'れっしゃ'),
      ]),
  Kanji(
      translation: NA.t('探'),
      kanji: '探',
      onYomi: 'タン',
      kunYomi: 'さぐ(る), さが(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kagiwosagashiteimasu'),
            phraseParts: [
              FuriText(text: '鍵', furigana: 'かぎ'),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: '？', emphasize: true),
              FuriText(text: 'して', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'さがして'),
        PhraseAnswer(
            translation: NA.t('tanteinoshousetsuwoyomu'),
            phraseParts: [
              FuriText(text: '探', furigana: '？', emphasize: true),
              FuriText(text: '偵', furigana: 'てい', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '小説', furigana: 'しょうせつ'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'たんてい'),
        PhraseAnswer(
            translation: NA.t('moriwotankensuru'),
            phraseParts: [
              FuriText(text: '森', furigana: 'もり'),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: '？', emphasize: true),
              FuriText(text: '検', furigana: 'けん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'たんけん'),
      ]),
  Kanji(
      translation: NA.t('逃'),
      kanji: '逃',
      onYomi: 'トウ',
      kunYomi: 'に(げる), のが(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('torigakagokaranigeta'),
            phraseParts: [
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'がかごから'),
              FuriText(text: '逃', furigana: '？', emphasize: true),
              FuriText(text: 'げた', emphasize: true),
            ],
            answer: 'にげた'),
        PhraseAnswer(
            translation: NA.t('chansuwonogashita'),
            phraseParts: [
              FuriText(text: 'チャンス', furigana: 'chance'),
              FuriText(text: 'を'),
              FuriText(text: '逃', furigana: '？', emphasize: true),
              FuriText(text: 'した', emphasize: true),
            ],
            answer: 'のがした'),
        PhraseAnswer(
            translation: NA.t('hanningakurumadetousoushita'),
            phraseParts: [
              FuriText(text: '犯人', furigana: 'はんにん'),
              FuriText(text: 'が'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'で'),
              FuriText(text: '逃', furigana: '？', emphasize: true),
              FuriText(text: '走', furigana: 'そう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'とうそう'),
      ]),
  Kanji(
      translation: NA.t('遊'),
      kanji: '遊',
      onYomi: 'ユウ',
      kunYomi: 'あそ(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sotodeasondekimasu'),
            phraseParts: [
              FuriText(text: '外', furigana: 'そと'),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'きます'),
            ],
            answer: 'あそんで'),
        PhraseAnswer(
            translation: NA.t('yuuenchiniikitai'),
            phraseParts: [
              FuriText(text: '遊', furigana: '？', emphasize: true),
              FuriText(text: '園', furigana: 'えん', emphasize: true),
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'ゆうえんち'),
        PhraseAnswer(
            translation: NA.t('kondouchiniasobinikite'),
            phraseParts: [
              FuriText(text: '今度', furigana: 'こんど'),
              FuriText(text: 'うちに'),
              FuriText(text: '遊', furigana: '？', emphasize: true),
              FuriText(text: 'びに', emphasize: true),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'て'),
            ],
            answer: 'あそびに'),
      ]),
  Kanji(
      translation: NA.t('迷'),
      kanji: '迷',
      onYomi: 'メイ',
      kunYomi: 'まよ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chizuganaitomichinimayou'),
            phraseParts: [
              FuriText(text: '地図', furigana: 'ちず'),
              FuriText(text: 'がないと'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'に'),
              FuriText(text: '迷', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'まよう'),
        PhraseAnswer(
            translation: NA.t('hitonimeiwakuwokakenaide'),
            phraseParts: [
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '迷', furigana: '？', emphasize: true),
              FuriText(text: '惑', furigana: 'わく', emphasize: true),
              FuriText(text: 'をかけないで'),
            ],
            answer: 'めいわく'),
        PhraseAnswer(
            translation: NA.t('depaatodemaigoninatta'),
            phraseParts: [
              FuriText(text: 'デパート', furigana: 'department store'),
              FuriText(text: 'で'),
              FuriText(text: '迷', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'ご', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'まいご'),
      ]),
  Kanji(
      translation: NA.t('夢'),
      kanji: '夢',
      onYomi: 'ム',
      kunYomi: 'ゆめ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shourainoyumehanandesuka'),
            phraseParts: [
              FuriText(text: '将来', furigana: 'しょうらい'),
              FuriText(text: 'の'),
              FuriText(text: '夢', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ゆめ'),
        PhraseAnswer(
            translation: NA.t('otoutohageemunimuchuudesu'),
            phraseParts: [
              FuriText(text: '弟', furigana: 'おとうと'),
              FuriText(text: 'は'),
              FuriText(text: 'ゲーム', furigana: 'game'),
              FuriText(text: 'に'),
              FuriText(text: '夢', furigana: '？', emphasize: true),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'むちゅう'),
        PhraseAnswer(
            translation: NA.t('akumudemegasameta'),
            phraseParts: [
              FuriText(text: '悪', furigana: 'あく', emphasize: true),
              FuriText(text: '夢', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '目', furigana: 'め'),
              FuriText(text: 'が'),
              FuriText(text: '覚', furigana: 'さ'),
              FuriText(text: 'めた'),
            ],
            answer: 'あくむ'),
      ]),
  Kanji(
      translation: NA.t('君'),
      kanji: '君',
      onYomi: 'クン',
      kunYomi: 'きみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kiminiaitai'),
            phraseParts: [
              FuriText(text: '君', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'いたい'),
            ],
            answer: 'きみ'),
        PhraseAnswer(
            translation: NA.t('tanakakunhagenkidesuka'),
            phraseParts: [
              FuriText(text: '田中', furigana: 'たなか'),
              FuriText(text: '君', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '元気', furigana: 'げんき'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'くん'),
        PhraseAnswer(
            translation: NA.t('kimitachihakyoudainano'),
            phraseParts: [
              FuriText(text: '君', furigana: '？', emphasize: true),
              FuriText(text: 'たち', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '兄弟', furigana: 'きょうだい'),
              FuriText(text: 'なの？'),
            ],
            answer: 'きみたち'),
      ]),
  Kanji(
      translation: NA.t('緒'),
      kanji: '緒',
      onYomi: 'ショ',
      kunYomi: 'お',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('isshonikaerou'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '緒', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '帰', furigana: 'かえ'),
              FuriText(text: 'ろう'),
            ],
            answer: 'いっしょに'),
        PhraseAnswer(
            translation: NA.t('kazokutoisshonisundeimasu'),
            phraseParts: [
              FuriText(text: '家族', furigana: 'かぞく'),
              FuriText(text: 'と'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '緒', furigana: '？', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'いっしょに'),
        PhraseAnswer(
            translation: NA.t('kokohayuishoaruoteradesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '由', furigana: 'ゆい', emphasize: true),
              FuriText(text: '緒', furigana: '？', emphasize: true),
              FuriText(text: 'あるお'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'です'),
            ],
            answer: 'ゆいしょ'),
      ]),
  Kanji(
      translation: NA.t('折'),
      kanji: '折',
      onYomi: 'セツ, シャク',
      kunYomi: 'お(る), おり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamiwohanbunnioru'),
            phraseParts: [
              FuriText(text: '紙', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '半分', furigana: 'はんぶん'),
              FuriText(text: 'に'),
              FuriText(text: '折', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'おる'),
        PhraseAnswer(
            translation: NA.t('sukiideashiwokossetsushita'),
            phraseParts: [
              FuriText(text: 'スキー', furigana: 'skiing'),
              FuriText(text: 'で'),
              FuriText(text: '足', furigana: 'あし'),
              FuriText(text: 'を'),
              FuriText(text: '骨', furigana: 'こっ', emphasize: true),
              FuriText(text: '折', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'こっせつ'),
        PhraseAnswer(
            translation: NA.t('origamiwooshietekudasai'),
            phraseParts: [
              FuriText(text: '折', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '紙', furigana: 'がみ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'おりがみ'),
      ]),
  Kanji(
      translation: NA.t('草'),
      kanji: '草',
      onYomi: 'ソウ',
      kunYomi: 'くさ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanokusaganobita'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'の'),
              FuriText(text: '草', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '伸', furigana: 'の'),
              FuriText(text: 'びた'),
            ],
            answer: 'くさ'),
        PhraseAnswer(
            translation: NA.t('zassouwonuku'),
            phraseParts: [
              FuriText(text: '雑', furigana: 'ざっ', emphasize: true),
              FuriText(text: '草', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '抜', furigana: 'ぬ'),
              FuriText(text: 'く'),
            ],
            answer: 'ざっそう'),
        PhraseAnswer(
            translation: NA.t('umagasougenwohashiru'),
            phraseParts: [
              FuriText(text: '馬', furigana: 'うま'),
              FuriText(text: 'が'),
              FuriText(text: '草', furigana: '？', emphasize: true),
              FuriText(text: '原', furigana: 'げん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '走', furigana: 'はし'),
              FuriText(text: 'る'),
            ],
            answer: 'そうげん'),
      ]),
  Kanji(
      translation: NA.t('暮'),
      kanji: '暮',
      onYomi: 'ボ',
      kunYomi: 'く(らす), く(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toukyoudekurashiteimasu'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'で'),
              FuriText(text: '暮', furigana: '？', emphasize: true),
              FuriText(text: 'らして', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'くらして'),
        PhraseAnswer(
            translation: NA.t('fuyuhahayakuhigakureru'),
            phraseParts: [
              FuriText(text: '冬', furigana: 'ふゆ'),
              FuriText(text: 'は'),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'く'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'が'),
              FuriText(text: '暮', furigana: '？', emphasize: true),
              FuriText(text: 'れる', emphasize: true),
            ],
            answer: 'くれる'),
        PhraseAnswer(
            translation: NA.t('hitorigurashiwohajimeta'),
            phraseParts: [
              FuriText(text: '一', furigana: 'ひと', emphasize: true),
              FuriText(text: '人', furigana: 'り', emphasize: true),
              FuriText(text: '暮', furigana: '？', emphasize: true),
              FuriText(text: 'らし', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'めた'),
            ],
            answer: 'ひとりぐらし'),
      ]),
  Kanji(
      translation: NA.t('酒'),
      kanji: '酒',
      onYomi: 'シュ',
      kunYomi: 'さけ, さか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chichihaosakegatsuyoi'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '酒', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '強', furigana: 'つよ'),
              FuriText(text: 'い'),
            ],
            answer: 'おさけ'),
        PhraseAnswer(
            translation: NA.t('nihonshuwonondakotogaarimasuka'),
            phraseParts: [
              FuriText(text: '日', furigana: 'に', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '酒', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'んだことがありますか？'),
            ],
            answer: 'にほんしゅ'),
        PhraseAnswer(
            translation: NA.t('kaishanohitotoizakayaniiku'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'と'),
              FuriText(text: '居', furigana: 'い', emphasize: true),
              FuriText(text: '酒', furigana: '？', emphasize: true),
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'いざかや'),
      ]),
  Kanji(
      translation: NA.t('悲'),
      kanji: '悲',
      onYomi: 'ヒ',
      kunYomi: 'かな(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanashiieigawomitenaita'),
            phraseParts: [
              FuriText(text: '悲', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'て'),
              FuriText(text: '泣', furigana: 'な'),
              FuriText(text: 'いた'),
            ],
            answer: 'かなしい'),
        PhraseAnswer(
            translation: NA.t('sonnanikanashimanaide'),
            phraseParts: [
              FuriText(text: 'そんなに'),
              FuriText(text: '悲', furigana: '？', emphasize: true),
              FuriText(text: 'しまないで', emphasize: true),
            ],
            answer: 'かなしまないで'),
        PhraseAnswer(
            translation: NA.t('sotodehimeigakikoeta'),
            phraseParts: [
              FuriText(text: '外', furigana: 'そと'),
              FuriText(text: 'で'),
              FuriText(text: '悲', furigana: '？', emphasize: true),
              FuriText(text: '鳴', furigana: 'めい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'こえた'),
            ],
            answer: 'ひめい'),
      ]),
  Kanji(
      translation: NA.t('晴'),
      kanji: '晴',
      onYomi: 'セイ',
      kunYomi: 'は(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahaharerudeshou'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '晴', furigana: '？', emphasize: true),
              FuriText(text: 'れる', emphasize: true),
              FuriText(text: 'でしょう'),
            ],
            answer: 'はれる'),
        PhraseAnswer(
            translation: NA.t('kyouhakaiseidesu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '快', furigana: 'かい', emphasize: true),
              FuriText(text: '晴', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'かいせい'),
        PhraseAnswer(
            translation: NA.t('harenohinisentakusuru'),
            phraseParts: [
              FuriText(text: '晴', furigana: '？', emphasize: true),
              FuriText(text: 'れの', emphasize: true),
              FuriText(text: '日', furigana: 'ひ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '洗濯', furigana: 'せんたく'),
              FuriText(text: 'する'),
            ],
            answer: 'はれのひ'),
      ]),
  Kanji(
      translation: NA.t('掛'),
      kanji: '掛',
      onYomi: '',
      kunYomi: 'か(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kabenitokeiwokakeru'),
            phraseParts: [
              FuriText(text: '壁', furigana: 'かべ'),
              FuriText(text: 'に'),
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'を'),
              FuriText(text: '掛', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'かける'),
        PhraseAnswer(
            translation: NA.t('kagiwokaketekudasai'),
            phraseParts: [
              FuriText(text: '鍵', furigana: 'かぎ'),
              FuriText(text: 'を'),
              FuriText(text: '掛', furigana: '？', emphasize: true),
              FuriText(text: 'けて', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'かけて'),
        PhraseAnswer(
            translation: NA.t('shougakkoudekakezanwonarau'),
            phraseParts: [
              FuriText(text: '小学校', furigana: 'しょうがっこう'),
              FuriText(text: 'で'),
              FuriText(text: '掛', furigana: '？', emphasize: true),
              FuriText(text: 'け', emphasize: true),
              FuriText(text: '算', furigana: 'ざん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'う'),
            ],
            answer: 'かけざん'),
      ]),
  Kanji(
      translation: NA.t('到'),
      kanji: '到',
      onYomi: 'トウ',
      kunYomi: 'いた(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('touchakuhananjidesuka'),
            phraseParts: [
              FuriText(text: '到', furigana: '？', emphasize: true),
              FuriText(text: '着', furigana: 'ちゃく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'とうちゃく'),
        PhraseAnswer(
            translation: NA.t('chuumongasattoushita'),
            phraseParts: [
              FuriText(text: '注文', furigana: 'ちゅうもん'),
              FuriText(text: 'が'),
              FuriText(text: '殺', furigana: 'さっ', emphasize: true),
              FuriText(text: '到', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'さっとう'),
        PhraseAnswer(
            translation: NA.t('ichinichidehatouteiowaranai'),
            phraseParts: [
              FuriText(text: '一日', furigana: 'いちにち'),
              FuriText(text: 'では'),
              FuriText(text: '到', furigana: '？', emphasize: true),
              FuriText(text: '底', furigana: 'てい', emphasize: true),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わらない'),
            ],
            answer: 'とうてい'),
      ]),
  Kanji(
      translation: NA.t('寝'),
      kanji: '寝',
      onYomi: 'シン',
      kunYomi: 'ね(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kinouhahayakuneta'),
            phraseParts: [
              FuriText(text: '昨日', furigana: 'きのう'),
              FuriText(text: 'は'),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'く'),
              FuriText(text: '寝', furigana: '？', emphasize: true),
              FuriText(text: 'た', emphasize: true),
            ],
            answer: 'ねた'),
        PhraseAnswer(
            translation: NA.t('neboushiteshimatta'),
            phraseParts: [
              FuriText(text: '寝', furigana: '？', emphasize: true),
              FuriText(text: '坊', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'してしまった'),
            ],
            answer: 'ねぼう'),
        PhraseAnswer(
            translation: NA.t('shinshitsuhanikaidesu'),
            phraseParts: [
              FuriText(text: '寝', furigana: '？', emphasize: true),
              FuriText(text: '室', furigana: 'しつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '二階', furigana: 'にかい'),
              FuriText(text: 'です'),
            ],
            answer: 'しんしつ'),
      ]),
  Kanji(
      translation: NA.t('盗'),
      kanji: '盗',
      onYomi: 'トウ',
      kunYomi: 'ぬす(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denshadesaifuwonusumareta'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '財布', furigana: 'さいふ'),
              FuriText(text: 'を'),
              FuriText(text: '盗', furigana: '？', emphasize: true),
              FuriText(text: 'まれた', emphasize: true),
            ],
            answer: 'ぬすまれた'),
        PhraseAnswer(
            translation: NA.t('tounannigochuuikudasai'),
            phraseParts: [
              FuriText(text: '盗', furigana: '？', emphasize: true),
              FuriText(text: '難', furigana: 'なん', emphasize: true),
              FuriText(text: 'にご'),
              FuriText(text: '注意', furigana: 'ちゅうい'),
              FuriText(text: 'ください'),
            ],
            answer: 'とうなん'),
        PhraseAnswer(
            translation: NA.t('ginkounigoutougahaitta'),
            phraseParts: [
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: 'に'),
              FuriText(text: '強', furigana: 'ごう', emphasize: true),
              FuriText(text: '盗', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'ごうとう'),
      ]),
  Kanji(
      translation: NA.t('吸'),
      kanji: '吸',
      onYomi: 'キュウ',
      kunYomi: 'す(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokodetabakowosuwanaidekudasai'),
            phraseParts: [
              FuriText(text: 'ここでたばこを'),
              FuriText(text: '吸', furigana: '？', emphasize: true),
              FuriText(text: 'わないで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'すわないで'),
        PhraseAnswer(
            translation: NA.t('konotaoruhamizuwoyokukyuushuusuru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'タオル', furigana: 'towel'),
              FuriText(text: 'は'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'をよく'),
              FuriText(text: '吸', furigana: '？', emphasize: true),
              FuriText(text: '収', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きゅうしゅう'),
        PhraseAnswer(
            translation: NA.t('kokyuugatomatta'),
            phraseParts: [
              FuriText(text: '呼', furigana: 'こ', emphasize: true),
              FuriText(text: '吸', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まった'),
            ],
            answer: 'こきゅう'),
      ]),
  Kanji(
      translation: NA.t('陽'),
      kanji: '陽',
      onYomi: 'ヨウ',
      kunYomi: 'ひ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taiyougadeta'),
            phraseParts: [
              FuriText(text: '太', furigana: 'たい', emphasize: true),
              FuriText(text: '陽', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'たいよう'),
        PhraseAnswer(
            translation: NA.t('karehayoukinahitodesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '陽', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'ようき'),
        PhraseAnswer(
            translation: NA.t('kensanokekkahayouseidatta'),
            phraseParts: [
              FuriText(text: '検査', furigana: 'けんさ'),
              FuriText(text: 'の'),
              FuriText(text: '結果', furigana: 'けっか'),
              FuriText(text: 'は'),
              FuriText(text: '陽', furigana: '？', emphasize: true),
              FuriText(text: '性', furigana: 'せい', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'ようせい'),
      ]),
  Kanji(
      translation: NA.t('御'),
      kanji: '御',
      onYomi: 'ギョ, ゴ',
      kunYomi: 'おん, お',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('otearaihadokodesuka'),
            phraseParts: [
              FuriText(text: '御', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: '洗', furigana: 'あら', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'おてあらい'),
        PhraseAnswer(
            translation: NA.t('onshadehatarakitaidesu'),
            phraseParts: [
              FuriText(text: '御', furigana: '？', emphasize: true),
              FuriText(text: '社', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'きたいです'),
            ],
            answer: 'おんしゃ'),
        PhraseAnswer(
            translation: NA.t('gohanwookawarisuru'),
            phraseParts: [
              FuriText(text: '御', furigana: '？', emphasize: true),
              FuriText(text: '飯', furigana: 'はん', emphasize: true),
              FuriText(text: 'をおかわりする'),
            ],
            answer: 'ごはん'),
      ]),
  Kanji(
      translation: NA.t('歯'),
      kanji: '歯',
      onYomi: 'シ',
      kunYomi: 'は',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nerumaenihawomigaku'),
            phraseParts: [
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'る'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'に'),
              FuriText(text: '歯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '磨', furigana: 'みが'),
              FuriText(text: 'く'),
            ],
            answer: 'は'),
        PhraseAnswer(
            translation: NA.t('mushibagaitai'),
            phraseParts: [
              FuriText(text: '虫', furigana: 'むし', emphasize: true),
              FuriText(text: '歯', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'むしば'),
        PhraseAnswer(
            translation: NA.t('ekimaenoshikanikayotteiru'),
            phraseParts: [
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'の'),
              FuriText(text: '歯', furigana: '？', emphasize: true),
              FuriText(text: '科', furigana: 'か', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '通', furigana: 'かよ'),
              FuriText(text: 'っている'),
            ],
            answer: 'しか'),
      ]),
  Kanji(
      translation: NA.t('忘'),
      kanji: '忘',
      onYomi: 'ボウ',
      kunYomi: 'わす(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('denshanikasawowasureta'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'に'),
              FuriText(text: '傘', furigana: 'かさ'),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'わすれた'),
        PhraseAnswer(
            translation: NA.t('wasuremonohaarimasenka'),
            phraseParts: [
              FuriText(text: '忘', furigana: '？', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'はありませんか？'),
            ],
            answer: 'わすれもの'),
        PhraseAnswer(
            translation: NA.t('kaishanobounenkainiiku'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '忘', furigana: '？', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ぼうねんかい'),
      ]),
  Kanji(
      translation: NA.t('雪'),
      kanji: '雪',
      onYomi: 'セツ',
      kunYomi: 'ゆき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukidarumawotsukurou'),
            phraseParts: [
              FuriText(text: '雪', furigana: '？', emphasize: true),
              FuriText(text: 'だるまを'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'ろう'),
            ],
            answer: 'ゆき'),
        PhraseAnswer(
            translation: NA.t('ooyukidedenshagatomatta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '雪', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まった'),
            ],
            answer: 'おおゆき'),
        PhraseAnswer(
            translation: NA.t('asakaraienomaewojosetsusuru'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: 'から'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'を'),
              FuriText(text: '除', furigana: 'じょ', emphasize: true),
              FuriText(text: '雪', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'じょせつ'),
      ]),
  Kanji(
      translation: NA.t('吹'),
      kanji: '吹',
      onYomi: 'スイ',
      kunYomi: 'ふ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsuyoikazegafuiteiru'),
            phraseParts: [
              FuriText(text: '強', furigana: 'つよ'),
              FuriText(text: 'い'),
              FuriText(text: '風', furigana: 'かぜ'),
              FuriText(text: 'が'),
              FuriText(text: '吹', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'ふいて'),
        PhraseAnswer(
            translation: NA.t('rousokunohiwofukikesu'),
            phraseParts: [
              FuriText(text: 'ろうそくの'),
              FuriText(text: '火', furigana: 'ひ'),
              FuriText(text: 'を'),
              FuriText(text: '吹', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '消', furigana: 'け', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'ふきけす'),
        PhraseAnswer(
            translation: NA.t('suisougakubunihaitteiru'),
            phraseParts: [
              FuriText(text: '吹', furigana: '？', emphasize: true),
              FuriText(text: '奏', furigana: 'そう', emphasize: true),
              FuriText(text: '楽', furigana: 'がく', emphasize: true),
              FuriText(text: '部', furigana: 'ぶ'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'っている'),
            ],
            answer: 'すいそうがく'),
      ]),
  Kanji(
      translation: NA.t('娘'),
      kanji: '娘',
      onYomi: 'ジョウ',
      kunYomi: 'むすめ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('musumeharainenshougakuseininaru'),
            phraseParts: [
              FuriText(text: '娘', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '来年', furigana: 'らいねん'),
              FuriText(text: '小学生', furigana: 'しょうがくせい'),
              FuriText(text: 'になる'),
            ],
            answer: 'むすめ'),
        PhraseAnswer(
            translation: NA.t('watashihahitorimusumedesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '一', furigana: 'ひと', emphasize: true),
              FuriText(text: '人', furigana: 'り', emphasize: true),
              FuriText(text: '娘', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ひとりむすめ'),
        PhraseAnswer(
            translation: NA.t('magomusumegaasobinikita'),
            phraseParts: [
              FuriText(text: '孫', furigana: 'まご', emphasize: true),
              FuriText(text: '娘', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'びに'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'まごむすめ'),
      ]),
  Kanji(
      translation: NA.t('誤'),
      kanji: '誤',
      onYomi: 'ゴ',
      kunYomi: 'あやま(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sorehagokaidesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '誤', furigana: '？', emphasize: true),
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ごかい'),
        PhraseAnswer(
            translation: NA.t('bunshounoayamariwonaosu'),
            phraseParts: [
              FuriText(text: '文章', furigana: 'ぶんしょう'),
              FuriText(text: 'の'),
              FuriText(text: '誤', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '直', furigana: 'なお'),
              FuriText(text: 'す'),
            ],
            answer: 'あやまり'),
        PhraseAnswer(
            translation: NA.t('konosakubunhagojigaooi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '作文', furigana: 'さくぶん'),
              FuriText(text: 'は'),
              FuriText(text: '誤', furigana: '？', emphasize: true),
              FuriText(text: '字', furigana: 'じ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'ごじ'),
      ]),
  Kanji(
      translation: NA.t('洗'),
      kanji: '洗',
      onYomi: 'セン',
      kunYomi: 'あら(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shokugonisarawoarau'),
            phraseParts: [
              FuriText(text: '食後', furigana: 'しょくご'),
              FuriText(text: 'に'),
              FuriText(text: '皿', furigana: 'さら'),
              FuriText(text: 'を'),
              FuriText(text: '洗', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'あらう'),
        PhraseAnswer(
            translation: NA.t('tenkigaiinodesentakuwosuru'),
            phraseParts: [
              FuriText(text: '天気', furigana: 'てんき'),
              FuriText(text: 'がいいので'),
              FuriText(text: '洗', furigana: '？', emphasize: true),
              FuriText(text: '濯', furigana: 'たく', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'せんたく'),
        PhraseAnswer(
            translation: NA.t('shokkiyounosenzaiwokau'),
            phraseParts: [
              FuriText(text: '食器', furigana: 'しょっき'),
              FuriText(text: '用', furigana: 'よう'),
              FuriText(text: 'の'),
              FuriText(text: '洗', furigana: '？', emphasize: true),
              FuriText(text: '剤', furigana: 'ざい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'せんざい'),
      ]),
  Kanji(
      translation: NA.t('慣'),
      kanji: '慣',
      onYomi: 'カン',
      kunYomi: 'な(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiishigotoninareta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'に'),
              FuriText(text: '慣', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'なれた'),
        PhraseAnswer(
            translation: NA.t('hayanehayaokinoshuukanwotsukeru'),
            phraseParts: [
              FuriText(text: '早寝', furigana: 'はやね'),
              FuriText(text: '早起', furigana: 'はやお'),
              FuriText(text: 'きの'),
              FuriText(text: '習', furigana: 'しゅう', emphasize: true),
              FuriText(text: '慣', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'しゅうかん'),
        PhraseAnswer(
            translation: NA.t('minarenaihitogairu'),
            phraseParts: [
              FuriText(text: '見', furigana: 'み', emphasize: true),
              FuriText(text: '慣', furigana: '？', emphasize: true),
              FuriText(text: 'れない', emphasize: true),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'がいる'),
            ],
            answer: 'みなれない'),
      ]),
  Kanji(
      translation: NA.t('礼'),
      kanji: '礼',
      onYomi: 'レイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseinioreiwoiu'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'に'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '礼', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'う'),
            ],
            answer: 'おれい'),
        PhraseAnswer(
            translation: NA.t('shitsureinakotowoiwanaide'),
            phraseParts: [
              FuriText(text: '失', furigana: 'しつ', emphasize: true),
              FuriText(text: '礼', furigana: '？', emphasize: true),
              FuriText(text: 'なことを'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないで'),
            ],
            answer: 'しつれい'),
        PhraseAnswer(
            translation: NA.t('karehareigitadashiihitodesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '礼', furigana: '？', emphasize: true),
              FuriText(text: '儀', furigana: 'ぎ', emphasize: true),
              FuriText(text: '正', furigana: 'ただ'),
              FuriText(text: 'しい'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'れいぎ'),
      ]),
  Kanji(
      translation: NA.t('窓'),
      kanji: '窓',
      onYomi: 'ソウ',
      kunYomi: 'まど',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atsuikaramadowoakete'),
            phraseParts: [
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'いから'),
              FuriText(text: '窓', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'けて'),
            ],
            answer: 'まど'),
        PhraseAnswer(
            translation: NA.t('sanbannomadoguchihedouzo'),
            phraseParts: [
              FuriText(text: '三番', furigana: 'さんばん'),
              FuriText(text: 'の'),
              FuriText(text: '窓', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'ぐち', emphasize: true),
              FuriText(text: 'へどうぞ'),
            ],
            answer: 'まどぐち'),
        PhraseAnswer(
            translation: NA.t('koukounodousoukainiiku'),
            phraseParts: [
              FuriText(text: '高校', furigana: 'こうこう'),
              FuriText(text: 'の'),
              FuriText(text: '同', furigana: 'どう', emphasize: true),
              FuriText(text: '窓', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'どうそうかい'),
      ]),
  Kanji(
      translation: NA.t('昔'),
      kanji: '昔',
      onYomi: 'セキ, シャク',
      kunYomi: 'むかし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mukashikokonisundeita'),
            phraseParts: [
              FuriText(text: '昔', furigana: '？', emphasize: true),
              FuriText(text: '、ここに'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいた'),
            ],
            answer: 'むかし'),
        PhraseAnswer(
            translation: NA.t('sobogamukashibanashiwoshitekureta'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'が'),
              FuriText(text: '昔', furigana: '？', emphasize: true),
              FuriText(text: '話', furigana: 'ばなし', emphasize: true),
              FuriText(text: 'をしてくれた'),
            ],
            answer: 'むかしばなし'),
        PhraseAnswer(
            translation: NA.t('sorehaoomukashinokotoda'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '昔', furigana: '？', emphasize: true),
              FuriText(text: 'のことだ'),
            ],
            answer: 'おおむかし'),
      ]),
  Kanji(
      translation: NA.t('貧'),
      kanji: '貧',
      onYomi: 'ヒン, ビン',
      kunYomi: 'まず(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mazushiiieniumareta'),
            phraseParts: [
              FuriText(text: '貧', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'に'),
              FuriText(text: '生', furigana: 'う'),
              FuriText(text: 'まれた'),
            ],
            answer: 'まずしい'),
        PhraseAnswer(
            translation: NA.t('gakuseinotokihabinboudatta'),
            phraseParts: [
              FuriText(text: '学生', furigana: 'がくせい'),
              FuriText(text: 'の'),
              FuriText(text: '時', furigana: 'とき'),
              FuriText(text: 'は'),
              FuriText(text: '貧', furigana: '？', emphasize: true),
              FuriText(text: '乏', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'びんぼう'),
        PhraseAnswer(
            translation: NA.t('hinketsudetaoreta'),
            phraseParts: [
              FuriText(text: '貧', furigana: '？', emphasize: true),
              FuriText(text: '血', furigana: 'けつ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '倒', furigana: 'たお'),
              FuriText(text: 'れた'),
            ],
            answer: 'ひんけつ'),
      ]),
  Kanji(
      translation: NA.t('怒'),
      kanji: '怒',
      onYomi: 'ド',
      kunYomi: 'おこ(る), いか(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shukudaiwowasureteokorareta'),
            phraseParts: [
              FuriText(text: '宿題', furigana: 'しゅくだい'),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れて'),
              FuriText(text: '怒', furigana: '？', emphasize: true),
              FuriText(text: 'られた', emphasize: true),
            ],
            answer: 'おこられた'),
        PhraseAnswer(
            translation: NA.t('karenoikarigaosamaranai'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'の'),
              FuriText(text: '怒', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '収', furigana: 'おさ'),
              FuriText(text: 'まらない'),
            ],
            answer: 'いかり'),
        PhraseAnswer(
            translation: NA.t('chichigagekidoshita'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'が'),
              FuriText(text: '激', furigana: 'げき', emphasize: true),
              FuriText(text: '怒', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'げきど'),
      ]),
  Kanji(
      translation: NA.t('泳'),
      kanji: '泳',
      onYomi: 'エイ',
      kunYomi: 'およ(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kawadeoyoidehaikemasen'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'で'),
              FuriText(text: '泳', furigana: '？', emphasize: true),
              FuriText(text: 'いで', emphasize: true),
              FuriText(text: 'はいけません'),
            ],
            answer: 'およいで'),
        PhraseAnswer(
            translation: NA.t('suieiwonaratteimasu'),
            phraseParts: [
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '泳', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'っています'),
            ],
            answer: 'すいえい'),
        PhraseAnswer(
            translation: NA.t('hiraoyogigadekimasuka'),
            phraseParts: [
              FuriText(text: '平', furigana: 'ひら', emphasize: true),
              FuriText(text: '泳', furigana: '？', emphasize: true),
              FuriText(text: 'ぎ', emphasize: true),
              FuriText(text: 'ができますか？'),
            ],
            answer: 'ひらおよぎ'),
      ]),
  Kanji(
      translation: NA.t('祖'),
      kanji: '祖',
      onYomi: 'ソ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sobohakyuujussaidesu'),
            phraseParts: [
              FuriText(text: '祖', furigana: '？', emphasize: true),
              FuriText(text: '母', furigana: 'ぼ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '九十歳', furigana: 'きゅうじゅっさい'),
              FuriText(text: 'です'),
            ],
            answer: 'そぼ'),
        PhraseAnswer(
            translation: NA.t('sofutotsuriniiku'),
            phraseParts: [
              FuriText(text: '祖', furigana: '？', emphasize: true),
              FuriText(text: '父', furigana: 'ふ', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '釣', furigana: 'つ'),
              FuriText(text: 'りに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'そふ'),
        PhraseAnswer(
            translation: NA.t('obonnisenzonoohakaniiku'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '盆', furigana: 'ぼん'),
              FuriText(text: 'に'),
              FuriText(text: '先', furigana: 'せん', emphasize: true),
              FuriText(text: '祖', furigana: '？', emphasize: true),
              FuriText(text: 'のお'),
              FuriText(text: '墓', furigana: 'はか'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'せんぞ'),
      ]),
  Kanji(
      translation: NA.t('杯'),
      kanji: '杯',
      onYomi: 'ハイ',
      kunYomi: 'さかずき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minnadekanpaishimashou'),
            phraseParts: [
              FuriText(text: 'みんなで'),
              FuriText(text: '乾', furigana: 'かん', emphasize: true),
              FuriText(text: '杯', furigana: '？', emphasize: true),
              FuriText(text: 'しましょう'),
            ],
            answer: 'かんぱい'),
        PhraseAnswer(
            translation: NA.t('koohiiwoippaiikagadesuka'),
            phraseParts: [
              FuriText(text: 'コーヒー', furigana: 'coffee'),
              FuriText(text: 'を'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '杯', furigana: '？', emphasize: true),
              FuriText(text: 'いかがですか？'),
            ],
            answer: 'いっぱい'),
        PhraseAnswer(
            translation: NA.t('biiruwosanbainonda'),
            phraseParts: [
              FuriText(text: 'ビール', furigana: 'beer'),
              FuriText(text: 'を'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '杯', furigana: '？', emphasize: true),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'んだ'),
            ],
            answer: 'さんばい'),
      ]),
  Kanji(
      translation: NA.t('疲'),
      kanji: '疲',
      onYomi: 'ヒ',
      kunYomi: 'つか(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhatotemotsukareta'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'はとても'),
              FuriText(text: '疲', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'つかれた'),
        PhraseAnswer(
            translation: NA.t('otsukaresamadeshita'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '疲', furigana: '？', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: '様', furigana: 'さま', emphasize: true),
              FuriText(text: 'でした'),
            ],
            answer: 'おつかれさま'),
        PhraseAnswer(
            translation: NA.t('hirougatamatteiru'),
            phraseParts: [
              FuriText(text: '疲', furigana: '？', emphasize: true),
              FuriText(text: '労', furigana: 'ろう', emphasize: true),
              FuriText(text: 'がたまっている'),
            ],
            answer: 'ひろう'),
      ]),
  Kanji(
      translation: NA.t('皆'),
      kanji: '皆',
      onYomi: 'カイ',
      kunYomi: 'みな, みんな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minasanohayougozaimasu'),
            phraseParts: [
              FuriText(text: '皆', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: '、おはようございます'),
            ],
            answer: 'みなさん'),
        PhraseAnswer(
            translation: NA.t('minasamanookagedesu'),
            phraseParts: [
              FuriText(text: '皆', furigana: '？', emphasize: true),
              FuriText(text: '様', furigana: 'さま', emphasize: true),
              FuriText(text: 'のおかげです'),
            ],
            answer: 'みなさま'),
        PhraseAnswer(
            translation: NA.t('sannenkankaikindatta'),
            phraseParts: [
              FuriText(text: '三年間', furigana: 'さんねんかん'),
              FuriText(text: '皆', furigana: '？', emphasize: true),
              FuriText(text: '勤', furigana: 'きん', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'かいきん'),
      ]),
  Kanji(
      translation: NA.t('鳴'),
      kanji: '鳴',
      onYomi: 'メイ',
      kunYomi: 'な(く), な(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('asatoriganaiteiru'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: '、'),
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'が'),
              FuriText(text: '鳴', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'ないて'),
        PhraseAnswer(
            translation: NA.t('denwaganatteimasuyo'),
            phraseParts: [
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'が'),
              FuriText(text: '鳴', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いますよ'),
            ],
            answer: 'なって'),
        PhraseAnswer(
            translation: NA.t('mushiwomitehimeiwoageta'),
            phraseParts: [
              FuriText(text: '虫', furigana: 'むし'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'て'),
              FuriText(text: '悲', furigana: 'ひ', emphasize: true),
              FuriText(text: '鳴', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'げた'),
            ],
            answer: 'ひめい'),
      ]),
  Kanji(
      translation: NA.t('腹'),
      kanji: '腹',
      onYomi: 'フク',
      kunYomi: 'はら, なか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('onakagasuita'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '腹', furigana: '？', emphasize: true),
              FuriText(text: 'がすいた'),
            ],
            answer: 'おなか'),
        PhraseAnswer(
            translation: NA.t('karenokotobaniharagatatsu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'の'),
              FuriText(text: '言葉', furigana: 'ことば'),
              FuriText(text: 'に'),
              FuriText(text: '腹', furigana: '？', emphasize: true),
              FuriText(text: 'が', emphasize: true),
              FuriText(text: '立', furigana: 'た', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
            ],
            answer: 'はらがたつ'),
        PhraseAnswer(
            translation: NA.t('kusurihakuufukujininomanaidekudasai'),
            phraseParts: [
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'は'),
              FuriText(text: '空', furigana: 'くう', emphasize: true),
              FuriText(text: '腹', furigana: '？', emphasize: true),
              FuriText(text: '時', furigana: 'じ'),
              FuriText(text: 'に'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'まないでください'),
            ],
            answer: 'くうふく'),
      ]),
  Kanji(
      translation: NA.t('煙'),
      kanji: '煙',
      onYomi: 'エン',
      kunYomi: 'けむり, けむ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kajinokemurigamieru'),
            phraseParts: [
              FuriText(text: '火事', furigana: 'かじ'),
              FuriText(text: 'の'),
              FuriText(text: '煙', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'けむり'),
        PhraseAnswer(
            translation: NA.t('konoresutoranhakinendesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'レストラン', furigana: 'restaurant'),
              FuriText(text: 'は'),
              FuriText(text: '禁', furigana: 'きん', emphasize: true),
              FuriText(text: '煙', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きんえん'),
        PhraseAnswer(
            translation: NA.t('yakinikudeheyagakemui'),
            phraseParts: [
              FuriText(text: '焼肉', furigana: 'やきにく'),
              FuriText(text: 'で'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'が'),
              FuriText(text: '煙', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'けむい'),
      ]),
  Kanji(
      translation: NA.t('眠'),
      kanji: '眠',
      onYomi: 'ミン',
      kunYomi: 'ねむ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nemuikaramouneru'),
            phraseParts: [
              FuriText(text: '眠', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'からもう'),
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'る'),
            ],
            answer: 'ねむい'),
        PhraseAnswer(
            translation: NA.t('kinouhayokunemuremashitaka'),
            phraseParts: [
              FuriText(text: '昨日', furigana: 'きのう'),
              FuriText(text: 'はよく'),
              FuriText(text: '眠', furigana: '？', emphasize: true),
              FuriText(text: 'れました', emphasize: true),
              FuriText(text: 'か？'),
            ],
            answer: 'ねむれました'),
        PhraseAnswer(
            translation: NA.t('suimingatarinai'),
            phraseParts: [
              FuriText(text: '睡', furigana: 'すい', emphasize: true),
              FuriText(text: '眠', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '足', furigana: 'た'),
              FuriText(text: 'りない'),
            ],
            answer: 'すいみん'),
      ]),
  Kanji(
      translation: NA.t('怖'),
      kanji: '怖',
      onYomi: 'フ',
      kunYomi: 'こわ(い), お(じる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kowaihanashihanigatedesu'),
            phraseParts: [
              FuriText(text: '怖', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '話', furigana: 'はなし'),
              FuriText(text: 'は'),
              FuriText(text: '苦手', furigana: 'にがて'),
              FuriText(text: 'です'),
            ],
            answer: 'こわい'),
        PhraseAnswer(
            translation: NA.t('kyoufudeugokenakatta'),
            phraseParts: [
              FuriText(text: '恐', furigana: 'きょう', emphasize: true),
              FuriText(text: '怖', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '動', furigana: 'うご'),
              FuriText(text: 'けなかった'),
            ],
            answer: 'きょうふ'),
        PhraseAnswer(
            translation: NA.t('inuwokowagaranaide'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'を'),
              FuriText(text: '怖', furigana: '？', emphasize: true),
              FuriText(text: 'がらないで', emphasize: true),
            ],
            answer: 'こわがらないで'),
      ]),
  Kanji(
      translation: NA.t('頂'),
      kanji: '頂',
      onYomi: 'チョウ',
      kunYomi: 'いただ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yamanochoujoudegohanwotabeta'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'の'),
              FuriText(text: '頂', furigana: '？', emphasize: true),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: 'でご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べた'),
            ],
            answer: 'ちょうじょう'),
        PhraseAnswer(
            translation: NA.t('dehaenryonakuitadakimasu'),
            phraseParts: [
              FuriText(text: 'では、'),
              FuriText(text: '遠慮', furigana: 'えんりょ'),
              FuriText(text: 'なく'),
              FuriText(text: '頂', furigana: '？', emphasize: true),
              FuriText(text: 'きます', emphasize: true),
            ],
            answer: 'いただきます'),
        PhraseAnswer(
            translation: NA.t('sanchoukaranokeshikihasaikouda'),
            phraseParts: [
              FuriText(text: '山', furigana: 'さん', emphasize: true),
              FuriText(text: '頂', furigana: '？', emphasize: true),
              FuriText(text: 'からの'),
              FuriText(text: '景色', furigana: 'けしき'),
              FuriText(text: 'は'),
              FuriText(text: '最高', furigana: 'さいこう'),
              FuriText(text: 'だ'),
            ],
            answer: 'さんちょう'),
      ]),
  Kanji(
      translation: NA.t('箱'),
      kanji: '箱',
      onYomi: '',
      kunYomi: 'はこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohakowoaketemoii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '箱', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'けてもいい？'),
            ],
            answer: 'はこ'),
        PhraseAnswer(
            translation: NA.t('gomibakohadokodesuka'),
            phraseParts: [
              FuriText(text: 'ごみ', emphasize: true),
              FuriText(text: '箱', furigana: '？', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'ごみばこ'),
        PhraseAnswer(
            translation: NA.t('bentoubakowoarau'),
            phraseParts: [
              FuriText(text: '弁', furigana: 'べん', emphasize: true),
              FuriText(text: '当', furigana: 'とう', emphasize: true),
              FuriText(text: '箱', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '洗', furigana: 'あら'),
              FuriText(text: 'う'),
            ],
            answer: 'べんとうばこ'),
      ]),
  Kanji(
      translation: NA.t('晩'),
      kanji: '晩',
      onYomi: 'バン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konbanjikanaru'),
            phraseParts: [
              FuriText(text: '今', furigana: 'こん', emphasize: true),
              FuriText(text: '晩', furigana: '？', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'ある？'),
            ],
            answer: 'こんばん'),
        PhraseAnswer(
            translation: NA.t('chichihamaibanbiiruwonomu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '毎', furigana: 'まい', emphasize: true),
              FuriText(text: '晩', furigana: '？', emphasize: true),
              FuriText(text: 'ビール', furigana: 'beer'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'まいばん'),
        PhraseAnswer(
            translation: NA.t('bangohanwotsukuru'),
            phraseParts: [
              FuriText(text: '晩', furigana: '？', emphasize: true),
              FuriText(text: 'ご', emphasize: true),
              FuriText(text: '飯', furigana: 'はん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'ばんごはん'),
      ]),
  Kanji(
      translation: NA.t('髪'),
      kanji: '髪',
      onYomi: 'ハツ',
      kunYomi: 'かみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamiwokiritai'),
            phraseParts: [
              FuriText(text: '髪', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'りたい'),
            ],
            answer: 'かみ'),
        PhraseAnswer(
            translation: NA.t('shiragagafuetekita'),
            phraseParts: [
              FuriText(text: '白', furigana: 'しら', emphasize: true),
              FuriText(text: '髪', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えてきた'),
            ],
            answer: 'しらが'),
        PhraseAnswer(
            translation: NA.t('kanojohakinpatsudesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: '髪', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きんぱつ'),
      ]),
  Kanji(
      translation: NA.t('才'),
      kanji: '才',
      onYomi: 'サイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kimihatensaida'),
            phraseParts: [
              FuriText(text: '君', furigana: 'きみ'),
              FuriText(text: 'は'),
              FuriText(text: '天', furigana: 'てん', emphasize: true),
              FuriText(text: '才', furigana: '？', emphasize: true),
              FuriText(text: 'だ！'),
            ],
            answer: 'てんさい'),
        PhraseAnswer(
            translation: NA.t('karenihaongakunosainougaaru'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'には'),
              FuriText(text: '音楽', furigana: 'おんがく'),
              FuriText(text: 'の'),
              FuriText(text: '才', furigana: '？', emphasize: true),
              FuriText(text: '能', furigana: 'のう', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'さいのう'),
        PhraseAnswer(
            translation: NA.t('kanojohatasainahitodesu'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '多', furigana: 'た', emphasize: true),
              FuriText(text: '才', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'です'),
            ],
            answer: 'たさい'),
      ]),
  Kanji(
      translation: NA.t('靴'),
      kanji: '靴',
      onYomi: '',
      kunYomi: 'くつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('genkandekutsuwonuidekudasai'),
            phraseParts: [
              FuriText(text: '玄関', furigana: 'げんかん'),
              FuriText(text: 'で'),
              FuriText(text: '靴', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '脱', furigana: 'ぬ'),
              FuriText(text: 'いでください'),
            ],
            answer: 'くつ'),
        PhraseAnswer(
            translation: NA.t('kutsushitanianagaaru'),
            phraseParts: [
              FuriText(text: '靴', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'した', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '穴', furigana: 'あな'),
              FuriText(text: 'がある'),
            ],
            answer: 'くつした'),
        PhraseAnswer(
            translation: NA.t('amenohihanagagutsuwohaku'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'の'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'は'),
              FuriText(text: '長', furigana: 'なが', emphasize: true),
              FuriText(text: '靴', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '履', furigana: 'は'),
              FuriText(text: 'く'),
            ],
            answer: 'ながぐつ'),
      ]),
  Kanji(
      translation: NA.t('恥'),
      kanji: '恥',
      onYomi: 'チ',
      kunYomi: 'は(ずかしい), はじ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hitomaedeutaunohahazukashii'),
            phraseParts: [
              FuriText(text: '人前', furigana: 'ひとまえ'),
              FuriText(text: 'で'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'うのは'),
              FuriText(text: '恥', furigana: '？', emphasize: true),
              FuriText(text: 'ずかしい', emphasize: true),
            ],
            answer: 'はずかしい'),
        PhraseAnswer(
            translation: NA.t('minnanomaedehajiwokaita'),
            phraseParts: [
              FuriText(text: 'みんなの'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'で'),
              FuriText(text: '恥', furigana: '？', emphasize: true),
              FuriText(text: 'をかいた'),
            ],
            answer: 'はじ'),
        PhraseAnswer(
            translation: NA.t('imoutohahazukashigariyadesu'),
            phraseParts: [
              FuriText(text: '妹', furigana: 'いもうと'),
              FuriText(text: 'は'),
              FuriText(text: '恥', furigana: '？', emphasize: true),
              FuriText(text: 'ずかしがり', emphasize: true),
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'はずかしがりや'),
      ]),
  Kanji(
      translation: NA.t('偶'),
      kanji: '偶',
      onYomi: 'グウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekideguuzentomodachiniatta'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '偶', furigana: '？', emphasize: true),
              FuriText(text: '然', furigana: 'ぜん', emphasize: true),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'に'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'った'),
            ],
            answer: 'ぐうぜん'),
        PhraseAnswer(
            translation: NA.t('niyayonhaguusuudesu'),
            phraseParts: [
              FuriText(text: '二', furigana: 'に'),
              FuriText(text: 'や'),
              FuriText(text: '四', furigana: 'よん'),
              FuriText(text: 'は'),
              FuriText(text: '偶', furigana: '？', emphasize: true),
              FuriText(text: '数', furigana: 'すう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ぐうすう'),
        PhraseAnswer(
            translation: NA.t('guuzendesune'),
            phraseParts: [
              FuriText(text: '偶', furigana: '？', emphasize: true),
              FuriText(text: '然', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'ですね！'),
            ],
            answer: 'ぐうぜん'),
      ]),
  Kanji(
      translation: NA.t('偉'),
      kanji: '偉',
      onYomi: 'イ',
      kunYomi: 'えら(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hitoridedekitanoeraine'),
            phraseParts: [
              FuriText(text: '一人', furigana: 'ひとり'),
              FuriText(text: 'でできたの？'),
              FuriText(text: '偉', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ね！'),
            ],
            answer: 'えらい'),
        PhraseAnswer(
            translation: NA.t('karehaidainaongakukadesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '偉', furigana: '？', emphasize: true),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '音楽家', furigana: 'おんがくか'),
              FuriText(text: 'です'),
            ],
            answer: 'いだい'),
        PhraseAnswer(
            translation: NA.t('sonnanierasouniiwanaide'),
            phraseParts: [
              FuriText(text: 'そんなに'),
              FuriText(text: '偉', furigana: '？', emphasize: true),
              FuriText(text: 'そうに', emphasize: true),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないで'),
            ],
            answer: 'えらそうに'),
      ]),
  Kanji(
      translation: NA.t('猫'),
      kanji: '猫',
      onYomi: '',
      kunYomi: 'ねこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('uchinihanekoganihikiimasu'),
            phraseParts: [
              FuriText(text: 'うちには'),
              FuriText(text: '猫', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '二匹', furigana: 'にひき'),
              FuriText(text: 'います'),
            ],
            answer: 'ねこ'),
        PhraseAnswer(
            translation: NA.t('konekogaumareta'),
            phraseParts: [
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: '猫', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '生', furigana: 'う'),
              FuriText(text: 'まれた'),
            ],
            answer: 'こねこ'),
        PhraseAnswer(
            translation: NA.t('watashihanekojitadesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '猫', furigana: '？', emphasize: true),
              FuriText(text: '舌', furigana: 'じた', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ねこじた'),
      ]),
  Kanji(
      translation: NA.t('幾'),
      kanji: '幾',
      onYomi: 'キ',
      kunYomi: 'いく(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('okosanhaoikutsudesuka'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '子', furigana: 'こ'),
              FuriText(text: 'さんは'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '幾', furigana: '？', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おいくつ'),
        PhraseAnswer(
            translation: NA.t('korehaikuradesuka'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '幾', furigana: '？', emphasize: true),
              FuriText(text: 'ら', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'いくら'),
        PhraseAnswer(
            translation: NA.t('kikagakumoyounofuku'),
            phraseParts: [
              FuriText(text: '幾', furigana: '？', emphasize: true),
              FuriText(text: '何', furigana: 'か', emphasize: true),
              FuriText(text: '学', furigana: 'がく', emphasize: true),
              FuriText(text: '模様', furigana: 'もよう'),
              FuriText(text: 'の'),
              FuriText(text: '服', furigana: 'ふく'),
            ],
            answer: 'きかがく'),
      ]),
  Kanji(
      translation: NA.t('誰'),
      kanji: '誰',
      onYomi: '',
      kunYomi: 'だれ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anohitohadaredesuka'),
            phraseParts: [
              FuriText(text: 'あの'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: '？', emphasize: true),
              FuriText(text: 'ですか？'),
            ],
            answer: 'だれ'),
        PhraseAnswer(
            translation: NA.t('darekatetsudattekureru'),
            phraseParts: [
              FuriText(text: '誰', furigana: '？', emphasize: true),
              FuriText(text: 'か', emphasize: true),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'ってくれる？'),
            ],
            answer: 'だれか'),
        PhraseAnswer(
            translation: NA.t('kyoushitsunidaremoinai'),
            phraseParts: [
              FuriText(text: '教室', furigana: 'きょうしつ'),
              FuriText(text: 'に'),
              FuriText(text: '誰', furigana: '？', emphasize: true),
              FuriText(text: 'も', emphasize: true),
              FuriText(text: 'いない'),
            ],
            answer: 'だれも'),
      ]),
];
