import 'package:nalelu/furi_text.dart';
import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/widgets/kanji.dart';

List<Kanji> kanjiN2Bank = [
  Kanji(
      translation: NA.t('玉'),
      kanji: '玉',
      onYomi: 'ギョク',
      kunYomi: 'たま',
      phraseAnswers: [
        PhraseAnswer(
          // 玉ねぎ
          translation: NA.t('tamanegi'),
          phraseParts: [
            FuriText(text: '玉', furigana: '？', emphasize: true),
            FuriText(text: 'ねぎ'),
          ],
          answer: 'たま',
        ),
        PhraseAnswer(
            translation: NA.t('tamagoyakiwotsukuru'),
            phraseParts: [
              FuriText(text: '玉', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'ご', emphasize: true),
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'たまごやき'),
        PhraseAnswer(
            translation: NA.t('otoshidamawomoratta'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '年', furigana: 'とし', emphasize: true),
              FuriText(text: '玉', furigana: '？', emphasize: true),
              FuriText(text: 'をもらった'),
            ],
            answer: 'としだま'),
      ]),
  Kanji(
      translation: NA.t('岩'),
      kanji: '岩',
      onYomi: 'ガン',
      kunYomi: 'いわ',
      phraseAnswers: [
        PhraseAnswer(
          // 岩の上に座っている
          translation: NA.t('iwanouenisawaatteiru'),
          phraseParts: [
            FuriText(text: '岩', furigana: '？', emphasize: true),
            FuriText(text: 'の'),
            FuriText(text: '上', furigana: 'うえ'),
            FuriText(text: 'に'),
            FuriText(text: '座', furigana: 'すわ'),
            FuriText(text: 'っている'),
          ],
          answer: 'いわ',
        ),
        PhraseAnswer(
          // 火山から溶岩が流れている
          translation: NA.t('kazankarayouganganagareteiru'),
          phraseParts: [
            FuriText(text: '火山', furigana: 'かざん'),
            FuriText(text: 'から'),
            FuriText(text: '溶', furigana: 'よう', emphasize: true),
            FuriText(text: '岩', furigana: '？', emphasize: true),
            FuriText(text: 'が'),
            FuriText(text: '流', furigana: 'なが'),
            FuriText(text: 'れている'),
          ],
          answer: 'ようがん',
        ),
        PhraseAnswer(
            translation: NA.t('nikuniganenwokakeru'),
            phraseParts: [
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'に'),
              FuriText(text: '岩', furigana: '？', emphasize: true),
              FuriText(text: '塩', furigana: 'えん', emphasize: true),
              FuriText(text: 'をかける'),
            ],
            answer: 'がんえん'),
      ]),
  Kanji(
      translation: NA.t('短'),
      kanji: '短',
      onYomi: 'タン',
      kunYomi: 'みじか, みじか(い)',
      phraseAnswers: [
        PhraseAnswer(
            // 僕の髪の毛が短い
            translation: NA.t('bokunokaminokegamijikai'),
            phraseParts: [
              FuriText(text: '僕', furigana: 'ぼく'),
              FuriText(text: 'の'),
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'の'),
              FuriText(text: '毛', furigana: 'け'),
              FuriText(text: 'が'),
              FuriText(text: '短', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'みじかい'),
        PhraseAnswer(
            translation: NA.t('kamiwomijikakukitta'),
            phraseParts: [
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '短', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'った'),
            ],
            answer: 'みじかく'),
        PhraseAnswer(
            translation: NA.t('tankinoarubaitowosagashiteiru'),
            phraseParts: [
              FuriText(text: '短', furigana: '？', emphasize: true),
              FuriText(text: '期', furigana: 'き', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'アルバイト', furigana: 'part-time job'),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'している'),
            ],
            answer: 'たんき'),
      ]),
  Kanji(
      translation: NA.t('簡'),
      kanji: '簡',
      onYomi: 'カン, ケン',
      kunYomi: 'えらぶ',
      phraseAnswers: [
        PhraseAnswer(
            // 簡単なことだよ
            translation: NA.t('kantannakotodayo'),
            phraseParts: [
              FuriText(text: '簡', furigana: '？', emphasize: true),
              FuriText(text: '単', furigana: 'たん', emphasize: true),
              FuriText(text: 'なことだよ')
            ],
            answer: 'かんたん'),
        PhraseAnswer(
            translation: NA.t('kantannisetsumeishitekudasai'),
            phraseParts: [
              FuriText(text: '簡', furigana: '？', emphasize: true),
              FuriText(text: '単', furigana: 'たん', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'してください'),
            ],
            answer: 'かんたんに'),
        PhraseAnswer(
            translation: NA.t('kanketsunikotaetekudasai'),
            phraseParts: [
              FuriText(text: '簡', furigana: '？', emphasize: true),
              FuriText(text: '潔', furigana: 'けつ', emphasize: true),
              FuriText(text: 'に', emphasize: true),
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えてください'),
            ],
            answer: 'かんけつに'),
      ]),
  Kanji(
      translation: NA.t('黄'),
      kanji: '黄',
      onYomi: 'コウ',
      kunYomi: 'き, こ',
      phraseAnswers: [
        PhraseAnswer(
            // わたしの歯が黄色い
            translation: NA.t('watashinohagakiiroi'),
            phraseParts: [
              FuriText(text: 'わたしの'),
              FuriText(text: '歯', furigana: 'は'),
              FuriText(text: 'が'),
              FuriText(text: '黄', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'い', emphasize: true)
            ],
            answer: 'きいろい'),
        PhraseAnswer(
            translation: NA.t('shingougakiironinatta'),
            phraseParts: [
              FuriText(text: '信号', furigana: 'しんごう'),
              FuriText(text: 'が'),
              FuriText(text: '黄', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'きいろ'),
        PhraseAnswer(
            translation: NA.t('tamagonokimigasukidesu'),
            phraseParts: [
              FuriText(text: '卵', furigana: 'たまご'),
              FuriText(text: 'の'),
              FuriText(text: '黄', furigana: '？', emphasize: true),
              FuriText(text: '身', furigana: 'み', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'きみ'),
        PhraseAnswer(
            translation: NA.t('haruhakousagatondekuru'),
            phraseParts: [
              FuriText(text: '春', furigana: 'はる'),
              FuriText(text: 'は'),
              FuriText(text: '黄', furigana: '？', emphasize: true),
              FuriText(text: '砂', furigana: 'さ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '飛', furigana: 'と'),
              FuriText(text: 'んでくる'),
            ],
            answer: 'こうさ'),
      ]),
  Kanji(
      translation: NA.t('党'),
      kanji: '党',
      onYomi: 'トウ',
      kunYomi: 'なかま, むら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiiseitougadekita'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '政', furigana: 'せい', emphasize: true),
              FuriText(text: '党', furigana: '？', emphasize: true),
              FuriText(text: 'ができた'),
            ],
            answer: 'せいとう'),
        PhraseAnswer(
            translation: NA.t('yatougahantaishiteiru'),
            phraseParts: [
              FuriText(text: '野', furigana: 'や', emphasize: true),
              FuriText(text: '党', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '反対', furigana: 'はんたい'),
              FuriText(text: 'している'),
            ],
            answer: 'やとう'),
        PhraseAnswer(
            translation: NA.t('karehatoushunierabareta'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '党', furigana: '？', emphasize: true),
              FuriText(text: '首', furigana: 'しゅ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ばれた'),
            ],
            answer: 'とうしゅ'),
      ]),
  Kanji(
      translation: NA.t('総'),
      kanji: '総',
      onYomi: 'ソウ',
      kunYomi: 'すべ(て), ふさ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('souridaijingahanasu'),
            phraseParts: [
              FuriText(text: '総', furigana: '？', emphasize: true),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: '大臣', furigana: 'だいじん'),
              FuriText(text: 'が'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'そうり'),
        PhraseAnswer(
            translation: NA.t('hiyounosougakuhaikuradesuka'),
            phraseParts: [
              FuriText(text: '費用', furigana: 'ひよう'),
              FuriText(text: 'の'),
              FuriText(text: '総', furigana: '？', emphasize: true),
              FuriText(text: '額', furigana: 'がく', emphasize: true),
              FuriText(text: 'はいくらですか？'),
            ],
            answer: 'そうがく'),
        PhraseAnswer(
            translation: NA.t('kaishanosoukainideru'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '総', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'る'),
            ],
            answer: 'そうかい'),
      ]),
  Kanji(
      translation: NA.t('区'),
      kanji: '区',
      onYomi: 'ク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minatokunisundeimasu'),
            phraseParts: [
              FuriText(text: '港', furigana: 'みなと'),
              FuriText(text: '区', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'く'),
        PhraseAnswer(
            translation: NA.t('honmonotokubetsugatsukanai'),
            phraseParts: [
              FuriText(text: '本物', furigana: 'ほんもの'),
              FuriText(text: 'と'),
              FuriText(text: '区', furigana: '？', emphasize: true),
              FuriText(text: '別', furigana: 'べつ', emphasize: true),
              FuriText(text: 'がつかない'),
            ],
            answer: 'くべつ'),
        PhraseAnswer(
            translation: NA.t('konochikuhaanzendesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: '区', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '安全', furigana: 'あんぜん'),
              FuriText(text: 'です'),
            ],
            answer: 'ちく'),
      ]),
  Kanji(
      translation: NA.t('領'),
      kanji: '領',
      onYomi: 'リョウ',
      kunYomi: 'えり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryoushuushowoonegaishimasu'),
            phraseParts: [
              FuriText(text: '領', furigana: '？', emphasize: true),
              FuriText(text: '収', furigana: 'しゅう', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'をお'),
              FuriText(text: '願', furigana: 'ねが'),
              FuriText(text: 'いします'),
            ],
            answer: 'りょうしゅうしょ'),
        PhraseAnswer(
            translation: NA.t('amerikanodaitouryougakita'),
            phraseParts: [
              FuriText(text: 'アメリカ', furigana: 'America'),
              FuriText(text: 'の'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '統', furigana: 'とう', emphasize: true),
              FuriText(text: '領', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'だいとうりょう'),
        PhraseAnswer(
            translation: NA.t('kokohanihonnoryoudodesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '領', furigana: '？', emphasize: true),
              FuriText(text: '土', furigana: 'ど', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'りょうど'),
      ]),
  Kanji(
      translation: NA.t('県'),
      kanji: '県',
      onYomi: 'ケン',
      kunYomi: 'か(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chibakennisundeimasu'),
            phraseParts: [
              FuriText(text: '千', furigana: 'ち', emphasize: true),
              FuriText(text: '葉', furigana: 'ば', emphasize: true),
              FuriText(text: '県', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいます'),
            ],
            answer: 'ちばけん'),
        PhraseAnswer(
            translation: NA.t('kenchounomaedematsu'),
            phraseParts: [
              FuriText(text: '県', furigana: '？', emphasize: true),
              FuriText(text: '庁', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'つ'),
            ],
            answer: 'けんちょう'),
        PhraseAnswer(
            translation: NA.t('kokohakenritsukoukoudesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '県', furigana: '？', emphasize: true),
              FuriText(text: '立', furigana: 'りつ', emphasize: true),
              FuriText(text: '高校', furigana: 'こうこう'),
              FuriText(text: 'です'),
            ],
            answer: 'けんりつ'),
      ]),
  Kanji(
      translation: NA.t('設'),
      kanji: '設',
      onYomi: 'セツ',
      kunYomi: 'もう(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sumahonosetteiwokaeru'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'の'),
              FuriText(text: '設', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'える'),
            ],
            answer: 'せってい'),
        PhraseAnswer(
            translation: NA.t('atarashiishisetsugadekita'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '施', furigana: 'し', emphasize: true),
              FuriText(text: '設', furigana: '？', emphasize: true),
              FuriText(text: 'ができた'),
            ],
            answer: 'しせつ'),
        PhraseAnswer(
            translation: NA.t('chichihakensetsukaishanitsutometeiru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '建', furigana: 'けん', emphasize: true),
              FuriText(text: '設', furigana: '？', emphasize: true),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'に'),
              FuriText(text: '勤', furigana: 'つと'),
              FuriText(text: 'めている'),
            ],
            answer: 'けんせつ'),
      ]),
  Kanji(
      translation: NA.t('保'),
      kanji: '保',
      onYomi: 'ホ, ホウ',
      kunYomi: 'たも(つ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('deetawohozonsuru'),
            phraseParts: [
              FuriText(text: 'データ', furigana: 'data'),
              FuriText(text: 'を'),
              FuriText(text: '保', furigana: '？', emphasize: true),
              FuriText(text: '存', furigana: 'ぞん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ほぞん'),
        PhraseAnswer(
            translation: NA.t('hoikuennikodomowoazukeru'),
            phraseParts: [
              FuriText(text: '保', furigana: '？', emphasize: true),
              FuriText(text: '育', furigana: 'いく', emphasize: true),
              FuriText(text: '園', furigana: 'えん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'を'),
              FuriText(text: '預', furigana: 'あず'),
              FuriText(text: 'ける'),
            ],
            answer: 'ほいくえん'),
        PhraseAnswer(
            translation: NA.t('kenkouwotamotsu'),
            phraseParts: [
              FuriText(text: '健康', furigana: 'けんこう'),
              FuriText(text: 'を'),
              FuriText(text: '保', furigana: '？', emphasize: true),
              FuriText(text: 'つ', emphasize: true),
            ],
            answer: 'たもつ'),
      ]),
  Kanji(
      translation: NA.t('改'),
      kanji: '改',
      onYomi: 'カイ',
      kunYomi: 'あらた(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaisatsudemachiawaseshiyou'),
            phraseParts: [
              FuriText(text: '改', furigana: '？', emphasize: true),
              FuriText(text: '札', furigana: 'さつ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'ち'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'わせしよう'),
            ],
            answer: 'かいさつ'),
        PhraseAnswer(
            translation: NA.t('seikatsuwoaratameru'),
            phraseParts: [
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'を'),
              FuriText(text: '改', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'あらためる'),
        PhraseAnswer(
            translation: NA.t('saabisuwokaizensuru'),
            phraseParts: [
              FuriText(text: 'サービス', furigana: 'service'),
              FuriText(text: 'を'),
              FuriText(text: '改', furigana: '？', emphasize: true),
              FuriText(text: '善', furigana: 'ぜん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かいぜん'),
      ]),
  Kanji(
      translation: NA.t('第'),
      kanji: '第',
      onYomi: 'ダイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daiichiinshougataisetsudesu'),
            phraseParts: [
              FuriText(text: '第', furigana: '？', emphasize: true),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '印象', furigana: 'いんしょう'),
              FuriText(text: 'が'),
              FuriText(text: '大切', furigana: 'たいせつ'),
              FuriText(text: 'です'),
            ],
            answer: 'だいいち'),
        PhraseAnswer(
            translation: NA.t('anzengadaiichidesu'),
            phraseParts: [
              FuriText(text: '安全', furigana: 'あんぜん'),
              FuriText(text: 'が'),
              FuriText(text: '第', furigana: '？', emphasize: true),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'だいいち'),
        PhraseAnswer(
            translation: NA.t('junbigadekishidaishuppatsushimasu'),
            phraseParts: [
              FuriText(text: '準備', furigana: 'じゅんび'),
              FuriText(text: 'ができ'),
              FuriText(text: '次', furigana: 'し', emphasize: true),
              FuriText(text: '第', furigana: '？', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '出発', furigana: 'しゅっぱつ'),
              FuriText(text: 'します'),
            ],
            answer: 'しだい'),
      ]),
  Kanji(
      translation: NA.t('結'),
      kanji: '結',
      onYomi: 'ケツ',
      kunYomi: 'むす(ぶ), ゆ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamiwomusubu'),
            phraseParts: [
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '結', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'むすぶ'),
        PhraseAnswer(
            translation: NA.t('shikennokekkagadeta'),
            phraseParts: [
              FuriText(text: '試験', furigana: 'しけん'),
              FuriText(text: 'の'),
              FuriText(text: '結', furigana: '？', emphasize: true),
              FuriText(text: '果', furigana: 'か', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'けっか'),
        PhraseAnswer(
            translation: NA.t('rainenkekkonshimasu'),
            phraseParts: [
              FuriText(text: '来年', furigana: 'らいねん'),
              FuriText(text: '結', furigana: '？', emphasize: true),
              FuriText(text: '婚', furigana: 'こん', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'けっこん'),
      ]),
  Kanji(
      translation: NA.t('派'),
      kanji: '派',
      onYomi: 'ハ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('rippanaiedesune'),
            phraseParts: [
              FuriText(text: '立', furigana: 'りっ', emphasize: true),
              FuriText(text: '派', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'ですね'),
            ],
            answer: 'りっぱ'),
        PhraseAnswer(
            translation: NA.t('sonodoresuhahadeda'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: 'ドレス', furigana: 'dress'),
              FuriText(text: 'は'),
              FuriText(text: '派', furigana: '？', emphasize: true),
              FuriText(text: '手', furigana: 'で', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'はで'),
        PhraseAnswer(
            translation: NA.t('watashihanekohadesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: '派', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'は'),
      ]),
  Kanji(
      translation: NA.t('府'),
      kanji: '府',
      onYomi: 'フ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oosakafunisundeiru'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '阪', furigana: 'さか', emphasize: true),
              FuriText(text: '府', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'おおさかふ'),
        PhraseAnswer(
            translation: NA.t('seifunohappyouwomiru'),
            phraseParts: [
              FuriText(text: '政', furigana: 'せい', emphasize: true),
              FuriText(text: '府', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '発表', furigana: 'はっぴょう'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'せいふ'),
        PhraseAnswer(
            translation: NA.t('kyoutofunokitaniumigaaru'),
            phraseParts: [
              FuriText(text: '京', furigana: 'きょう', emphasize: true),
              FuriText(text: '都', furigana: 'と', emphasize: true),
              FuriText(text: '府', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '北', furigana: 'きた'),
              FuriText(text: 'に'),
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'がある'),
            ],
            answer: 'きょうとふ'),
      ]),
  Kanji(
      translation: NA.t('査'),
      kanji: '査',
      onYomi: 'サ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kensanokekkawomatsu'),
            phraseParts: [
              FuriText(text: '検', furigana: 'けん', emphasize: true),
              FuriText(text: '査', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '結果', furigana: 'けっか'),
              FuriText(text: 'を'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'つ'),
            ],
            answer: 'けんさ'),
        PhraseAnswer(
            translation: NA.t('jikowochousasuru'),
            phraseParts: [
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'ちょう', emphasize: true),
              FuriText(text: '査', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ちょうさ'),
        PhraseAnswer(
            translation: NA.t('sousagatsuzuiteiru'),
            phraseParts: [
              FuriText(text: '捜', furigana: 'そう', emphasize: true),
              FuriText(text: '査', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'いている'),
            ],
            answer: 'そうさ'),
      ]),
  Kanji(
      translation: NA.t('委'),
      kanji: '委',
      onYomi: 'イ',
      kunYomi: 'ゆだ(ねる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iinkainisankasuru'),
            phraseParts: [
              FuriText(text: '委', furigana: '？', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '参加', furigana: 'さんか'),
              FuriText(text: 'する'),
            ],
            answer: 'いいんかい'),
        PhraseAnswer(
            translation: NA.t('kurasunoiinchouninatta'),
            phraseParts: [
              FuriText(text: 'クラス', furigana: 'class'),
              FuriText(text: 'の'),
              FuriText(text: '委', furigana: '？', emphasize: true),
              FuriText(text: '員', furigana: 'いん', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'いいんちょう'),
        PhraseAnswer(
            translation: NA.t('shigotowoitakusuru'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'を'),
              FuriText(text: '委', furigana: '？', emphasize: true),
              FuriText(text: '託', furigana: 'たく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いたく'),
      ]),
  Kanji(
      translation: NA.t('軍'),
      kanji: '軍',
      onYomi: 'グン',
      kunYomi: 'いくさ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sofuhagunjindatta'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'は'),
              FuriText(text: '軍', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'ぐんじん'),
        PhraseAnswer(
            translation: NA.t('guntainihairu'),
            phraseParts: [
              FuriText(text: '軍', furigana: '？', emphasize: true),
              FuriText(text: '隊', furigana: 'たい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'ぐんたい'),
        PhraseAnswer(
            translation: NA.t('kuugunnohikoukiwomita'),
            phraseParts: [
              FuriText(text: '空', furigana: 'くう', emphasize: true),
              FuriText(text: '軍', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '飛行機', furigana: 'ひこうき'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'くうぐん'),
      ]),
  Kanji(
      translation: NA.t('案'),
      kanji: '案',
      onYomi: 'アン',
      kunYomi: 'つくえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('iiangaarimasuka'),
            phraseParts: [
              FuriText(text: 'いい'),
              FuriText(text: '案', furigana: '？', emphasize: true),
              FuriText(text: 'がありますか？'),
            ],
            answer: 'あん'),
        PhraseAnswer(
            translation: NA.t('ekimadeannaishimasu'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'まで'),
              FuriText(text: '案', furigana: '？', emphasize: true),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'あんない'),
        PhraseAnswer(
            translation: NA.t('atarashiikikakuwoteiansuru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '企画', furigana: 'きかく'),
              FuriText(text: 'を'),
              FuriText(text: '提', furigana: 'てい', emphasize: true),
              FuriText(text: '案', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ていあん'),
      ]),
  Kanji(
      translation: NA.t('策'),
      kanji: '策',
      onYomi: 'サク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atsusataisakuwosuru'),
            phraseParts: [
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'さ'),
              FuriText(text: '対', furigana: 'たい', emphasize: true),
              FuriText(text: '策', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'たいさく'),
        PhraseAnswer(
            translation: NA.t('kaiketsusakuwokangaeru'),
            phraseParts: [
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: '決', furigana: 'けつ', emphasize: true),
              FuriText(text: '策', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'える'),
            ],
            answer: 'かいけつさく'),
        PhraseAnswer(
            translation: NA.t('kouenwosansakusuru'),
            phraseParts: [
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'を'),
              FuriText(text: '散', furigana: 'さん', emphasize: true),
              FuriText(text: '策', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さんさく'),
      ]),
  Kanji(
      translation: NA.t('団'),
      kanji: '団',
      onYomi: 'ダン, トン',
      kunYomi: 'かたまり, まる(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('dantaideryokousuru'),
            phraseParts: [
              FuriText(text: '団', furigana: '？', emphasize: true),
              FuriText(text: '体', furigana: 'たい', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'する'),
            ],
            answer: 'だんたい'),
        PhraseAnswer(
            translation: NA.t('futonwohosu'),
            phraseParts: [
              FuriText(text: '布', furigana: 'ふ', emphasize: true),
              FuriText(text: '団', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '干', furigana: 'ほ'),
              FuriText(text: 'す'),
            ],
            answer: 'ふとん'),
        PhraseAnswer(
            translation: NA.t('ekimaenodanchinisundeiru'),
            phraseParts: [
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'の'),
              FuriText(text: '団', furigana: '？', emphasize: true),
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'だんち'),
      ]),
  Kanji(
      translation: NA.t('各'),
      kanji: '各',
      onYomi: 'カク',
      kunYomi: 'おのおの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kakujidehirugohanwoyouisuru'),
            phraseParts: [
              FuriText(text: '各', furigana: '？', emphasize: true),
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '昼', furigana: 'ひる'),
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '用意', furigana: 'ようい'),
              FuriText(text: 'する'),
            ],
            answer: 'かくじ'),
        PhraseAnswer(
            translation: NA.t('konodenshahakakuekiteishadesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'は'),
              FuriText(text: '各', furigana: '？', emphasize: true),
              FuriText(text: '駅', furigana: 'えき', emphasize: true),
              FuriText(text: '停車', furigana: 'ていしゃ'),
              FuriText(text: 'です'),
            ],
            answer: 'かくえき'),
        PhraseAnswer(
            translation: NA.t('sekaikakkokukarahitogakuru'),
            phraseParts: [
              FuriText(text: '世界', furigana: 'せかい'),
              FuriText(text: '各', furigana: '？', emphasize: true),
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: 'から'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'く'),
              FuriText(text: 'る'),
            ],
            answer: 'かっこく'),
      ]),
  Kanji(
      translation: NA.t('島'),
      kanji: '島',
      onYomi: 'トウ',
      kunYomi: 'しま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chiisaishimanisumitai'),
            phraseParts: [
              FuriText(text: '小', furigana: 'ちい'),
              FuriText(text: 'さい'),
              FuriText(text: '島', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'みたい'),
            ],
            answer: 'しま'),
        PhraseAnswer(
            translation: NA.t('nihonhashimagunidesu'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'は'),
              FuriText(text: '島', furigana: '？', emphasize: true),
              FuriText(text: '国', furigana: 'ぐに', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しまぐに'),
        PhraseAnswer(
            translation: NA.t('mujintoudekurasu'),
            phraseParts: [
              FuriText(text: '無', furigana: 'む', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '島', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '暮', furigana: 'く'),
              FuriText(text: 'らす'),
            ],
            answer: 'むじんとう'),
      ]),
  Kanji(
      translation: NA.t('革'),
      kanji: '革',
      onYomi: 'カク',
      kunYomi: 'かわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kawagutsuwomigaku'),
            phraseParts: [
              FuriText(text: '革', furigana: '？', emphasize: true),
              FuriText(text: '靴', furigana: 'ぐつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '磨', furigana: 'みが'),
              FuriText(text: 'く'),
            ],
            answer: 'かわぐつ'),
        PhraseAnswer(
            translation: NA.t('kawanokabangahoshii'),
            phraseParts: [
              FuriText(text: '革', furigana: '？', emphasize: true),
              FuriText(text: 'のかばんが'),
              FuriText(text: '欲', furigana: 'ほ'),
              FuriText(text: 'しい'),
            ],
            answer: 'かわ'),
        PhraseAnswer(
            translation: NA.t('kyouikunokaikakugahitsuyouda'),
            phraseParts: [
              FuriText(text: '教育', furigana: 'きょういく'),
              FuriText(text: 'の'),
              FuriText(text: '改', furigana: 'かい', emphasize: true),
              FuriText(text: '革', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'だ'),
            ],
            answer: 'かいかく'),
      ]),
  Kanji(
      translation: NA.t('村'),
      kanji: '村',
      onYomi: 'ソン',
      kunYomi: 'むら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chiisanamuradesodatta'),
            phraseParts: [
              FuriText(text: '小', furigana: 'ちい'),
              FuriText(text: 'さな'),
              FuriText(text: '村', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '育', furigana: 'そだ'),
              FuriText(text: 'った'),
            ],
            answer: 'むら'),
        PhraseAnswer(
            translation: NA.t('murabitohaminnashinsetsuda'),
            phraseParts: [
              FuriText(text: '村', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'びと', emphasize: true),
              FuriText(text: 'はみんな'),
              FuriText(text: '親切', furigana: 'しんせつ'),
              FuriText(text: 'だ'),
            ],
            answer: 'むらびと'),
        PhraseAnswer(
            translation: NA.t('nousonnoseikatsuniakogareru'),
            phraseParts: [
              FuriText(text: '農', furigana: 'のう', emphasize: true),
              FuriText(text: '村', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'にあこがれる'),
            ],
            answer: 'のうそん'),
      ]),
  Kanji(
      translation: NA.t('勢'),
      kanji: '勢',
      onYomi: 'セイ',
      kunYomi: 'いきお(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sugoiikioidehashiru'),
            phraseParts: [
              FuriText(text: 'すごい'),
              FuriText(text: '勢', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '走', furigana: 'はし'),
              FuriText(text: 'る'),
            ],
            answer: 'いきおい'),
        PhraseAnswer(
            translation: NA.t('oozeinohitogaatsumatta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '勢', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'が'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'まった'),
            ],
            answer: 'おおぜい'),
        PhraseAnswer(
            translation: NA.t('shiseiwoyokusuru'),
            phraseParts: [
              FuriText(text: '姿', furigana: 'し', emphasize: true),
              FuriText(text: '勢', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '良', furigana: 'よ'),
              FuriText(text: 'くする'),
            ],
            answer: 'しせい'),
      ]),
  Kanji(
      translation: NA.t('減'),
      kanji: '減',
      onYomi: 'ゲン',
      kunYomi: 'へ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taijuugahetta'),
            phraseParts: [
              FuriText(text: '体重', furigana: 'たいじゅう'),
              FuriText(text: 'が'),
              FuriText(text: '減', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'へった'),
        PhraseAnswer(
            translation: NA.t('shiowoherasu'),
            phraseParts: [
              FuriText(text: '塩', furigana: 'しお'),
              FuriText(text: 'を'),
              FuriText(text: '減', furigana: '？', emphasize: true),
              FuriText(text: 'らす', emphasize: true),
            ],
            answer: 'へらす'),
        PhraseAnswer(
            translation: NA.t('kodomonokazugagenshoushiteiru'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'の'),
              FuriText(text: '数', furigana: 'かず'),
              FuriText(text: 'が'),
              FuriText(text: '減', furigana: '？', emphasize: true),
              FuriText(text: '少', furigana: 'しょう', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'げんしょう'),
      ]),
  Kanji(
      translation: NA.t('再'),
      kanji: '再',
      onYomi: 'サイ, サ',
      kunYomi: 'ふたた(び)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('saraishuuaimashou'),
            phraseParts: [
              FuriText(text: '再', furigana: '？', emphasize: true),
              FuriText(text: '来', furigana: 'らい', emphasize: true),
              FuriText(text: '週', furigana: 'しゅう', emphasize: true),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'いましょう'),
            ],
            answer: 'さらいしゅう'),
        PhraseAnswer(
            translation: NA.t('dougawosaiseisuru'),
            phraseParts: [
              FuriText(text: '動画', furigana: 'どうが'),
              FuriText(text: 'を'),
              FuriText(text: '再', furigana: '？', emphasize: true),
              FuriText(text: '生', furigana: 'せい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さいせい'),
        PhraseAnswer(
            translation: NA.t('futatabinihonnikita'),
            phraseParts: [
              FuriText(text: '再', furigana: '？', emphasize: true),
              FuriText(text: 'び', emphasize: true),
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'に'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'ふたたび'),
      ]),
  Kanji(
      translation: NA.t('税'),
      kanji: '税',
      onYomi: 'ゼイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('zeikinwoharau'),
            phraseParts: [
              FuriText(text: '税', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '払', furigana: 'はら'),
              FuriText(text: 'う'),
            ],
            answer: 'ぜいきん'),
        PhraseAnswer(
            translation: NA.t('shouhizeihajuupaasentodesu'),
            phraseParts: [
              FuriText(text: '消', furigana: 'しょう', emphasize: true),
              FuriText(text: '費', furigana: 'ひ', emphasize: true),
              FuriText(text: '税', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '十', furigana: 'じゅう'),
              FuriText(text: 'パーセント', furigana: 'percent'),
              FuriText(text: 'です'),
            ],
            answer: 'しょうひぜい'),
        PhraseAnswer(
            translation: NA.t('kononedanhazeikomidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '値段', furigana: 'ねだん'),
              FuriText(text: 'は'),
              FuriText(text: '税', furigana: '？', emphasize: true),
              FuriText(text: '込', furigana: 'こ', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ぜいこみ'),
      ]),
  Kanji(
      translation: NA.t('営'),
      kanji: '営',
      onYomi: 'エイ',
      kunYomi: 'いとな(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('eigyoujikanhananjimadedesuka'),
            phraseParts: [
              FuriText(text: '営', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'は'),
              FuriText(text: '何時', furigana: 'なんじ'),
              FuriText(text: 'までですか？'),
            ],
            answer: 'えいぎょう'),
        PhraseAnswer(
            translation: NA.t('chichihamisewokeieishiteiru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'を'),
              FuriText(text: '経', furigana: 'けい', emphasize: true),
              FuriText(text: '営', furigana: '？', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'けいえい'),
        PhraseAnswer(
            translation: NA.t('ryoushinharyokanwoitonandeiru'),
            phraseParts: [
              FuriText(text: '両親', furigana: 'りょうしん'),
              FuriText(text: 'は'),
              FuriText(text: '旅館', furigana: 'りょかん'),
              FuriText(text: 'を'),
              FuriText(text: '営', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'いとなんで'),
      ]),
  Kanji(
      translation: NA.t('比'),
      kanji: '比',
      onYomi: 'ヒ',
      kunYomi: 'くら(べる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nedanwokuraberu'),
            phraseParts: [
              FuriText(text: '値段', furigana: 'ねだん'),
              FuriText(text: 'を'),
              FuriText(text: '比', furigana: '？', emphasize: true),
              FuriText(text: 'べる', emphasize: true),
            ],
            answer: 'くらべる'),
        PhraseAnswer(
            translation: NA.t('futatsunoshouhinwohikakusuru'),
            phraseParts: [
              FuriText(text: '二', furigana: 'ふた'),
              FuriText(text: 'つの'),
              FuriText(text: '商品', furigana: 'しょうひん'),
              FuriText(text: 'を'),
              FuriText(text: '比', furigana: '？', emphasize: true),
              FuriText(text: '較', furigana: 'かく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ひかく'),
        PhraseAnswer(
            translation: NA.t('konoheyahahikakutekihiroi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'は'),
              FuriText(text: '比', furigana: '？', emphasize: true),
              FuriText(text: '較', furigana: 'かく', emphasize: true),
              FuriText(text: '的', furigana: 'てき', emphasize: true),
              FuriText(text: '広', furigana: 'ひろ'),
              FuriText(text: 'い'),
            ],
            answer: 'ひかくてき'),
      ]),
  Kanji(
      translation: NA.t('防'),
      kanji: '防',
      onYomi: 'ボウ',
      kunYomi: 'ふせ(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kazewoyobousuru'),
            phraseParts: [
              FuriText(text: '風邪', furigana: 'かぜ'),
              FuriText(text: 'を'),
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '防', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'よぼう'),
        PhraseAnswer(
            translation: NA.t('jikowofusegu'),
            phraseParts: [
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'を'),
              FuriText(text: '防', furigana: '？', emphasize: true),
              FuriText(text: 'ぐ', emphasize: true),
            ],
            answer: 'ふせぐ'),
        PhraseAnswer(
            translation: NA.t('konotokeihabousuidesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'は'),
              FuriText(text: '防', furigana: '？', emphasize: true),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ぼうすい'),
      ]),
  Kanji(
      translation: NA.t('補'),
      kanji: '補',
      onYomi: 'ホ',
      kunYomi: 'おぎな(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('suibunwohokyuusuru'),
            phraseParts: [
              FuriText(text: '水分', furigana: 'すいぶん'),
              FuriText(text: 'を'),
              FuriText(text: '補', furigana: '？', emphasize: true),
              FuriText(text: '給', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ほきゅう'),
        PhraseAnswer(
            translation: NA.t('tarinaibunwooginau'),
            phraseParts: [
              FuriText(text: '足', furigana: 'た'),
              FuriText(text: 'りない'),
              FuriText(text: '分', furigana: 'ぶん'),
              FuriText(text: 'を'),
              FuriText(text: '補', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'おぎなう'),
        PhraseAnswer(
            translation: NA.t('karehasenkyonokouhoshada'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '選挙', furigana: 'せんきょ'),
              FuriText(text: 'の'),
              FuriText(text: '候', furigana: 'こう', emphasize: true),
              FuriText(text: '補', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'こうほしゃ'),
      ]),
  Kanji(
      translation: NA.t('境'),
      kanji: '境',
      onYomi: 'キョウ',
      kunYomi: 'さかい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokkyouwokoeru'),
            phraseParts: [
              FuriText(text: '国', furigana: 'こっ', emphasize: true),
              FuriText(text: '境', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '越', furigana: 'こ'),
              FuriText(text: 'える'),
            ],
            answer: 'こっきょう'),
        PhraseAnswer(
            translation: NA.t('kankyouwomamorou'),
            phraseParts: [
              FuriText(text: '環', furigana: 'かん', emphasize: true),
              FuriText(text: '境', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'ろう'),
            ],
            answer: 'かんきょう'),
        PhraseAnswer(
            translation: NA.t('tonarinoietonosakaimenikigaaru'),
            phraseParts: [
              FuriText(text: '隣', furigana: 'となり'),
              FuriText(text: 'の'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'との'),
              FuriText(text: '境', furigana: '？', emphasize: true),
              FuriText(text: '目', furigana: 'め', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'がある'),
            ],
            answer: 'さかいめ'),
      ]),
  Kanji(
      translation: NA.t('導'),
      kanji: '導',
      onYomi: 'ドウ',
      kunYomi: 'みちび(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseinoshidouwoukeru'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'の'),
              FuriText(text: '指', furigana: 'し', emphasize: true),
              FuriText(text: '導', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'しどう'),
        PhraseAnswer(
            translation: NA.t('atarashiishisutemuwodounyuusuru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: 'システム', furigana: 'system'),
              FuriText(text: 'を'),
              FuriText(text: '導', furigana: '？', emphasize: true),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'どうにゅう'),
        PhraseAnswer(
            translation: NA.t('chiimuwoyuushounimichibiku'),
            phraseParts: [
              FuriText(text: 'チーム', furigana: 'team'),
              FuriText(text: 'を'),
              FuriText(text: '優勝', furigana: 'ゆうしょう'),
              FuriText(text: 'に'),
              FuriText(text: '導', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'みちびく'),
      ]),
  Kanji(
      translation: NA.t('副'),
      kanji: '副',
      onYomi: 'フク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokusurihafukusayougaaru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'は'),
              FuriText(text: '副', furigana: '？', emphasize: true),
              FuriText(text: '作', furigana: 'さ', emphasize: true),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ふくさよう'),
        PhraseAnswer(
            translation: NA.t('fukushachounisoudansuru'),
            phraseParts: [
              FuriText(text: '副', furigana: '？', emphasize: true),
              FuriText(text: '社', furigana: 'しゃ', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '相談', furigana: 'そうだん'),
              FuriText(text: 'する'),
            ],
            answer: 'ふくしゃちょう'),
        PhraseAnswer(
            translation: NA.t('fukugyouwohajimeta'),
            phraseParts: [
              FuriText(text: '副', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'めた'),
            ],
            answer: 'ふくぎょう'),
      ]),
  Kanji(
      translation: NA.t('算'),
      kanji: '算',
      onYomi: 'サン',
      kunYomi: 'そろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('keisangahayai'),
            phraseParts: [
              FuriText(text: '計', furigana: 'けい', emphasize: true),
              FuriText(text: '算', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '速', furigana: 'はや'),
              FuriText(text: 'い'),
            ],
            answer: 'けいさん'),
        PhraseAnswer(
            translation: NA.t('ryokounoyosanwokimeru'),
            phraseParts: [
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'の'),
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '算', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '決', furigana: 'き'),
              FuriText(text: 'める'),
            ],
            answer: 'よさん'),
        PhraseAnswer(
            translation: NA.t('sansuunoshukudaiwosuru'),
            phraseParts: [
              FuriText(text: '算', furigana: '？', emphasize: true),
              FuriText(text: '数', furigana: 'すう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '宿題', furigana: 'しゅくだい'),
              FuriText(text: 'をする'),
            ],
            answer: 'さんすう'),
      ]),
  Kanji(
      translation: NA.t('輸'),
      kanji: '輸',
      onYomi: 'ユ, シュ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kurumawoyushutsusuru'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '輸', furigana: '？', emphasize: true),
              FuriText(text: '出', furigana: 'しゅつ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ゆしゅつ'),
        PhraseAnswer(
            translation: NA.t('korehayunyuuhindesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '輸', furigana: '？', emphasize: true),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: '品', furigana: 'ひん'),
              FuriText(text: 'です'),
            ],
            answer: 'ゆにゅう'),
        PhraseAnswer(
            translation: NA.t('torakkudeyusousuru'),
            phraseParts: [
              FuriText(text: 'トラック', furigana: 'truck'),
              FuriText(text: 'で'),
              FuriText(text: '輸', furigana: '？', emphasize: true),
              FuriText(text: '送', furigana: 'そう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ゆそう'),
      ]),
  Kanji(
      translation: NA.t('述'),
      kanji: '述',
      onYomi: 'ジュツ',
      kunYomi: 'の(べる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ikenwonoberu'),
            phraseParts: [
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'を'),
              FuriText(text: '述', furigana: '？', emphasize: true),
              FuriText(text: 'べる', emphasize: true),
            ],
            answer: 'のべる'),
        PhraseAnswer(
            translation: NA.t('kijutsumondaiganigateda'),
            phraseParts: [
              FuriText(text: '記', furigana: 'き', emphasize: true),
              FuriText(text: '述', furigana: '？', emphasize: true),
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'が'),
              FuriText(text: '苦手', furigana: 'にがて'),
              FuriText(text: 'だ'),
            ],
            answer: 'きじゅつ'),
        PhraseAnswer(
            translation: NA.t('zenjutsunotooridesu'),
            phraseParts: [
              FuriText(text: '前', furigana: 'ぜん', emphasize: true),
              FuriText(text: '述', furigana: '？', emphasize: true),
              FuriText(text: 'のとおりです'),
            ],
            answer: 'ぜんじゅつ'),
      ]),
  Kanji(
      translation: NA.t('線'),
      kanji: '線',
      onYomi: 'セン',
      kunYomi: 'すじ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('massugunasenwohiku'),
            phraseParts: [
              FuriText(text: 'まっすぐな'),
              FuriText(text: '線', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '引', furigana: 'ひ'),
              FuriText(text: 'く'),
            ],
            answer: 'せん'),
        PhraseAnswer(
            translation: NA.t('shinkansendeoosakaniiku'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '幹', furigana: 'かん', emphasize: true),
              FuriText(text: '線', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '大阪', furigana: 'おおさか'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'しんかんせん'),
        PhraseAnswer(
            translation: NA.t('sanbansennidenshagamairimasu'),
            phraseParts: [
              FuriText(text: '三番', furigana: 'さんばん'),
              FuriText(text: '線', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '参', furigana: 'まい'),
              FuriText(text: 'ります'),
            ],
            answer: 'せん'),
      ]),
  Kanji(
      translation: NA.t('農'),
      kanji: '農',
      onYomi: 'ノウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sofuhanoukadesu'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'は'),
              FuriText(text: '農', furigana: '？', emphasize: true),
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'のうか'),
        PhraseAnswer(
            translation: NA.t('nougyouwotetsudau'),
            phraseParts: [
              FuriText(text: '農', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'う'),
            ],
            answer: 'のうぎょう'),
        PhraseAnswer(
            translation: NA.t('nouyakuwotsukawanaiyasai'),
            phraseParts: [
              FuriText(text: '農', furigana: '？', emphasize: true),
              FuriText(text: '薬', furigana: 'やく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'わない'),
              FuriText(text: '野菜', furigana: 'やさい'),
            ],
            answer: 'のうやく'),
      ]),
  Kanji(
      translation: NA.t('州'),
      kanji: '州',
      onYomi: 'シュウ',
      kunYomi: 'す',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('amerikanihagojuunoshuugaaru'),
            phraseParts: [
              FuriText(text: 'アメリカ', furigana: 'America'),
              FuriText(text: 'には'),
              FuriText(text: '五十', furigana: 'ごじゅう'),
              FuriText(text: 'の'),
              FuriText(text: '州', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'しゅう'),
        PhraseAnswer(
            translation: NA.t('kyuushuuhaatatakai'),
            phraseParts: [
              FuriText(text: '九', furigana: 'きゅう', emphasize: true),
              FuriText(text: '州', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '暖', furigana: 'あたた'),
              FuriText(text: 'かい'),
            ],
            answer: 'きゅうしゅう'),
        PhraseAnswer(
            translation: NA.t('kariforuniashuunisumu'),
            phraseParts: [
              FuriText(text: 'カリフォルニア', furigana: 'California'),
              FuriText(text: '州', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'む'),
            ],
            answer: 'しゅう'),
      ]),
  Kanji(
      translation: NA.t('武'),
      kanji: '武',
      onYomi: 'ブ, ム',
      kunYomi: 'たけ(し)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bushinoeigawomiru'),
            phraseParts: [
              FuriText(text: '武', furigana: '？', emphasize: true),
              FuriText(text: '士', furigana: 'し', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'ぶし'),
        PhraseAnswer(
            translation: NA.t('budouwonaraitai'),
            phraseParts: [
              FuriText(text: '武', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'いたい'),
            ],
            answer: 'ぶどう'),
        PhraseAnswer(
            translation: NA.t('bukiwosutenasai'),
            phraseParts: [
              FuriText(text: '武', furigana: '？', emphasize: true),
              FuriText(text: '器', furigana: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '捨', furigana: 'す'),
              FuriText(text: 'てなさい！'),
            ],
            answer: 'ぶき'),
      ]),
  Kanji(
      translation: NA.t('象'),
      kanji: '象',
      onYomi: 'ショウ, ゾウ',
      kunYomi: 'かたど(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('zouhahanaganagai'),
            phraseParts: [
              FuriText(text: '象', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '鼻', furigana: 'はな'),
              FuriText(text: 'が'),
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
            ],
            answer: 'ぞう'),
        PhraseAnswer(
            translation: NA.t('nihonnoinshouhadoudesuka'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '印', furigana: 'いん', emphasize: true),
              FuriText(text: '象', furigana: '？', emphasize: true),
              FuriText(text: 'はどうですか？'),
            ],
            answer: 'いんしょう'),
        PhraseAnswer(
            translation: NA.t('genshounogeninwoshiraberu'),
            phraseParts: [
              FuriText(text: '現', furigana: 'げん', emphasize: true),
              FuriText(text: '象', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '原因', furigana: 'げんいん'),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'げんしょう'),
      ]),
  Kanji(
      translation: NA.t('域'),
      kanji: '域',
      onYomi: 'イキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konochiikihayukigaooi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: '域', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'ちいき'),
        PhraseAnswer(
            translation: NA.t('kuikigaidehatsukaemasen'),
            phraseParts: [
              FuriText(text: '区', furigana: 'く', emphasize: true),
              FuriText(text: '域', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい'),
              FuriText(text: 'では'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'えません'),
            ],
            answer: 'くいき'),
        PhraseAnswer(
            translation: NA.t('kawanoryuuikinimachigaaru'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'の'),
              FuriText(text: '流', furigana: 'りゅう', emphasize: true),
              FuriText(text: '域', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'がある'),
            ],
            answer: 'りゅういき'),
      ]),
  Kanji(
      translation: NA.t('額'),
      kanji: '額',
      onYomi: 'ガク',
      kunYomi: 'ひたい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kingakuwokakuninshitekudasai'),
            phraseParts: [
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: '額', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'してください'),
            ],
            answer: 'きんがく'),
        PhraseAnswer(
            translation: NA.t('ewogakuniireru'),
            phraseParts: [
              FuriText(text: '絵', furigana: 'え'),
              FuriText(text: 'を'),
              FuriText(text: '額', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'がく'),
        PhraseAnswer(
            translation: NA.t('hitainiasewokaku'),
            phraseParts: [
              FuriText(text: '額', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '汗', furigana: 'あせ'),
              FuriText(text: 'をかく'),
            ],
            answer: 'ひたい'),
      ]),
  Kanji(
      translation: NA.t('欧'),
      kanji: '欧',
      onYomi: 'オウ',
      kunYomi: 'うた(う), は(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oubeinobunkawomanabu'),
            phraseParts: [
              FuriText(text: '欧', furigana: '？', emphasize: true),
              FuriText(text: '米', furigana: 'べい', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '文化', furigana: 'ぶんか'),
              FuriText(text: 'を'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'おうべい'),
        PhraseAnswer(
            translation: NA.t('natsunihokuouworyokousuru'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'に'),
              FuriText(text: '北', furigana: 'ほく', emphasize: true),
              FuriText(text: '欧', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '旅行', furigana: 'りょこう'),
              FuriText(text: 'する'),
            ],
            answer: 'ほくおう'),
        PhraseAnswer(
            translation: NA.t('oushuunokeizainyuusuwoyomu'),
            phraseParts: [
              FuriText(text: '欧', furigana: '？', emphasize: true),
              FuriText(text: '州', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '経済', furigana: 'けいざい'),
              FuriText(text: 'ニュース', furigana: 'news'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'おうしゅう'),
      ]),
  Kanji(
      translation: NA.t('担'),
      kanji: '担',
      onYomi: 'タン',
      kunYomi: 'かつ(ぐ), にな(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashigatantoushimasu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'が'),
              FuriText(text: '担', furigana: '？', emphasize: true),
              FuriText(text: '当', furigana: 'とう', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'たんとう'),
        PhraseAnswer(
            translation: NA.t('tanninnosenseitohanasu'),
            phraseParts: [
              FuriText(text: '担', furigana: '？', emphasize: true),
              FuriText(text: '任', furigana: 'にん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'と'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'たんにん'),
        PhraseAnswer(
            translation: NA.t('hiyouwofutansuru'),
            phraseParts: [
              FuriText(text: '費用', furigana: 'ひよう'),
              FuriText(text: 'を'),
              FuriText(text: '負', furigana: 'ふ', emphasize: true),
              FuriText(text: '担', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ふたん'),
      ]),
  Kanji(
      translation: NA.t('準'),
      kanji: '準',
      onYomi: 'ジュン',
      kunYomi: 'じゅん(じる), なぞら(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('junbihaiidesuka'),
            phraseParts: [
              FuriText(text: '準', furigana: '？', emphasize: true),
              FuriText(text: '備', furigana: 'び', emphasize: true),
              FuriText(text: 'はいいですか？'),
            ],
            answer: 'じゅんび'),
        PhraseAnswer(
            translation: NA.t('seikatsunosuijungatakai'),
            phraseParts: [
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'の'),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '準', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'すいじゅん'),
        PhraseAnswer(
            translation: NA.t('junkesshoudemaketa'),
            phraseParts: [
              FuriText(text: '準', furigana: '？', emphasize: true),
              FuriText(text: '決', furigana: 'けっ', emphasize: true),
              FuriText(text: '勝', furigana: 'しょう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '負', furigana: 'ま'),
              FuriText(text: 'けた'),
            ],
            answer: 'じゅんけっしょう'),
      ]),
  Kanji(
      translation: NA.t('賞'),
      kanji: '賞',
      onYomi: 'ショウ',
      kunYomi: 'ほ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shouwomoratta'),
            phraseParts: [
              FuriText(text: '賞', furigana: '？', emphasize: true),
              FuriText(text: 'をもらった'),
            ],
            answer: 'しょう'),
        PhraseAnswer(
            translation: NA.t('shoumikigengakireteiru'),
            phraseParts: [
              FuriText(text: '賞', furigana: '？', emphasize: true),
              FuriText(text: '味', furigana: 'み', emphasize: true),
              FuriText(text: '期限', furigana: 'きげん'),
              FuriText(text: 'が'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'れている'),
            ],
            answer: 'しょうみ'),
        PhraseAnswer(
            translation: NA.t('shoukinhahyakumanendesu'),
            phraseParts: [
              FuriText(text: '賞', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '百万円', furigana: 'ひゃくまんえん'),
              FuriText(text: 'です'),
            ],
            answer: 'しょうきん'),
      ]),
  Kanji(
      translation: NA.t('辺'),
      kanji: '辺',
      onYomi: 'ヘン',
      kunYomi: 'あた(り), べ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohenniginkouhaarimasuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '辺', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'へん'),
        PhraseAnswer(
            translation: NA.t('ekinoshuuhenhabenrida'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'の'),
              FuriText(text: '周', furigana: 'しゅう', emphasize: true),
              FuriText(text: '辺', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '便利', furigana: 'べんり'),
              FuriText(text: 'だ'),
            ],
            answer: 'しゅうへん'),
        PhraseAnswer(
            translation: NA.t('umibewosanposuru'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ', emphasize: true),
              FuriText(text: '辺', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '散歩', furigana: 'さんぽ'),
              FuriText(text: 'する'),
            ],
            answer: 'うみべ'),
      ]),
  Kanji(
      translation: NA.t('造'),
      kanji: '造',
      onYomi: 'ゾウ',
      kunYomi: 'つく(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kurumanoseizoukoujoudehataraku'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'の'),
              FuriText(text: '製', furigana: 'せい', emphasize: true),
              FuriText(text: '造', furigana: '？', emphasize: true),
              FuriText(text: '工場', furigana: 'こうじょう'),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'せいぞう'),
        PhraseAnswer(
            translation: NA.t('mokuzounoienisumu'),
            phraseParts: [
              FuriText(text: '木', furigana: 'もく', emphasize: true),
              FuriText(text: '造', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'む'),
            ],
            answer: 'もくぞう'),
        PhraseAnswer(
            translation: NA.t('heyawokaizousuru'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'を'),
              FuriText(text: '改', furigana: 'かい', emphasize: true),
              FuriText(text: '造', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かいぞう'),
      ]),
  Kanji(
      translation: NA.t('被'),
      kanji: '被',
      onYomi: 'ヒ',
      kunYomi: 'こうむ(る), かぶ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('boushiwokaburu'),
            phraseParts: [
              FuriText(text: '帽子', furigana: 'ぼうし'),
              FuriText(text: 'を'),
              FuriText(text: '被', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'かぶる'),
        PhraseAnswer(
            translation: NA.t('jishinnohigaigaookii'),
            phraseParts: [
              FuriText(text: '地震', furigana: 'じしん'),
              FuriText(text: 'の'),
              FuriText(text: '被', furigana: '？', emphasize: true),
              FuriText(text: '害', furigana: 'がい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'ひがい'),
        PhraseAnswer(
            translation: NA.t('jikonohigaishawotasukeru'),
            phraseParts: [
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'の'),
              FuriText(text: '被', furigana: '？', emphasize: true),
              FuriText(text: '害', furigana: 'がい', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '助', furigana: 'たす'),
              FuriText(text: 'ける'),
            ],
            answer: 'ひがいしゃ'),
      ]),
  Kanji(
      translation: NA.t('技'),
      kanji: '技',
      onYomi: 'ギ',
      kunYomi: 'わざ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gijutsugahitsuyounashigotodesu'),
            phraseParts: [
              FuriText(text: '技', furigana: '？', emphasize: true),
              FuriText(text: '術', furigana: 'じゅつ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'な'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'です'),
            ],
            answer: 'ぎじゅつ'),
        PhraseAnswer(
            translation: NA.t('juudounowazawooboeru'),
            phraseParts: [
              FuriText(text: '柔道', furigana: 'じゅうどう'),
              FuriText(text: 'の'),
              FuriText(text: '技', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: 'おぼ'),
              FuriText(text: 'える'),
            ],
            answer: 'わざ'),
        PhraseAnswer(
            translation: NA.t('subarashiiengidatta'),
            phraseParts: [
              FuriText(text: 'すばらしい'),
              FuriText(text: '演', furigana: 'えん', emphasize: true),
              FuriText(text: '技', furigana: '？', emphasize: true),
              FuriText(text: 'だった'),
            ],
            answer: 'えんぎ'),
      ]),
  Kanji(
      translation: NA.t('低'),
      kanji: '低',
      onYomi: 'テイ',
      kunYomi: 'ひく(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kiongahikui'),
            phraseParts: [
              FuriText(text: '気温', furigana: 'きおん'),
              FuriText(text: 'が'),
              FuriText(text: '低', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'ひくい'),
        PhraseAnswer(
            translation: NA.t('saiteidemoisshuukankakaru'),
            phraseParts: [
              FuriText(text: '最', furigana: 'さい', emphasize: true),
              FuriText(text: '低', furigana: '？', emphasize: true),
              FuriText(text: 'でも'),
              FuriText(text: '一週間', furigana: 'いっしゅうかん'),
              FuriText(text: 'かかる'),
            ],
            answer: 'さいてい'),
        PhraseAnswer(
            translation: NA.t('ondogateikasuru'),
            phraseParts: [
              FuriText(text: '温度', furigana: 'おんど'),
              FuriText(text: 'が'),
              FuriText(text: '低', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ていか'),
      ]),
  Kanji(
      translation: NA.t('復'),
      kanji: '復',
      onYomi: 'フク',
      kunYomi: 'また',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jugyounofukushuuwosuru'),
            phraseParts: [
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'の'),
              FuriText(text: '復', furigana: '？', emphasize: true),
              FuriText(text: '習', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'ふくしゅう'),
        PhraseAnswer(
            translation: NA.t('oufukunokippuwokudasai'),
            phraseParts: [
              FuriText(text: '往', furigana: 'おう', emphasize: true),
              FuriText(text: '復', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '切符', furigana: 'きっぷ'),
              FuriText(text: 'をください'),
            ],
            answer: 'おうふく'),
        PhraseAnswer(
            translation: NA.t('tairyokugakaifukushita'),
            phraseParts: [
              FuriText(text: '体力', furigana: 'たいりょく'),
              FuriText(text: 'が'),
              FuriText(text: '回', furigana: 'かい', emphasize: true),
              FuriText(text: '復', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かいふく'),
      ]),
  Kanji(
      translation: NA.t('移'),
      kanji: '移',
      onYomi: 'イ',
      kunYomi: 'うつ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sekiwoutsuru'),
            phraseParts: [
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'を'),
              FuriText(text: '移', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'うつる'),
        PhraseAnswer(
            translation: NA.t('kurumadeidousuru'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'で'),
              FuriText(text: '移', furigana: '？', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いどう'),
        PhraseAnswer(
            translation: NA.t('misegaekimaeniitenshita'),
            phraseParts: [
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'が'),
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'に'),
              FuriText(text: '移', furigana: '？', emphasize: true),
              FuriText(text: '転', furigana: 'てん', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'いてん'),
      ]),
  Kanji(
      translation: NA.t('個'),
      kanji: '個',
      onYomi: 'コ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ringowosankokatta'),
            phraseParts: [
              FuriText(text: 'りんごを'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '個', furigana: '？', emphasize: true),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'さんこ'),
        PhraseAnswer(
            translation: NA.t('kojinjouhouwomamoru'),
            phraseParts: [
              FuriText(text: '個', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: '情報', furigana: 'じょうほう'),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'こじん'),
        PhraseAnswer(
            translation: NA.t('koseitekinafukugasukida'),
            phraseParts: [
              FuriText(text: '個', furigana: '？', emphasize: true),
              FuriText(text: '性', furigana: 'せい', emphasize: true),
              FuriText(text: '的', furigana: 'てき'),
              FuriText(text: 'な'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きだ'),
            ],
            answer: 'こせい'),
      ]),
  Kanji(
      translation: NA.t('門'),
      kanji: '門',
      onYomi: 'モン',
      kunYomi: 'かど, と',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gakkounomongashimatta'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '門', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '閉', furigana: 'し'),
              FuriText(text: 'まった'),
            ],
            answer: 'もん'),
        PhraseAnswer(
            translation: NA.t('senmonhanandesuka'),
            phraseParts: [
              FuriText(text: '専', furigana: 'せん', emphasize: true),
              FuriText(text: '門', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'せんもん'),
        PhraseAnswer(
            translation: NA.t('seimonnomaenishuugoushitekudasai'),
            phraseParts: [
              FuriText(text: '正', furigana: 'せい', emphasize: true),
              FuriText(text: '門', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'に'),
              FuriText(text: '集合', furigana: 'しゅうごう'),
              FuriText(text: 'してください'),
            ],
            answer: 'せいもん'),
      ]),
  Kanji(
      translation: NA.t('課'),
      kanji: '課',
      onYomi: 'カ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyouhadaisankawobenkyoushimasu'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '第三', furigana: 'だいさん'),
              FuriText(text: '課', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'します'),
            ],
            answer: 'か'),
        PhraseAnswer(
            translation: NA.t('kachounidenwagaarimashita'),
            phraseParts: [
              FuriText(text: '課', furigana: '？', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '電話', furigana: 'でんわ'),
              FuriText(text: 'がありました'),
            ],
            answer: 'かちょう'),
        PhraseAnswer(
            translation: NA.t('kadaiwoteishutsusuru'),
            phraseParts: [
              FuriText(text: '課', furigana: '？', emphasize: true),
              FuriText(text: '題', furigana: 'だい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '提出', furigana: 'ていしゅつ'),
              FuriText(text: 'する'),
            ],
            answer: 'かだい'),
      ]),
  Kanji(
      translation: NA.t('脳'),
      kanji: '脳',
      onYomi: 'ノウ',
      kunYomi: 'のうずる',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nounokensawoukeru'),
            phraseParts: [
              FuriText(text: '脳', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '検査', furigana: 'けんさ'),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'のう'),
        PhraseAnswer(
            translation: NA.t('zunouwotsukaugeemu'),
            phraseParts: [
              FuriText(text: '頭', furigana: 'ず', emphasize: true),
              FuriText(text: '脳', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
              FuriText(text: 'ゲーム', furigana: 'game'),
            ],
            answer: 'ずのう'),
        PhraseAnswer(
            translation: NA.t('shunoukaidangaakareta'),
            phraseParts: [
              FuriText(text: '首', furigana: 'しゅ', emphasize: true),
              FuriText(text: '脳', furigana: '？', emphasize: true),
              FuriText(text: '会談', furigana: 'かいだん'),
              FuriText(text: 'が'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'かれた'),
            ],
            answer: 'しゅのう'),
      ]),
  Kanji(
      translation: NA.t('極'),
      kanji: '極',
      onYomi: 'キョク, ゴク',
      kunYomi: 'きわ(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hokkyokunokoorigatoketeiru'),
            phraseParts: [
              FuriText(text: '北', furigana: 'ほっ', emphasize: true),
              FuriText(text: '極', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '氷', furigana: 'こおり'),
              FuriText(text: 'が'),
              FuriText(text: '解', furigana: 'と'),
              FuriText(text: 'けている'),
            ],
            answer: 'ほっきょく'),
        PhraseAnswer(
            translation: NA.t('kyokutannaikendesune'),
            phraseParts: [
              FuriText(text: '極', furigana: '？', emphasize: true),
              FuriText(text: '端', furigana: 'たん', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'ですね'),
            ],
            answer: 'きょくたん'),
        PhraseAnswer(
            translation: NA.t('nankyokunihapengingairu'),
            phraseParts: [
              FuriText(text: '南', furigana: 'なん', emphasize: true),
              FuriText(text: '極', furigana: '？', emphasize: true),
              FuriText(text: 'には'),
              FuriText(text: 'ペンギン', furigana: 'penguin'),
              FuriText(text: 'がいる'),
            ],
            answer: 'なんきょく'),
      ]),
  Kanji(
      translation: NA.t('含'),
      kanji: '含',
      onYomi: 'ガン',
      kunYomi: 'ふく(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kononedanhachoushokuwofukumimasuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '値段', furigana: 'ねだん'),
              FuriText(text: 'は'),
              FuriText(text: '朝食', furigana: 'ちょうしょく'),
              FuriText(text: 'を'),
              FuriText(text: '含', furigana: '？', emphasize: true),
              FuriText(text: 'みます', emphasize: true),
              FuriText(text: 'か？'),
            ],
            answer: 'ふくみます'),
        PhraseAnswer(
            translation: NA.t('zeikingafukumareteiru'),
            phraseParts: [
              FuriText(text: '税金', furigana: 'ぜいきん'),
              FuriText(text: 'が'),
              FuriText(text: '含', furigana: '？', emphasize: true),
              FuriText(text: 'まれて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'ふくまれて'),
        PhraseAnswer(
            translation: NA.t('remonhabitaminwoookufukumu'),
            phraseParts: [
              FuriText(text: 'レモン', furigana: 'lemon'),
              FuriText(text: 'は'),
              FuriText(text: 'ビタミン', furigana: 'vitamin'),
              FuriText(text: 'を'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'く'),
              FuriText(text: '含', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'ふくむ'),
      ]),
  Kanji(
      translation: NA.t('蔵'),
      kanji: '蔵',
      onYomi: 'ゾウ',
      kunYomi: 'くら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('reizoudehozonshitekudasai'),
            phraseParts: [
              FuriText(text: '冷', furigana: 'れい', emphasize: true),
              FuriText(text: '蔵', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '保存', furigana: 'ほぞん'),
              FuriText(text: 'してください'),
            ],
            answer: 'れいぞう'),
        PhraseAnswer(
            translation: NA.t('furuikuraganokotteiru'),
            phraseParts: [
              FuriText(text: '古', furigana: 'ふる'),
              FuriText(text: 'い'),
              FuriText(text: '蔵', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '残', furigana: 'のこ'),
              FuriText(text: 'っている'),
            ],
            answer: 'くら'),
        PhraseAnswer(
            translation: NA.t('sakanaworeizoukoniireru'),
            phraseParts: [
              FuriText(text: '魚', furigana: 'さかな'),
              FuriText(text: 'を'),
              FuriText(text: '冷', furigana: 'れい', emphasize: true),
              FuriText(text: '蔵', furigana: '？', emphasize: true),
              FuriText(text: '庫', furigana: 'こ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'れいぞうこ'),
      ]),
  Kanji(
      translation: NA.t('量'),
      kanji: '量',
      onYomi: 'リョウ',
      kunYomi: 'はか(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gohannoryougaooi'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'の'),
              FuriText(text: '量', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'りょう'),
        PhraseAnswer(
            translation: NA.t('nimotsunoomosawohakaru'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'の'),
              FuriText(text: '重', furigana: 'おも'),
              FuriText(text: 'さを'),
              FuriText(text: '量', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'はかる'),
        PhraseAnswer(
            translation: NA.t('tairyounogomigadeta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'たい', emphasize: true),
              FuriText(text: '量', furigana: '？', emphasize: true),
              FuriText(text: 'のごみが'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'たいりょう'),
      ]),
  Kanji(
      translation: NA.t('型'),
      kanji: '型',
      onYomi: 'ケイ',
      kunYomi: 'かた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ketsuekigatahanandesuka'),
            phraseParts: [
              FuriText(text: '血', furigana: 'けつ', emphasize: true),
              FuriText(text: '液', furigana: 'えき', emphasize: true),
              FuriText(text: '型', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '何', furigana: 'なん'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'けつえきがた'),
        PhraseAnswer(
            translation: NA.t('oogataterebiwokatta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '型', furigana: '？', emphasize: true),
              FuriText(text: 'テレビ', furigana: 'TV'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'おおがた'),
        PhraseAnswer(
            translation: NA.t('shingatanokurumagadeta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '型', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'しんがた'),
      ]),
  Kanji(
      translation: NA.t('況'),
      kanji: '況',
      onYomi: 'キョウ',
      kunYomi: 'まし(て)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('imanojoukyouwosetsumeisuru'),
            phraseParts: [
              FuriText(text: '今', furigana: 'いま'),
              FuriText(text: 'の'),
              FuriText(text: '状', furigana: 'じょう', emphasize: true),
              FuriText(text: '況', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'する'),
            ],
            answer: 'じょうきょう'),
        PhraseAnswer(
            translation: NA.t('fukyoudeshigotoganai'),
            phraseParts: [
              FuriText(text: '不', furigana: 'ふ', emphasize: true),
              FuriText(text: '況', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'がない'),
            ],
            answer: 'ふきょう'),
        PhraseAnswer(
            translation: NA.t('yakyuunojikkyouwokiku'),
            phraseParts: [
              FuriText(text: '野球', furigana: 'やきゅう'),
              FuriText(text: 'の'),
              FuriText(text: '実', furigana: 'じっ', emphasize: true),
              FuriText(text: '況', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'じっきょう'),
      ]),
  Kanji(
      translation: NA.t('針'),
      kanji: '針',
      onYomi: 'シン',
      kunYomi: 'はり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('harideyubiwosashita'),
            phraseParts: [
              FuriText(text: '針', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '指', furigana: 'ゆび'),
              FuriText(text: 'を'),
              FuriText(text: '刺', furigana: 'さ'),
              FuriText(text: 'した'),
            ],
            answer: 'はり'),
        PhraseAnswer(
            translation: NA.t('tokeinoharigatomatta'),
            phraseParts: [
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'の'),
              FuriText(text: '針', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まった'),
            ],
            answer: 'はり'),
        PhraseAnswer(
            translation: NA.t('kaishanohoushingakawatta'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: '針', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'わった'),
            ],
            answer: 'ほうしん'),
      ]),
  Kanji(
      translation: NA.t('専'),
      kanji: '専',
      onYomi: 'セン',
      kunYomi: 'もっぱ(ら)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihongogasenmondesu'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'が'),
              FuriText(text: '専', furigana: '？', emphasize: true),
              FuriText(text: '門', furigana: 'もん', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せんもん'),
        PhraseAnswer(
            translation: NA.t('kokohajoseisenyoudesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '女性', furigana: 'じょせい'),
              FuriText(text: '専', furigana: '？', emphasize: true),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'せんよう'),
        PhraseAnswer(
            translation: NA.t('sengyoushufuninaritai'),
            phraseParts: [
              FuriText(text: '専', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '主婦', furigana: 'しゅふ'),
              FuriText(text: 'になりたい'),
            ],
            answer: 'せんぎょう'),
      ]),
  Kanji(
      translation: NA.t('谷'),
      kanji: '谷',
      onYomi: 'コク',
      kunYomi: 'たに, や',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taninikawaganagareteiru'),
            phraseParts: [
              FuriText(text: '谷', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'が'),
              FuriText(text: '流', furigana: 'なが'),
              FuriText(text: 'れている'),
            ],
            answer: 'たに'),
        PhraseAnswer(
            translation: NA.t('shibuyadekaimonowosuru'),
            phraseParts: [
              FuriText(text: '渋', furigana: 'しぶ', emphasize: true),
              FuriText(text: '谷', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'い'),
              FuriText(text: '物', furigana: 'もの'),
              FuriText(text: 'をする'),
            ],
            answer: 'しぶや'),
        PhraseAnswer(
            translation: NA.t('fukaitanisokowomiorosu'),
            phraseParts: [
              FuriText(text: '深', furigana: 'ふか'),
              FuriText(text: 'い'),
              FuriText(text: '谷', furigana: '？', emphasize: true),
              FuriText(text: '底', furigana: 'そこ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見下', furigana: 'みお'),
              FuriText(text: 'ろす'),
            ],
            answer: 'たにそこ'),
      ]),
  Kanji(
      translation: NA.t('史'),
      kanji: '史',
      onYomi: 'シ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nihonnorekishinikuwashii'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '歴', furigana: 'れき', emphasize: true),
              FuriText(text: '史', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '詳', furigana: 'くわ'),
              FuriText(text: 'しい'),
            ],
            answer: 'れきし'),
        PhraseAnswer(
            translation: NA.t('sekaishinojugyougasukida'),
            phraseParts: [
              FuriText(text: '世', furigana: 'せ', emphasize: true),
              FuriText(text: '界', furigana: 'かい', emphasize: true),
              FuriText(text: '史', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '授業', furigana: 'じゅぎょう'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きだ'),
            ],
            answer: 'せかいし'),
        PhraseAnswer(
            translation: NA.t('shijousaikounokirokuda'),
            phraseParts: [
              FuriText(text: '史', furigana: '？', emphasize: true),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: '最高', furigana: 'さいこう'),
              FuriText(text: 'の'),
              FuriText(text: '記録', furigana: 'きろく'),
              FuriText(text: 'だ'),
            ],
            answer: 'しじょう'),
      ]),
  Kanji(
      translation: NA.t('階'),
      kanji: '階',
      onYomi: 'カイ',
      kunYomi: 'きざはし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('erebeetaadegokainiiku'),
            phraseParts: [
              FuriText(text: 'エレベーター', furigana: 'elevator'),
              FuriText(text: 'で'),
              FuriText(text: '五', furigana: 'ご', emphasize: true),
              FuriText(text: '階', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'ごかい'),
        PhraseAnswer(
            translation: NA.t('kaidandekoronda'),
            phraseParts: [
              FuriText(text: '階', furigana: '？', emphasize: true),
              FuriText(text: '段', furigana: 'だん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '転', furigana: 'ころ'),
              FuriText(text: 'んだ'),
            ],
            answer: 'かいだん'),
        PhraseAnswer(
            translation: NA.t('chuushajouhachikaichikaidesu'),
            phraseParts: [
              FuriText(text: '駐車場', furigana: 'ちゅうしゃじょう'),
              FuriText(text: 'は'),
              FuriText(text: '地', furigana: 'ち', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '階', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ちかいちかい'),
      ]),
  Kanji(
      translation: NA.t('管'),
      kanji: '管',
      onYomi: 'カン',
      kunYomi: 'くだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('suidoukangakowareta'),
            phraseParts: [
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: '管', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '壊', furigana: 'こわ'),
              FuriText(text: 'れた'),
            ],
            answer: 'すいどうかん'),
        PhraseAnswer(
            translation: NA.t('pasuwaadowokanrisuru'),
            phraseParts: [
              FuriText(text: 'パスワード', furigana: 'password'),
              FuriText(text: 'を'),
              FuriText(text: '管', furigana: '？', emphasize: true),
              FuriText(text: '理', furigana: 'り', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かんり'),
        PhraseAnswer(
            translation: NA.t('kudanimizuwotoosu'),
            phraseParts: [
              FuriText(text: '管', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'す'),
            ],
            answer: 'くだ'),
      ]),
  Kanji(
      translation: NA.t('兵'),
      kanji: '兵',
      onYomi: 'ヘイ, ヒョウ',
      kunYomi: 'つわもの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heishigakoushinsuru'),
            phraseParts: [
              FuriText(text: '兵', furigana: '？', emphasize: true),
              FuriText(text: '士', furigana: 'し', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '行進', furigana: 'こうしん'),
              FuriText(text: 'する'),
            ],
            answer: 'へいし'),
        PhraseAnswer(
            translation: NA.t('heitaisannoningyou'),
            phraseParts: [
              FuriText(text: '兵', furigana: '？', emphasize: true),
              FuriText(text: '隊', furigana: 'たい', emphasize: true),
              FuriText(text: 'さんの'),
              FuriText(text: '人形', furigana: 'にんぎょう'),
            ],
            answer: 'へいたい'),
        PhraseAnswer(
            translation: NA.t('hyougokennihikkoshita'),
            phraseParts: [
              FuriText(text: '兵', furigana: '？', emphasize: true),
              FuriText(text: '庫', furigana: 'ご', emphasize: true),
              FuriText(text: '県', furigana: 'けん'),
              FuriText(text: 'に'),
              FuriText(text: '引', furigana: 'ひ'),
              FuriText(text: 'っ'),
              FuriText(text: '越', furigana: 'こ'),
              FuriText(text: 'した'),
            ],
            answer: 'ひょうご'),
      ]),
  Kanji(
      translation: NA.t('接'),
      kanji: '接',
      onYomi: 'セツ',
      kunYomi: 'つ(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaishanomensetsuwoukeru'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: '接', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'めんせつ'),
        PhraseAnswer(
            translation: NA.t('sekkyakunoshigotowoshiteiru'),
            phraseParts: [
              FuriText(text: '接', furigana: '？', emphasize: true),
              FuriText(text: '客', furigana: 'きゃく', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'をしている'),
            ],
            answer: 'せっきゃく'),
        PhraseAnswer(
            translation: NA.t('taifuugasekkinshiteiru'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'が'),
              FuriText(text: '接', furigana: '？', emphasize: true),
              FuriText(text: '近', furigana: 'きん', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'せっきん'),
      ]),
  Kanji(
      translation: NA.t('細'),
      kanji: '細',
      onYomi: 'サイ',
      kunYomi: 'ほそ(い), こま(かい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hosoimichiwotooru'),
            phraseParts: [
              FuriText(text: '細', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'る'),
            ],
            answer: 'ほそい'),
        PhraseAnswer(
            translation: NA.t('yasaiwokomakakukiru'),
            phraseParts: [
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'を'),
              FuriText(text: '細', furigana: '？', emphasize: true),
              FuriText(text: 'かく', emphasize: true),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'こまかく'),
        PhraseAnswer(
            translation: NA.t('shousaihakochira'),
            phraseParts: [
              FuriText(text: '詳', furigana: 'しょう', emphasize: true),
              FuriText(text: '細', furigana: '？', emphasize: true),
              FuriText(text: 'はこちら'),
            ],
            answer: 'しょうさい'),
      ]),
  Kanji(
      translation: NA.t('効'),
      kanji: '効',
      onYomi: 'コウ',
      kunYomi: 'き(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokusurihayokukiku'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'はよく'),
              FuriText(text: '効', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'きく'),
        PhraseAnswer(
            translation: NA.t('renshuunokoukagadeta'),
            phraseParts: [
              FuriText(text: '練習', furigana: 'れんしゅう'),
              FuriText(text: 'の'),
              FuriText(text: '効', furigana: '？', emphasize: true),
              FuriText(text: '果', furigana: 'か', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'こうか'),
        PhraseAnswer(
            translation: NA.t('kippunoyuukoukikanwomiru'),
            phraseParts: [
              FuriText(text: '切符', furigana: 'きっぷ'),
              FuriText(text: 'の'),
              FuriText(text: '有', furigana: 'ゆう', emphasize: true),
              FuriText(text: '効', furigana: '？', emphasize: true),
              FuriText(text: '期間', furigana: 'きかん'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'ゆうこう'),
      ]),
  Kanji(
      translation: NA.t('丸'),
      kanji: '丸',
      onYomi: 'ガン',
      kunYomi: 'まる, まる(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tadashiikotaenimaruwotsukeru'),
            phraseParts: [
              FuriText(text: '正', furigana: 'ただ'),
              FuriText(text: 'しい'),
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えに'),
              FuriText(text: '丸', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'まる'),
        PhraseAnswer(
            translation: NA.t('chikyuuhamarui'),
            phraseParts: [
              FuriText(text: '地球', furigana: 'ちきゅう'),
              FuriText(text: 'は'),
              FuriText(text: '丸', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'まるい'),
        PhraseAnswer(
            translation: NA.t('dangannoyounihayai'),
            phraseParts: [
              FuriText(text: '弾', furigana: 'だん', emphasize: true),
              FuriText(text: '丸', furigana: '？', emphasize: true),
              FuriText(text: 'のように'),
              FuriText(text: '速', furigana: 'はや'),
              FuriText(text: 'い'),
            ],
            answer: 'だんがん'),
      ]),
  Kanji(
      translation: NA.t('湾'),
      kanji: '湾',
      onYomi: 'ワン',
      kunYomi: 'いりえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('toukyouwandetsuriwosuru'),
            phraseParts: [
              FuriText(text: '東', furigana: 'とう', emphasize: true),
              FuriText(text: '京', furigana: 'きょう', emphasize: true),
              FuriText(text: '湾', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '釣', furigana: 'つ'),
              FuriText(text: 'りをする'),
            ],
            answer: 'とうきょうわん'),
        PhraseAnswer(
            translation: NA.t('taiwannoochahaoishii'),
            phraseParts: [
              FuriText(text: '台', furigana: 'たい', emphasize: true),
              FuriText(text: '湾', furigana: '？', emphasize: true),
              FuriText(text: 'のお'),
              FuriText(text: '茶', furigana: 'ちゃ'),
              FuriText(text: 'はおいしい'),
            ],
            answer: 'たいわん'),
        PhraseAnswer(
            translation: NA.t('funegawannainihairu'),
            phraseParts: [
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '湾', furigana: '？', emphasize: true),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'わんない'),
      ]),
  Kanji(
      translation: NA.t('録'),
      kanji: '録',
      onYomi: 'ロク',
      kunYomi: 'と(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bangumiworokugasuru'),
            phraseParts: [
              FuriText(text: '番組', furigana: 'ばんぐみ'),
              FuriText(text: 'を'),
              FuriText(text: '録', furigana: '？', emphasize: true),
              FuriText(text: '画', furigana: 'が', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ろくが'),
        PhraseAnswer(
            translation: NA.t('koeworokuonsuru'),
            phraseParts: [
              FuriText(text: '声', furigana: 'こえ'),
              FuriText(text: 'を'),
              FuriText(text: '録', furigana: '？', emphasize: true),
              FuriText(text: '音', furigana: 'おん', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ろくおん'),
        PhraseAnswer(
            translation: NA.t('sekaikirokuwodashita'),
            phraseParts: [
              FuriText(text: '世界', furigana: 'せかい'),
              FuriText(text: '記', furigana: 'き', emphasize: true),
              FuriText(text: '録', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'した'),
            ],
            answer: 'きろく'),
      ]),
  Kanji(
      translation: NA.t('省'),
      kanji: '省',
      onYomi: 'セイ, ショウ',
      kunYomi: 'かえり(みる), はぶ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('setsumeiwohabuku'),
            phraseParts: [
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'を'),
              FuriText(text: '省', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'はぶく'),
        PhraseAnswer(
            translation: NA.t('jibunnokoudouwohanseisuru'),
            phraseParts: [
              FuriText(text: '自分', furigana: 'じぶん'),
              FuriText(text: 'の'),
              FuriText(text: '行動', furigana: 'こうどう'),
              FuriText(text: 'を'),
              FuriText(text: '反', furigana: 'はん', emphasize: true),
              FuriText(text: '省', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'はんせい'),
        PhraseAnswer(
            translation: NA.t('kiseidemichigakomu'),
            phraseParts: [
              FuriText(text: '帰', furigana: 'き', emphasize: true),
              FuriText(text: '省', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'が'),
              FuriText(text: '混', furigana: 'こ'),
              FuriText(text: 'む'),
            ],
            answer: 'きせい'),
      ]),
  Kanji(
      translation: NA.t('旧'),
      kanji: '旧',
      onYomi: 'キュウ',
      kunYomi: 'ふる(い), もと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyuuyuutosaikaishita'),
            phraseParts: [
              FuriText(text: '旧', furigana: '？', emphasize: true),
              FuriText(text: '友', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '再会', furigana: 'さいかい'),
              FuriText(text: 'した'),
            ],
            answer: 'きゅうゆう'),
        PhraseAnswer(
            translation: NA.t('denshagafukkyuushita'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '復', furigana: 'ふっ', emphasize: true),
              FuriText(text: '旧', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ふっきゅう'),
        PhraseAnswer(
            translation: NA.t('kyuuseihayamadadesu'),
            phraseParts: [
              FuriText(text: '旧', furigana: '？', emphasize: true),
              FuriText(text: '姓', furigana: 'せい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '山田', furigana: 'やまだ'),
              FuriText(text: 'です'),
            ],
            answer: 'きゅうせい'),
      ]),
  Kanji(
      translation: NA.t('橋'),
      kanji: '橋',
      onYomi: 'キョウ',
      kunYomi: 'はし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kawanihashigakakatteiru'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'に'),
              FuriText(text: '橋', furigana: '？', emphasize: true),
              FuriText(text: 'がかかっている'),
            ],
            answer: 'はし'),
        PhraseAnswer(
            translation: NA.t('hodoukyouwowataru'),
            phraseParts: [
              FuriText(text: '歩', furigana: 'ほ', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: '橋', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'る'),
            ],
            answer: 'ほどうきょう'),
        PhraseAnswer(
            translation: NA.t('nihonbashiwoaruku'),
            phraseParts: [
              FuriText(text: '日', furigana: 'に', emphasize: true),
              FuriText(text: '本', furigana: 'ほん', emphasize: true),
              FuriText(text: '橋', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'にほんばし'),
      ]),
  Kanji(
      translation: NA.t('岸'),
      kanji: '岸',
      onYomi: 'ガン',
      kunYomi: 'きし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('funegakishinitsuita'),
            phraseParts: [
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '岸', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '着', furigana: 'つ'),
              FuriText(text: 'いた'),
            ],
            answer: 'きし'),
        PhraseAnswer(
            translation: NA.t('kaigandegomiwohirou'),
            phraseParts: [
              FuriText(text: '海', furigana: 'かい', emphasize: true),
              FuriText(text: '岸', furigana: '？', emphasize: true),
              FuriText(text: 'でごみを'),
              FuriText(text: '拾', furigana: 'ひろ'),
              FuriText(text: 'う'),
            ],
            answer: 'かいがん'),
        PhraseAnswer(
            translation: NA.t('kawanotaiganniwataru'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'の'),
              FuriText(text: '対', furigana: 'たい', emphasize: true),
              FuriText(text: '岸', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'る'),
            ],
            answer: 'たいがん'),
      ]),
  Kanji(
      translation: NA.t('周'),
      kanji: '周',
      onYomi: 'シュウ',
      kunYomi: 'まわ(り)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ikenomawariwohashiru'),
            phraseParts: [
              FuriText(text: '池', furigana: 'いけ'),
              FuriText(text: 'の'),
              FuriText(text: '周', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '走', furigana: 'はし'),
              FuriText(text: 'る'),
            ],
            answer: 'まわり'),
        PhraseAnswer(
            translation: NA.t('sekaiichishuugayumedesu'),
            phraseParts: [
              FuriText(text: '世界', furigana: 'せかい'),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '周', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '夢', furigana: 'ゆめ'),
              FuriText(text: 'です'),
            ],
            answer: 'いちしゅう'),
        PhraseAnswer(
            translation: NA.t('shuuinohitonikiku'),
            phraseParts: [
              FuriText(text: '周', furigana: '？', emphasize: true),
              FuriText(text: '囲', furigana: 'い', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'しゅうい'),
      ]),
  Kanji(
      translation: NA.t('材'),
      kanji: '材',
      onYomi: 'ザイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ryourinozairyouwokau'),
            phraseParts: [
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'の'),
              FuriText(text: '材', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ざいりょう'),
        PhraseAnswer(
            translation: NA.t('shinbunnoshuzaiwoukeru'),
            phraseParts: [
              FuriText(text: '新聞', furigana: 'しんぶん'),
              FuriText(text: 'の'),
              FuriText(text: '取', furigana: 'しゅ', emphasize: true),
              FuriText(text: '材', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'しゅざい'),
        PhraseAnswer(
            translation: NA.t('konofukuhasozaigaii'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'は'),
              FuriText(text: '素', furigana: 'そ', emphasize: true),
              FuriText(text: '材', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'そざい'),
      ]),
  Kanji(
      translation: NA.t('戸'),
      kanji: '戸',
      onYomi: 'コ',
      kunYomi: 'と',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('towoaketekudasai'),
            phraseParts: [
              FuriText(text: '戸', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'けてください'),
            ],
            answer: 'と'),
        PhraseAnswer(
            translation: NA.t('idonomizuwonomu'),
            phraseParts: [
              FuriText(text: '井', furigana: 'い', emphasize: true),
              FuriText(text: '戸', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'いど'),
        PhraseAnswer(
            translation: NA.t('tojimariwokakuninsuru'),
            phraseParts: [
              FuriText(text: '戸', furigana: '？', emphasize: true),
              FuriText(text: '締', furigana: 'じ', emphasize: true),
              FuriText(text: 'まり', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '確認', furigana: 'かくにん'),
              FuriText(text: 'する'),
            ],
            answer: 'とじまり'),
      ]),
  Kanji(
      translation: NA.t('央'),
      kanji: '央',
      onYomi: 'オウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('machinochuuounikouengaaru'),
            phraseParts: [
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '央', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'がある'),
            ],
            answer: 'ちゅうおう'),
        PhraseAnswer(
            translation: NA.t('chuuousenninorikaeru'),
            phraseParts: [
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '央', furigana: '？', emphasize: true),
              FuriText(text: '線', furigana: 'せん'),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'り'),
              FuriText(text: '換', furigana: 'か'),
              FuriText(text: 'える'),
            ],
            answer: 'ちゅうおう'),
        PhraseAnswer(
            translation: NA.t('chuuouguchideaimashou'),
            phraseParts: [
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '央', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'ぐち'),
              FuriText(text: 'で'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'いましょう'),
            ],
            answer: 'ちゅうおう'),
      ]),
  Kanji(
      translation: NA.t('券'),
      kanji: '券',
      onYomi: 'ケン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shokkenwokattekudasai'),
            phraseParts: [
              FuriText(text: '食', furigana: 'しょっ', emphasize: true),
              FuriText(text: '券', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'ってください'),
            ],
            answer: 'しょっけん'),
        PhraseAnswer(
            translation: NA.t('nyuujoukenhaikuradesuka'),
            phraseParts: [
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: '場', furigana: 'じょう', emphasize: true),
              FuriText(text: '券', furigana: '？', emphasize: true),
              FuriText(text: 'はいくらですか？'),
            ],
            answer: 'にゅうじょうけん'),
        PhraseAnswer(
            translation: NA.t('teikikenwonakushita'),
            phraseParts: [
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: '期', furigana: 'き', emphasize: true),
              FuriText(text: '券', furigana: '？', emphasize: true),
              FuriText(text: 'をなくした'),
            ],
            answer: 'ていきけん'),
      ]),
  Kanji(
      translation: NA.t('編'),
      kanji: '編',
      onYomi: 'ヘン',
      kunYomi: 'あ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('seetaawoamu'),
            phraseParts: [
              FuriText(text: 'セーター', furigana: 'sweater'),
              FuriText(text: 'を'),
              FuriText(text: '編', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'あむ'),
        PhraseAnswer(
            translation: NA.t('dougawohenshuusuru'),
            phraseParts: [
              FuriText(text: '動画', furigana: 'どうが'),
              FuriText(text: 'を'),
              FuriText(text: '編', furigana: '？', emphasize: true),
              FuriText(text: '集', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'へんしゅう'),
        PhraseAnswer(
            translation: NA.t('amimonogashumidesu'),
            phraseParts: [
              FuriText(text: '編', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '趣味', furigana: 'しゅみ'),
              FuriText(text: 'です'),
            ],
            answer: 'あみもの'),
      ]),
  Kanji(
      translation: NA.t('捜'),
      kanji: '捜',
      onYomi: 'ソウ',
      kunYomi: 'さが(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukuefumeinoinuwosagasu'),
            phraseParts: [
              FuriText(text: '行方不明', furigana: 'ゆくえふめい'),
              FuriText(text: 'の'),
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'を'),
              FuriText(text: '捜', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'さがす'),
        PhraseAnswer(
            translation: NA.t('keisatsugasousawohajimeta'),
            phraseParts: [
              FuriText(text: '警察', furigana: 'けいさつ'),
              FuriText(text: 'が'),
              FuriText(text: '捜', furigana: '？', emphasize: true),
              FuriText(text: '査', furigana: 'さ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'めた'),
            ],
            answer: 'そうさ'),
        PhraseAnswer(
            translation: NA.t('yamadesousakugatsuzuku'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'で'),
              FuriText(text: '捜', furigana: '？', emphasize: true),
              FuriText(text: '索', furigana: 'さく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'く'),
            ],
            answer: 'そうさく'),
      ]),
  Kanji(
      translation: NA.t('竹'),
      kanji: '竹',
      onYomi: 'チク',
      kunYomi: 'たけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('takedekagowotsukuru'),
            phraseParts: [
              FuriText(text: '竹', furigana: '？', emphasize: true),
              FuriText(text: 'でかごを'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'たけ'),
        PhraseAnswer(
            translation: NA.t('takenokogohanwotaberu'),
            phraseParts: [
              FuriText(text: '竹', furigana: '？', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '子', furigana: 'こ', emphasize: true),
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'たけのこ'),
        PhraseAnswer(
            translation: NA.t('chikurinnonakawoaruku'),
            phraseParts: [
              FuriText(text: '竹', furigana: '？', emphasize: true),
              FuriText(text: '林', furigana: 'りん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'ちくりん'),
      ]),
  Kanji(
      translation: NA.t('超'),
      kanji: '超',
      onYomi: 'チョウ',
      kunYomi: 'こ(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kiongasanjuudowokoeta'),
            phraseParts: [
              FuriText(text: '気温', furigana: 'きおん'),
              FuriText(text: 'が'),
              FuriText(text: '三十度', furigana: 'さんじゅうど'),
              FuriText(text: 'を'),
              FuriText(text: '超', furigana: '？', emphasize: true),
              FuriText(text: 'えた', emphasize: true),
            ],
            answer: 'こえた'),
        PhraseAnswer(
            translation: NA.t('yosanwochoukashita'),
            phraseParts: [
              FuriText(text: '予算', furigana: 'よさん'),
              FuriText(text: 'を'),
              FuriText(text: '超', furigana: '？', emphasize: true),
              FuriText(text: '過', furigana: 'か', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ちょうか'),
        PhraseAnswer(
            translation: NA.t('chikettohachouninkida'),
            phraseParts: [
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'は'),
              FuriText(text: '超', furigana: '？', emphasize: true),
              FuriText(text: '人気', furigana: 'にんき'),
              FuriText(text: 'だ'),
            ],
            answer: 'ちょう'),
      ]),
  Kanji(
      translation: NA.t('並'),
      kanji: '並',
      onYomi: 'ヘイ',
      kunYomi: 'な(み), なみ, なら(べる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('retsuninarabu'),
            phraseParts: [
              FuriText(text: '列', furigana: 'れつ'),
              FuriText(text: 'に'),
              FuriText(text: '並', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'ならぶ'),
        PhraseAnswer(
            translation: NA.t('tsukuewonaraberu'),
            phraseParts: [
              FuriText(text: '机', furigana: 'つくえ'),
              FuriText(text: 'を'),
              FuriText(text: '並', furigana: '？', emphasize: true),
              FuriText(text: 'べる', emphasize: true),
            ],
            answer: 'ならべる'),
        PhraseAnswer(
            translation: NA.t('namikimichiwoaruku'),
            phraseParts: [
              FuriText(text: '並', furigana: '？', emphasize: true),
              FuriText(text: '木', furigana: 'き', emphasize: true),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'なみき'),
      ]),
  Kanji(
      translation: NA.t('療'),
      kanji: '療',
      onYomi: 'リョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanochiryougaowatta'),
            phraseParts: [
              FuriText(text: '歯', furigana: 'は'),
              FuriText(text: 'の'),
              FuriText(text: '治', furigana: 'ち', emphasize: true),
              FuriText(text: '療', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わった'),
            ],
            answer: 'ちりょう'),
        PhraseAnswer(
            translation: NA.t('iryouhigatakai'),
            phraseParts: [
              FuriText(text: '医', furigana: 'い', emphasize: true),
              FuriText(text: '療', furigana: '？', emphasize: true),
              FuriText(text: '費', furigana: 'ひ'),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'いりょう'),
        PhraseAnswer(
            translation: NA.t('iederyouyousuru'),
            phraseParts: [
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'で'),
              FuriText(text: '療', furigana: '？', emphasize: true),
              FuriText(text: '養', furigana: 'よう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'りょうよう'),
      ]),
  Kanji(
      translation: NA.t('採'),
      kanji: '採',
      onYomi: 'サイ',
      kunYomi: 'と(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiishainwosaiyousuru'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '社員', furigana: 'しゃいん'),
              FuriText(text: 'を'),
              FuriText(text: '採', furigana: '？', emphasize: true),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さいよう'),
        PhraseAnswer(
            translation: NA.t('yamadekinokowotoru'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'できのこを'),
              FuriText(text: '採', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'とる'),
        PhraseAnswer(
            translation: NA.t('byouindesaiketsuwoshita'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'で'),
              FuriText(text: '採', furigana: '？', emphasize: true),
              FuriText(text: '血', furigana: 'けつ', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'さいけつ'),
      ]),
  Kanji(
      translation: NA.t('森'),
      kanji: '森',
      onYomi: 'シン',
      kunYomi: 'もり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('morinonakawoaruku'),
            phraseParts: [
              FuriText(text: '森', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'もり'),
        PhraseAnswer(
            translation: NA.t('shinrinwomamoru'),
            phraseParts: [
              FuriText(text: '森', furigana: '？', emphasize: true),
              FuriText(text: '林', furigana: 'りん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'しんりん'),
        PhraseAnswer(
            translation: NA.t('aomorinoringohaamai'),
            phraseParts: [
              FuriText(text: '青', furigana: 'あお', emphasize: true),
              FuriText(text: '森', furigana: '？', emphasize: true),
              FuriText(text: 'のりんごは'),
              FuriText(text: '甘', furigana: 'あま'),
              FuriText(text: 'い'),
            ],
            answer: 'あおもり'),
      ]),
  Kanji(
      translation: NA.t('競'),
      kanji: '競',
      onYomi: 'キョウ, ケイ',
      kunYomi: 'きそ(う), せ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyousounikatsu'),
            phraseParts: [
              FuriText(text: '競', furigana: '？', emphasize: true),
              FuriText(text: '争', furigana: 'そう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '勝', furigana: 'か'),
              FuriText(text: 'つ'),
            ],
            answer: 'きょうそう'),
        PhraseAnswer(
            translation: NA.t('kyougijoudeshiaiwomiru'),
            phraseParts: [
              FuriText(text: '競', furigana: '？', emphasize: true),
              FuriText(text: '技', furigana: 'ぎ', emphasize: true),
              FuriText(text: '場', furigana: 'じょう'),
              FuriText(text: 'で'),
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'きょうぎ'),
        PhraseAnswer(
            translation: NA.t('futarihahayasawokisou'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'は'),
              FuriText(text: '速', furigana: 'はや'),
              FuriText(text: 'さを'),
              FuriText(text: '競', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'きそう'),
      ]),
  Kanji(
      translation: NA.t('介'),
      kanji: '介',
      onYomi: 'カイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachiwoshoukaishimasu'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'を'),
              FuriText(text: '紹', furigana: 'しょう', emphasize: true),
              FuriText(text: '介', furigana: '？', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'しょうかい'),
        PhraseAnswer(
            translation: NA.t('sobonokaigowosuru'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'の'),
              FuriText(text: '介', furigana: '？', emphasize: true),
              FuriText(text: '護', furigana: 'ご', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'かいご'),
        PhraseAnswer(
            translation: NA.t('keisatsugakainyuushita'),
            phraseParts: [
              FuriText(text: '警察', furigana: 'けいさつ'),
              FuriText(text: 'が'),
              FuriText(text: '介', furigana: '？', emphasize: true),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かいにゅう'),
      ]),
  Kanji(
      translation: NA.t('根'),
      kanji: '根',
      onYomi: 'コン',
      kunYomi: 'ね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kinonenitsumazuita'),
            phraseParts: [
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'の'),
              FuriText(text: '根', furigana: '？', emphasize: true),
              FuriText(text: 'につまずいた'),
            ],
            answer: 'ね'),
        PhraseAnswer(
            translation: NA.t('yaneniyukigatsumoru'),
            phraseParts: [
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: '根', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'が'),
              FuriText(text: '積', furigana: 'つ'),
              FuriText(text: 'もる'),
            ],
            answer: 'やね'),
        PhraseAnswer(
            translation: NA.t('daikonwoniru'),
            phraseParts: [
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '根', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '煮', furigana: 'に'),
              FuriText(text: 'る'),
            ],
            answer: 'だいこん'),
      ]),
  Kanji(
      translation: NA.t('販'),
      kanji: '販',
      onYomi: 'ハン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chikettowohanbaisuru'),
            phraseParts: [
              FuriText(text: 'チケット', furigana: 'ticket'),
              FuriText(text: 'を'),
              FuriText(text: '販', furigana: '？', emphasize: true),
              FuriText(text: '売', furigana: 'ばい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'はんばい'),
        PhraseAnswer(
            translation: NA.t('shihannokusuriwonomu'),
            phraseParts: [
              FuriText(text: '市', furigana: 'し', emphasize: true),
              FuriText(text: '販', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'しはん'),
        PhraseAnswer(
            translation: NA.t('tsuuhandekutsuwokatta'),
            phraseParts: [
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '販', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'つうはん'),
      ]),
  Kanji(
      translation: NA.t('歴'),
      kanji: '歴',
      onYomi: 'レキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoutoharekishinoarumachidesu'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: 'は'),
              FuriText(text: '歴', furigana: '？', emphasize: true),
              FuriText(text: '史', furigana: 'し', emphasize: true),
              FuriText(text: 'のある'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'です'),
            ],
            answer: 'れきし'),
        PhraseAnswer(
            translation: NA.t('rirekishowokaku'),
            phraseParts: [
              FuriText(text: '履', furigana: 'り', emphasize: true),
              FuriText(text: '歴', furigana: '？', emphasize: true),
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'りれきしょ'),
        PhraseAnswer(
            translation: NA.t('kensakurirekiwokesu'),
            phraseParts: [
              FuriText(text: '検索', furigana: 'けんさく'),
              FuriText(text: '履', furigana: 'り', emphasize: true),
              FuriText(text: '歴', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '消', furigana: 'け'),
              FuriText(text: 'す'),
            ],
            answer: 'りれき'),
      ]),
  Kanji(
      translation: NA.t('将'),
      kanji: '将',
      onYomi: 'ショウ',
      kunYomi: 'まさ(に), はた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shouraihaishaninaritai'),
            phraseParts: [
              FuriText(text: '将', furigana: '？', emphasize: true),
              FuriText(text: '来', furigana: 'らい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '医者', furigana: 'いしゃ'),
              FuriText(text: 'になりたい'),
            ],
            answer: 'しょうらい'),
        PhraseAnswer(
            translation: NA.t('sofutoshougiwosuru'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'と'),
              FuriText(text: '将', furigana: '？', emphasize: true),
              FuriText(text: '棋', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'しょうぎ'),
        PhraseAnswer(
            translation: NA.t('chiimunoshushounierabareta'),
            phraseParts: [
              FuriText(text: 'チーム', furigana: 'team'),
              FuriText(text: 'の'),
              FuriText(text: '主', furigana: 'しゅ', emphasize: true),
              FuriText(text: '将', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ばれた'),
            ],
            answer: 'しゅしょう'),
      ]),
  Kanji(
      translation: NA.t('幅'),
      kanji: '幅',
      onYomi: 'フク',
      kunYomi: 'はば',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('michinohabagasemai'),
            phraseParts: [
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'の'),
              FuriText(text: '幅', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '狭', furigana: 'せま'),
              FuriText(text: 'い'),
            ],
            answer: 'はば'),
        PhraseAnswer(
            translation: NA.t('oohabanineagarishita'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '幅', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '値上', furigana: 'ねあ'),
              FuriText(text: 'がりした'),
            ],
            answer: 'おおはば'),
        PhraseAnswer(
            translation: NA.t('tsukuenoyokohabawohakaru'),
            phraseParts: [
              FuriText(text: '机', furigana: 'つくえ'),
              FuriText(text: 'の'),
              FuriText(text: '横', furigana: 'よこ', emphasize: true),
              FuriText(text: '幅', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '測', furigana: 'はか'),
              FuriText(text: 'る'),
            ],
            answer: 'よこはば'),
      ]),
  Kanji(
      translation: NA.t('般'),
      kanji: '般',
      onYomi: 'ハン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ippannohitomoiremasu'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '般', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'も'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れます'),
            ],
            answer: 'いっぱん'),
        PhraseAnswer(
            translation: NA.t('nikuryourizenpangasukidesu'),
            phraseParts: [
              FuriText(text: '肉料理', furigana: 'にくりょうり'),
              FuriText(text: '全', furigana: 'ぜん', emphasize: true),
              FuriText(text: '般', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'ぜんぱん'),
        PhraseAnswer(
            translation: NA.t('sorehaippantekinakangaedesu'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '般', furigana: '？', emphasize: true),
              FuriText(text: '的', furigana: 'てき', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'えです'),
            ],
            answer: 'いっぱんてき'),
      ]),
  Kanji(
      translation: NA.t('貿'),
      kanji: '貿',
      onYomi: 'ボウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bouekinoshigotogashitai'),
            phraseParts: [
              FuriText(text: '貿', furigana: '？', emphasize: true),
              FuriText(text: '易', furigana: 'えき', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'がしたい'),
            ],
            answer: 'ぼうえき'),
        PhraseAnswer(
            translation: NA.t('nihontobouekisuru'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'と'),
              FuriText(text: '貿', furigana: '？', emphasize: true),
              FuriText(text: '易', furigana: 'えき', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ぼうえき'),
        PhraseAnswer(
            translation: NA.t('bouekikaishanihaitta'),
            phraseParts: [
              FuriText(text: '貿', furigana: '？', emphasize: true),
              FuriText(text: '易', furigana: 'えき', emphasize: true),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'ぼうえき'),
      ]),
  Kanji(
      translation: NA.t('講'),
      kanji: '講',
      onYomi: 'コウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daigakunokouginideru'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'の'),
              FuriText(text: '講', furigana: '？', emphasize: true),
              FuriText(text: '義', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'る'),
            ],
            answer: 'こうぎ'),
        PhraseAnswer(
            translation: NA.t('eigonokoushiwoshiteiru'),
            phraseParts: [
              FuriText(text: '英語', furigana: 'えいご'),
              FuriText(text: 'の'),
              FuriText(text: '講', furigana: '？', emphasize: true),
              FuriText(text: '師', furigana: 'し', emphasize: true),
              FuriText(text: 'をしている'),
            ],
            answer: 'こうし'),
        PhraseAnswer(
            translation: NA.t('natsunokoushuuwoukeru'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'の'),
              FuriText(text: '講', furigana: '？', emphasize: true),
              FuriText(text: '習', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'こうしゅう'),
      ]),
  Kanji(
      translation: NA.t('林'),
      kanji: '林',
      onYomi: 'リン',
      kunYomi: 'はやし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hayashinonakaniiegaaru'),
            phraseParts: [
              FuriText(text: '林', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
              FuriText(text: 'に'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'がある'),
            ],
            answer: 'はやし'),
        PhraseAnswer(
            translation: NA.t('ringyounoshigotowosuru'),
            phraseParts: [
              FuriText(text: '林', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'をする'),
            ],
            answer: 'りんぎょう'),
        PhraseAnswer(
            translation: NA.t('sanringamoeta'),
            phraseParts: [
              FuriText(text: '山', furigana: 'さん', emphasize: true),
              FuriText(text: '林', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '燃', furigana: 'も'),
              FuriText(text: 'えた'),
            ],
            answer: 'さんりん'),
      ]),
  Kanji(
      translation: NA.t('装'),
      kanji: '装',
      onYomi: 'ソウ, ショウ',
      kunYomi: 'よそお(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fukusouhajiyuudesu'),
            phraseParts: [
              FuriText(text: '服', furigana: 'ふく', emphasize: true),
              FuriText(text: '装', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '自由', furigana: 'じゆう'),
              FuriText(text: 'です'),
            ],
            answer: 'ふくそう'),
        PhraseAnswer(
            translation: NA.t('misenonaisougakawatta'),
            phraseParts: [
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'の'),
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: '装', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'わった'),
            ],
            answer: 'ないそう'),
        PhraseAnswer(
            translation: NA.t('purezentowohousousuru'),
            phraseParts: [
              FuriText(text: 'プレゼント', furigana: 'present'),
              FuriText(text: 'を'),
              FuriText(text: '包', furigana: 'ほう', emphasize: true),
              FuriText(text: '装', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ほうそう'),
      ]),
  Kanji(
      translation: NA.t('諸'),
      kanji: '諸',
      onYomi: 'ショ',
      kunYomi: 'もろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ajiashokokuwotabisuru'),
            phraseParts: [
              FuriText(text: 'アジア', furigana: 'Asia'),
              FuriText(text: '諸', furigana: '？', emphasize: true),
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '旅', furigana: 'たび'),
              FuriText(text: 'する'),
            ],
            answer: 'しょこく'),
        PhraseAnswer(
            translation: NA.t('shojijoudechuushininatta'),
            phraseParts: [
              FuriText(text: '諸', furigana: '？', emphasize: true),
              FuriText(text: '事', furigana: 'じ', emphasize: true),
              FuriText(text: '情', furigana: 'じょう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '中止', furigana: 'ちゅうし'),
              FuriText(text: 'になった'),
            ],
            answer: 'しょじじょう'),
        PhraseAnswer(
            translation: NA.t('shotouwomegurutabinideru'),
            phraseParts: [
              FuriText(text: '諸', furigana: '？', emphasize: true),
              FuriText(text: '島', furigana: 'とう', emphasize: true),
              FuriText(text: 'をめぐる'),
              FuriText(text: '旅', furigana: 'たび'),
              FuriText(text: 'に'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'る'),
            ],
            answer: 'しょとう'),
      ]),
  Kanji(
      translation: NA.t('劇'),
      kanji: '劇',
      onYomi: 'ゲキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gakkoudegekiwosuru'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'で'),
              FuriText(text: '劇', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'げき'),
        PhraseAnswer(
            translation: NA.t('gekijoudemachiawaseru'),
            phraseParts: [
              FuriText(text: '劇', furigana: '？', emphasize: true),
              FuriText(text: '場', furigana: 'じょう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'ち'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'わせる'),
            ],
            answer: 'げきじょう'),
        PhraseAnswer(
            translation: NA.t('engekibunihairu'),
            phraseParts: [
              FuriText(text: '演', furigana: 'えん', emphasize: true),
              FuriText(text: '劇', furigana: '？', emphasize: true),
              FuriText(text: '部', furigana: 'ぶ'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'えんげき'),
      ]),
  Kanji(
      translation: NA.t('河'),
      kanji: '河',
      onYomi: 'カ',
      kunYomi: 'かわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kasenshikidebaabekyuuwosuru'),
            phraseParts: [
              FuriText(text: '河', furigana: '？', emphasize: true),
              FuriText(text: '川', furigana: 'せん', emphasize: true),
              FuriText(text: '敷', furigana: 'しき'),
              FuriText(text: 'で'),
              FuriText(text: 'バーベキュー', furigana: 'barbecue'),
              FuriText(text: 'をする'),
            ],
            answer: 'かせん'),
        PhraseAnswer(
            translation: NA.t('ungawofunedesusumu'),
            phraseParts: [
              FuriText(text: '運', furigana: 'うん', emphasize: true),
              FuriText(text: '河', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'で'),
              FuriText(text: '進', furigana: 'すす'),
              FuriText(text: 'む'),
            ],
            answer: 'うんが'),
        PhraseAnswer(
            translation: NA.t('ginganoshashinwomiru'),
            phraseParts: [
              FuriText(text: '銀', furigana: 'ぎん', emphasize: true),
              FuriText(text: '河', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'ぎんが'),
      ]),
  Kanji(
      translation: NA.t('航'),
      kanji: '航',
      onYomi: 'コウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taifuudehikoukigakekkoushita'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'で'),
              FuriText(text: '飛行機', furigana: 'ひこうき'),
              FuriText(text: 'が'),
              FuriText(text: '欠', furigana: 'けっ', emphasize: true),
              FuriText(text: '航', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'けっこう'),
        PhraseAnswer(
            translation: NA.t('koukuukenwoyoyakusuru'),
            phraseParts: [
              FuriText(text: '航', furigana: '？', emphasize: true),
              FuriText(text: '空', furigana: 'くう', emphasize: true),
              FuriText(text: '券', furigana: 'けん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '予約', furigana: 'よやく'),
              FuriText(text: 'する'),
            ],
            answer: 'こうくうけん'),
        PhraseAnswer(
            translation: NA.t('nagaikoukaigaowatta'),
            phraseParts: [
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
              FuriText(text: '航', furigana: '？', emphasize: true),
              FuriText(text: '海', furigana: 'かい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'わった'),
            ],
            answer: 'こうかい'),
      ]),
  Kanji(
      translation: NA.t('鉄'),
      kanji: '鉄',
      onYomi: 'テツ',
      kunYomi: 'くろがね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tetsudounotabigasukidesu'),
            phraseParts: [
              FuriText(text: '鉄', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '旅', furigana: 'たび'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'てつどう'),
        PhraseAnswer(
            translation: NA.t('tetsunofuraipanwotsukau'),
            phraseParts: [
              FuriText(text: '鉄', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'フライパン', furigana: 'frying pan'),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
            ],
            answer: 'てつ'),
        PhraseAnswer(
            translation: NA.t('shitetsuninorikaeru'),
            phraseParts: [
              FuriText(text: '私', furigana: 'し', emphasize: true),
              FuriText(text: '鉄', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'り'),
              FuriText(text: '換', furigana: 'か'),
              FuriText(text: 'える'),
            ],
            answer: 'してつ'),
      ]),
  Kanji(
      translation: NA.t('児'),
      kanji: '児',
      onYomi: 'ジ, ニ',
      kunYomi: 'こ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jidoushowoyomu'),
            phraseParts: [
              FuriText(text: '児', furigana: '？', emphasize: true),
              FuriText(text: '童', furigana: 'どう', emphasize: true),
              FuriText(text: '書', furigana: 'しょ'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'じどう'),
        PhraseAnswer(
            translation: NA.t('ikujideisogashii'),
            phraseParts: [
              FuriText(text: '育', furigana: 'いく', emphasize: true),
              FuriText(text: '児', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '忙', furigana: 'いそが'),
              FuriText(text: 'しい'),
            ],
            answer: 'いくじ'),
        PhraseAnswer(
            translation: NA.t('byouinnoshounikaniiku'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'の'),
              FuriText(text: '小', furigana: 'しょう', emphasize: true),
              FuriText(text: '児', furigana: '？', emphasize: true),
              FuriText(text: '科', furigana: 'か', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'しょうにか'),
      ]),
  Kanji(
      translation: NA.t('禁'),
      kanji: '禁',
      onYomi: 'キン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokohatachiirikinshidesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '立入', furigana: 'たちいり'),
              FuriText(text: '禁', furigana: '？', emphasize: true),
              FuriText(text: '止', furigana: 'し', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'きんし'),
        PhraseAnswer(
            translation: NA.t('kinensekiwoonegaishimasu'),
            phraseParts: [
              FuriText(text: '禁', furigana: '？', emphasize: true),
              FuriText(text: '煙', furigana: 'えん', emphasize: true),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'をお'),
              FuriText(text: '願', furigana: 'ねが'),
              FuriText(text: 'いします'),
            ],
            answer: 'きんえん'),
        PhraseAnswer(
            translation: NA.t('sumahogenkindesu'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: '厳', furigana: 'げん', emphasize: true),
              FuriText(text: '禁', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'げんきん'),
      ]),
  Kanji(
      translation: NA.t('印'),
      kanji: '印',
      onYomi: 'イン',
      kunYomi: 'しるし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chizunishirushiwotsukeru'),
            phraseParts: [
              FuriText(text: '地図', furigana: 'ちず'),
              FuriText(text: 'に'),
              FuriText(text: '印', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'しるし'),
        PhraseAnswer(
            translation: NA.t('shashinwoinsatsusuru'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '印', furigana: '？', emphasize: true),
              FuriText(text: '刷', furigana: 'さつ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いんさつ'),
        PhraseAnswer(
            translation: NA.t('yajirushinohouhesusundekudasai'),
            phraseParts: [
              FuriText(text: '矢', furigana: 'や', emphasize: true),
              FuriText(text: '印', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '方', furigana: 'ほう'),
              FuriText(text: 'へ'),
              FuriText(text: '進', furigana: 'すす'),
              FuriText(text: 'んでください'),
            ],
            answer: 'やじるし'),
      ]),
  Kanji(
      translation: NA.t('逆'),
      kanji: '逆',
      onYomi: 'ギャク',
      kunYomi: 'さか(らう)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gyakunohoukouniitta'),
            phraseParts: [
              FuriText(text: '逆', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '方向', furigana: 'ほうこう'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'った'),
            ],
            answer: 'ぎゃく'),
        PhraseAnswer(
            translation: NA.t('nagarenisakarau'),
            phraseParts: [
              FuriText(text: '流', furigana: 'なが'),
              FuriText(text: 'れに'),
              FuriText(text: '逆', furigana: '？', emphasize: true),
              FuriText(text: 'らう', emphasize: true),
            ],
            answer: 'さからう'),
        PhraseAnswer(
            translation: NA.t('shiainigyakutendekatta'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'に'),
              FuriText(text: '逆', furigana: '？', emphasize: true),
              FuriText(text: '転', furigana: 'てん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '勝', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'ぎゃくてん'),
      ]),
  Kanji(
      translation: NA.t('換'),
      kanji: '換',
      onYomi: 'カン',
      kunYomi: 'か(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('madowoaketekankisuru'),
            phraseParts: [
              FuriText(text: '窓', furigana: 'まど'),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'けて'),
              FuriText(text: '換', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かんき'),
        PhraseAnswer(
            translation: NA.t('denchiwokoukansuru'),
            phraseParts: [
              FuriText(text: '電池', furigana: 'でんち'),
              FuriText(text: 'を'),
              FuriText(text: '交', furigana: 'こう', emphasize: true),
              FuriText(text: '換', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こうかん'),
        PhraseAnswer(
            translation: NA.t('shibuyadenorikaeru'),
            phraseParts: [
              FuriText(text: '渋谷', furigana: 'しぶや'),
              FuriText(text: 'で'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'り'),
              FuriText(text: '換', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'かえる'),
      ]),
  Kanji(
      translation: NA.t('久'),
      kanji: '久',
      onYomi: 'キュウ, ク',
      kunYomi: 'ひさ(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hisashiburidane'),
            phraseParts: [
              FuriText(text: '久', furigana: '？', emphasize: true),
              FuriText(text: 'しぶり', emphasize: true),
              FuriText(text: 'だね！'),
            ],
            answer: 'ひさしぶり'),
        PhraseAnswer(
            translation: NA.t('eikyuunitsuzukuheiwa'),
            phraseParts: [
              FuriText(text: '永', furigana: 'えい', emphasize: true),
              FuriText(text: '久', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'く'),
              FuriText(text: '平和', furigana: 'へいわ'),
            ],
            answer: 'えいきゅう'),
        PhraseAnswer(
            translation: NA.t('hisabisanieigawomita'),
            phraseParts: [
              FuriText(text: '久', furigana: '？', emphasize: true),
              FuriText(text: '々', furigana: 'びさ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'ひさびさ'),
      ]),
  Kanji(
      translation: NA.t('油'),
      kanji: '油',
      onYomi: 'ユ',
      kunYomi: 'あぶら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('furaipanniaburawohiku'),
            phraseParts: [
              FuriText(text: 'フライパン', furigana: 'frying pan'),
              FuriText(text: 'に'),
              FuriText(text: '油', furigana: '？', emphasize: true),
              FuriText(text: 'をひく'),
            ],
            answer: 'あぶら'),
        PhraseAnswer(
            translation: NA.t('sekiyunonedangaagatta'),
            phraseParts: [
              FuriText(text: '石', furigana: 'せき', emphasize: true),
              FuriText(text: '油', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '値段', furigana: 'ねだん'),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'せきゆ'),
        PhraseAnswer(
            translation: NA.t('yudanshitemaketa'),
            phraseParts: [
              FuriText(text: '油', furigana: '？', emphasize: true),
              FuriText(text: '断', furigana: 'だん', emphasize: true),
              FuriText(text: 'して'),
              FuriText(text: '負', furigana: 'ま'),
              FuriText(text: 'けた'),
            ],
            answer: 'ゆだん'),
      ]),
  Kanji(
      translation: NA.t('暴'),
      kanji: '暴',
      onYomi: 'ボウ, バク',
      kunYomi: 'あば(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bouryokuhazettainiikenai'),
            phraseParts: [
              FuriText(text: '暴', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '絶対', furigana: 'ぜったい'),
              FuriText(text: 'にいけない'),
            ],
            answer: 'ぼうりょく'),
        PhraseAnswer(
            translation: NA.t('umagakyuuniabareta'),
            phraseParts: [
              FuriText(text: '馬', furigana: 'うま'),
              FuriText(text: 'が'),
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'に'),
              FuriText(text: '暴', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'あばれた'),
        PhraseAnswer(
            translation: NA.t('ranbounauntenwoshinaide'),
            phraseParts: [
              FuriText(text: '乱', furigana: 'らん', emphasize: true),
              FuriText(text: '暴', furigana: '？', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '運転', furigana: 'うんてん'),
              FuriText(text: 'をしないで'),
            ],
            answer: 'らんぼう'),
      ]),
  Kanji(
      translation: NA.t('輪'),
      kanji: '輪',
      onYomi: 'リン',
      kunYomi: 'わ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('waninatteodoru'),
            phraseParts: [
              FuriText(text: '輪', furigana: '？', emphasize: true),
              FuriText(text: 'になって'),
              FuriText(text: '踊', furigana: 'おど'),
              FuriText(text: 'る'),
            ],
            answer: 'わ'),
        PhraseAnswer(
            translation: NA.t('sharingahazureta'),
            phraseParts: [
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: '輪', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '外', furigana: 'はず'),
              FuriText(text: 'れた'),
            ],
            answer: 'しゃりん'),
        PhraseAnswer(
            translation: NA.t('yubiwawonakushita'),
            phraseParts: [
              FuriText(text: '指', furigana: 'ゆび', emphasize: true),
              FuriText(text: '輪', furigana: '？', emphasize: true),
              FuriText(text: 'をなくした'),
            ],
            answer: 'ゆびわ'),
      ]),
  Kanji(
      translation: NA.t('占'),
      kanji: '占',
      onYomi: 'セン',
      kunYomi: 'し(める), うらな(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('uranaiwoshinjimasuka'),
            phraseParts: [
              FuriText(text: '占', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '信', furigana: 'しん'),
              FuriText(text: 'じますか？'),
            ],
            answer: 'うらない'),
        PhraseAnswer(
            translation: NA.t('joseigahanbunwoshimeru'),
            phraseParts: [
              FuriText(text: '女性', furigana: 'じょせい'),
              FuriText(text: 'が'),
              FuriText(text: '半分', furigana: 'はんぶん'),
              FuriText(text: 'を'),
              FuriText(text: '占', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'しめる'),
        PhraseAnswer(
            translation: NA.t('sekiwodokusensuru'),
            phraseParts: [
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'を'),
              FuriText(text: '独', furigana: 'どく', emphasize: true),
              FuriText(text: '占', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'どくせん'),
      ]),
  Kanji(
      translation: NA.t('植'),
      kanji: '植',
      onYomi: 'ショク',
      kunYomi: 'う(える), うえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanikiwoueru'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'に'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'を'),
              FuriText(text: '植', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'うえる'),
        PhraseAnswer(
            translation: NA.t('shokubutsunimizuwoyaru'),
            phraseParts: [
              FuriText(text: '植', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'をやる'),
            ],
            answer: 'しょくぶつ'),
        PhraseAnswer(
            translation: NA.t('uekibachigawareta'),
            phraseParts: [
              FuriText(text: '植', furigana: '？', emphasize: true),
              FuriText(text: '木', furigana: 'き', emphasize: true),
              FuriText(text: '鉢', furigana: 'ばち'),
              FuriText(text: 'が'),
              FuriText(text: '割', furigana: 'わ'),
              FuriText(text: 'れた'),
            ],
            answer: 'うえき'),
      ]),
  Kanji(
      translation: NA.t('清'),
      kanji: '清',
      onYomi: 'セイ',
      kunYomi: 'きよ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daidokorowoseiketsunisuru'),
            phraseParts: [
              FuriText(text: '台所', furigana: 'だいどころ'),
              FuriText(text: 'を'),
              FuriText(text: '清', furigana: '？', emphasize: true),
              FuriText(text: '潔', furigana: 'けつ', emphasize: true),
              FuriText(text: 'にする'),
            ],
            answer: 'せいけつ'),
        PhraseAnswer(
            translation: NA.t('kawanomizugakiyoi'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'の'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'が'),
              FuriText(text: '清', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'きよい'),
        PhraseAnswer(
            translation: NA.t('toirewoseisousuru'),
            phraseParts: [
              FuriText(text: 'トイレ', furigana: 'toilet'),
              FuriText(text: 'を'),
              FuriText(text: '清', furigana: '？', emphasize: true),
              FuriText(text: '掃', furigana: 'そう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'せいそう'),
      ]),
  Kanji(
      translation: NA.t('倍'),
      kanji: '倍',
      onYomi: 'バイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nedanganibaininatta'),
            phraseParts: [
              FuriText(text: '値段', furigana: 'ねだん'),
              FuriText(text: 'が'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '倍', furigana: '？', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'にばい'),
        PhraseAnswer(
            translation: NA.t('hitonobaihataraku'),
            phraseParts: [
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'の'),
              FuriText(text: '倍', furigana: '？', emphasize: true),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'ばい'),
        PhraseAnswer(
            translation: NA.t('shuunyuugabaizoushita'),
            phraseParts: [
              FuriText(text: '収入', furigana: 'しゅうにゅう'),
              FuriText(text: 'が'),
              FuriText(text: '倍', furigana: '？', emphasize: true),
              FuriText(text: '増', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ばいぞう'),
      ]),
  Kanji(
      translation: NA.t('均'),
      kanji: '均',
      onYomi: 'キン',
      kunYomi: 'なら(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kurasunoheikintenhananajuttenda'),
            phraseParts: [
              FuriText(text: 'クラス', furigana: 'class'),
              FuriText(text: 'の'),
              FuriText(text: '平', furigana: 'へい', emphasize: true),
              FuriText(text: '均', furigana: '？', emphasize: true),
              FuriText(text: '点', furigana: 'てん'),
              FuriText(text: 'は'),
              FuriText(text: '七十点', furigana: 'ななじゅってん'),
              FuriText(text: 'だ'),
            ],
            answer: 'へいきん'),
        PhraseAnswer(
            translation: NA.t('hyakkindesarawokatta'),
            phraseParts: [
              FuriText(text: '百', furigana: 'ひゃっ', emphasize: true),
              FuriText(text: '均', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '皿', furigana: 'さら'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'ひゃっきん'),
        PhraseAnswer(
            translation: NA.t('kintouniwaketekudasai'),
            phraseParts: [
              FuriText(text: '均', furigana: '？', emphasize: true),
              FuriText(text: '等', furigana: 'とう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '分', furigana: 'わ'),
              FuriText(text: 'けてください'),
            ],
            answer: 'きんとう'),
      ]),
  Kanji(
      translation: NA.t('億'),
      kanji: '億',
      onYomi: 'オク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ichiokuengaatatta'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '億', furigana: '？', emphasize: true),
              FuriText(text: '円', furigana: 'えん'),
              FuriText(text: 'が'),
              FuriText(text: '当', furigana: 'あ'),
              FuriText(text: 'たった'),
            ],
            answer: 'いちおく'),
        PhraseAnswer(
            translation: NA.t('sekainojinkouhayakuhachijuuokuninda'),
            phraseParts: [
              FuriText(text: '世界', furigana: 'せかい'),
              FuriText(text: 'の'),
              FuriText(text: '人口', furigana: 'じんこう'),
              FuriText(text: 'は'),
              FuriText(text: '約', furigana: 'やく'),
              FuriText(text: '八', furigana: 'はち', emphasize: true),
              FuriText(text: '十', furigana: 'じゅう', emphasize: true),
              FuriText(text: '億', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'にん'),
              FuriText(text: 'だ'),
            ],
            answer: 'はちじゅうおく'),
        PhraseAnswer(
            translation: NA.t('karehaokumanchoujada'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '億', furigana: '？', emphasize: true),
              FuriText(text: '万', furigana: 'まん', emphasize: true),
              FuriText(text: '長者', furigana: 'ちょうじゃ'),
              FuriText(text: 'だ'),
            ],
            answer: 'おくまん'),
      ]),
  Kanji(
      translation: NA.t('圧'),
      kanji: '圧',
      onYomi: 'アツ',
      kunYomi: 'お(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ketsuatsugatakai'),
            phraseParts: [
              FuriText(text: '血', furigana: 'けつ', emphasize: true),
              FuriText(text: '圧', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'けつあつ'),
        PhraseAnswer(
            translation: NA.t('taiyanokuukiatsuwoshiraberu'),
            phraseParts: [
              FuriText(text: 'タイヤ', furigana: 'tire'),
              FuriText(text: 'の'),
              FuriText(text: '空', furigana: 'くう', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '圧', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'くうきあつ'),
        PhraseAnswer(
            translation: NA.t('aitewoattousuru'),
            phraseParts: [
              FuriText(text: '相手', furigana: 'あいて'),
              FuriText(text: 'を'),
              FuriText(text: '圧', furigana: '？', emphasize: true),
              FuriText(text: '倒', furigana: 'とう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'あっとう'),
      ]),
  Kanji(
      translation: NA.t('芸'),
      kanji: '芸',
      onYomi: 'ゲイ',
      kunYomi: 'う(える), のり, わざ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukinageinouninhadaredesuka'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '芸', furigana: '？', emphasize: true),
              FuriText(text: '能', furigana: 'のう', emphasize: true),
              FuriText(text: '人', furigana: 'にん'),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'げいのう'),
        PhraseAnswer(
            translation: NA.t('inunigeiwooshieru'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'に'),
              FuriText(text: '芸', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'える'),
            ],
            answer: 'げい'),
        PhraseAnswer(
            translation: NA.t('owaraigeininninaritai'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '笑', furigana: 'わら', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '芸', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'にん', emphasize: true),
              FuriText(text: 'になりたい'),
            ],
            answer: 'おわらいげいにん'),
      ]),
  Kanji(
      translation: NA.t('署'),
      kanji: '署',
      onYomi: 'ショ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shouboushowokengakusuru'),
            phraseParts: [
              FuriText(text: '消', furigana: 'しょう', emphasize: true),
              FuriText(text: '防', furigana: 'ぼう', emphasize: true),
              FuriText(text: '署', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見学', furigana: 'けんがく'),
              FuriText(text: 'する'),
            ],
            answer: 'しょうぼうしょ'),
        PhraseAnswer(
            translation: NA.t('kokonishomeishitekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '署', furigana: '？', emphasize: true),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'しょめい'),
        PhraseAnswer(
            translation: NA.t('chikakunokeisatsushoniiku'),
            phraseParts: [
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'くの'),
              FuriText(text: '警', furigana: 'けい', emphasize: true),
              FuriText(text: '察', furigana: 'さつ', emphasize: true),
              FuriText(text: '署', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'けいさつしょ'),
      ]),
  Kanji(
      translation: NA.t('伸'),
      kanji: '伸',
      onYomi: 'シン',
      kunYomi: 'の(びる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('seganobita'),
            phraseParts: [
              FuriText(text: '背', furigana: 'せ'),
              FuriText(text: 'が'),
              FuriText(text: '伸', furigana: '？', emphasize: true),
              FuriText(text: 'びた', emphasize: true),
            ],
            answer: 'のびた'),
        PhraseAnswer(
            translation: NA.t('udewonobasu'),
            phraseParts: [
              FuriText(text: '腕', furigana: 'うで'),
              FuriText(text: 'を'),
              FuriText(text: '伸', furigana: '？', emphasize: true),
              FuriText(text: 'ばす', emphasize: true),
            ],
            answer: 'のばす'),
        PhraseAnswer(
            translation: NA.t('uriageganobiteiru'),
            phraseParts: [
              FuriText(text: '売', furigana: 'う'),
              FuriText(text: 'り'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'げが'),
              FuriText(text: '伸', furigana: '？', emphasize: true),
              FuriText(text: 'びて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'のびて'),
      ]),
  Kanji(
      translation: NA.t('停'),
      kanji: '停',
      onYomi: 'テイ',
      kunYomi: 'と(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('basuteidematteiru'),
            phraseParts: [
              FuriText(text: 'バス', furigana: 'bus'),
              FuriText(text: '停', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'っている'),
            ],
            answer: 'てい'),
        PhraseAnswer(
            translation: NA.t('kinouteidengaatta'),
            phraseParts: [
              FuriText(text: '昨日', furigana: 'きのう'),
              FuriText(text: '停', furigana: '？', emphasize: true),
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: 'があった'),
            ],
            answer: 'ていでん'),
        PhraseAnswer(
            translation: NA.t('kurumagakyuuniteishishita'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'が'),
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'に'),
              FuriText(text: '停', furigana: '？', emphasize: true),
              FuriText(text: '止', furigana: 'し', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ていし'),
      ]),
  Kanji(
      translation: NA.t('爆'),
      kanji: '爆',
      onYomi: 'バク',
      kunYomi: 'は(ぜる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koujoudebakuhatsugaatta'),
            phraseParts: [
              FuriText(text: '工場', furigana: 'こうじょう'),
              FuriText(text: 'で'),
              FuriText(text: '爆', furigana: '？', emphasize: true),
              FuriText(text: '発', furigana: 'はつ', emphasize: true),
              FuriText(text: 'があった'),
            ],
            answer: 'ばくはつ'),
        PhraseAnswer(
            translation: NA.t('bakudangamitsukatta'),
            phraseParts: [
              FuriText(text: '爆', furigana: '？', emphasize: true),
              FuriText(text: '弾', furigana: 'だん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'つかった'),
            ],
            answer: 'ばくだん'),
        PhraseAnswer(
            translation: NA.t('konodougahabakushouda'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '動画', furigana: 'どうが'),
              FuriText(text: 'は'),
              FuriText(text: '爆', furigana: '？', emphasize: true),
              FuriText(text: '笑', furigana: 'しょう', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ばくしょう'),
      ]),
  Kanji(
      translation: NA.t('陸'),
      kanji: '陸',
      onYomi: 'リク, ロク',
      kunYomi: 'おか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('funekararikugamieta'),
            phraseParts: [
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'から'),
              FuriText(text: '陸', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'えた'),
            ],
            answer: 'りく'),
        PhraseAnswer(
            translation: NA.t('hikoukigaririkusuru'),
            phraseParts: [
              FuriText(text: '飛行機', furigana: 'ひこうき'),
              FuriText(text: 'が'),
              FuriText(text: '離', furigana: 'り', emphasize: true),
              FuriText(text: '陸', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'りりく'),
        PhraseAnswer(
            translation: NA.t('taifuugajourikushita'),
            phraseParts: [
              FuriText(text: '台風', furigana: 'たいふう'),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: '陸', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'じょうりく'),
      ]),
  Kanji(
      translation: NA.t('波'),
      kanji: '波',
      onYomi: 'ハ',
      kunYomi: 'なみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('namigatakainodeabunai'),
            phraseParts: [
              FuriText(text: '波', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'いので'),
              FuriText(text: '危', furigana: 'あぶ'),
              FuriText(text: 'ない'),
            ],
            answer: 'なみ'),
        PhraseAnswer(
            translation: NA.t('denpagawarui'),
            phraseParts: [
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: '波', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'い'),
            ],
            answer: 'でんぱ'),
        PhraseAnswer(
            translation: NA.t('tsunaminichuuishitekudasai'),
            phraseParts: [
              FuriText(text: '津', furigana: 'つ', emphasize: true),
              FuriText(text: '波', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '注意', furigana: 'ちゅうい'),
              FuriText(text: 'してください'),
            ],
            answer: 'つなみ'),
      ]),
  Kanji(
      translation: NA.t('帯'),
      kanji: '帯',
      onYomi: 'タイ',
      kunYomi: 'お(びる), おび',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kimononoobiwomusubu'),
            phraseParts: [
              FuriText(text: '着物', furigana: 'きもの'),
              FuriText(text: 'の'),
              FuriText(text: '帯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '結', furigana: 'むす'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'おび'),
        PhraseAnswer(
            translation: NA.t('asanojikantaihakomu'),
            phraseParts: [
              FuriText(text: '朝', furigana: 'あさ'),
              FuriText(text: 'の'),
              FuriText(text: '時', furigana: 'じ', emphasize: true),
              FuriText(text: '間', furigana: 'かん', emphasize: true),
              FuriText(text: '帯', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '混', furigana: 'こ'),
              FuriText(text: 'む'),
            ],
            answer: 'じかんたい'),
        PhraseAnswer(
            translation: NA.t('keitaiwomanaamoodonisuru'),
            phraseParts: [
              FuriText(text: '携', furigana: 'けい', emphasize: true),
              FuriText(text: '帯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: 'マナーモード', furigana: 'silent mode'),
              FuriText(text: 'にする'),
            ],
            answer: 'けいたい'),
      ]),
  Kanji(
      translation: NA.t('延'),
      kanji: '延',
      onYomi: 'エン',
      kunYomi: 'の(びる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('amedeshiaigaenkininatta'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'で'),
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'が'),
              FuriText(text: '延', furigana: '？', emphasize: true),
              FuriText(text: '期', furigana: 'き', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'えんき'),
        PhraseAnswer(
            translation: NA.t('kigenwonobasu'),
            phraseParts: [
              FuriText(text: '期限', furigana: 'きげん'),
              FuriText(text: 'を'),
              FuriText(text: '延', furigana: '？', emphasize: true),
              FuriText(text: 'ばす', emphasize: true),
            ],
            answer: 'のばす'),
        PhraseAnswer(
            translation: NA.t('shiaigaenchouninatta'),
            phraseParts: [
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'が'),
              FuriText(text: '延', furigana: '？', emphasize: true),
              FuriText(text: '長', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'えんちょう'),
      ]),
  Kanji(
      translation: NA.t('羽'),
      kanji: '羽',
      onYomi: 'ウ',
      kunYomi: 'は, わ, はね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('torinohanewohirotta'),
            phraseParts: [
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'の'),
              FuriText(text: '羽', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '拾', furigana: 'ひろ'),
              FuriText(text: 'った'),
            ],
            answer: 'はね'),
        PhraseAnswer(
            translation: NA.t('hatakuukoukarashuppatsusuru'),
            phraseParts: [
              FuriText(text: '羽', furigana: '？', emphasize: true),
              FuriText(text: '田', furigana: 'た', emphasize: true),
              FuriText(text: '空港', furigana: 'くうこう'),
              FuriText(text: 'から'),
              FuriText(text: '出発', furigana: 'しゅっぱつ'),
              FuriText(text: 'する'),
            ],
            answer: 'はた'),
        PhraseAnswer(
            translation: NA.t('usagiwoichiwakatteiru'),
            phraseParts: [
              FuriText(text: 'うさぎを'),
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '羽', furigana: '？', emphasize: true),
              FuriText(text: '飼', furigana: 'か'),
              FuriText(text: 'っている'),
            ],
            answer: 'いちわ'),
      ]),
  Kanji(
      translation: NA.t('固'),
      kanji: '固',
      onYomi: 'コ',
      kunYomi: 'かた(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoisuhakatai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '椅子', furigana: 'いす'),
              FuriText(text: 'は'),
              FuriText(text: '固', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'かたい'),
        PhraseAnswer(
            translation: NA.t('zeriigakatamatta'),
            phraseParts: [
              FuriText(text: 'ゼリー', furigana: 'jelly'),
              FuriText(text: 'が'),
              FuriText(text: '固', furigana: '？', emphasize: true),
              FuriText(text: 'まった', emphasize: true),
            ],
            answer: 'かたまった'),
        PhraseAnswer(
            translation: NA.t('tsukuewokoteisuru'),
            phraseParts: [
              FuriText(text: '机', furigana: 'つくえ'),
              FuriText(text: 'を'),
              FuriText(text: '固', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こてい'),
      ]),
  Kanji(
      translation: NA.t('則'),
      kanji: '則',
      onYomi: 'ソク',
      kunYomi: 'のっと(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gakkounokisokugakibishii'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '規', furigana: 'き', emphasize: true),
              FuriText(text: '則', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '厳', furigana: 'きび'),
              FuriText(text: 'しい'),
            ],
            answer: 'きそく'),
        PhraseAnswer(
            translation: NA.t('kousokudekamiwosomerarenai'),
            phraseParts: [
              FuriText(text: '校', furigana: 'こう', emphasize: true),
              FuriText(text: '則', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '染', furigana: 'そ'),
              FuriText(text: 'められない'),
            ],
            answer: 'こうそく'),
        PhraseAnswer(
            translation: NA.t('hansokuwoshitetaijoushita'),
            phraseParts: [
              FuriText(text: '反', furigana: 'はん', emphasize: true),
              FuriText(text: '則', furigana: '？', emphasize: true),
              FuriText(text: 'をして'),
              FuriText(text: '退場', furigana: 'たいじょう'),
              FuriText(text: 'した'),
            ],
            answer: 'はんそく'),
      ]),
  Kanji(
      translation: NA.t('乱'),
      kanji: '乱',
      onYomi: 'ラン',
      kunYomi: 'みだ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamigamidareteiru'),
            phraseParts: [
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'が'),
              FuriText(text: '乱', furigana: '？', emphasize: true),
              FuriText(text: 'れて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'みだれて'),
        PhraseAnswer(
            translation: NA.t('atamagakonranshiteiru'),
            phraseParts: [
              FuriText(text: '頭', furigana: 'あたま'),
              FuriText(text: 'が'),
              FuriText(text: '混', furigana: 'こん', emphasize: true),
              FuriText(text: '乱', furigana: '？', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'こんらん'),
        PhraseAnswer(
            translation: NA.t('ranbounakotobawotsukawanaide'),
            phraseParts: [
              FuriText(text: '乱', furigana: '？', emphasize: true),
              FuriText(text: '暴', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '言葉', furigana: 'ことば'),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'わないで'),
            ],
            answer: 'らんぼう'),
      ]),
  Kanji(
      translation: NA.t('普'),
      kanji: '普',
      onYomi: 'フ',
      kunYomi: 'あまね(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('futsuunoseikatsugashitai'),
            phraseParts: [
              FuriText(text: '普', furigana: '？', emphasize: true),
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '生活', furigana: 'せいかつ'),
              FuriText(text: 'がしたい'),
            ],
            answer: 'ふつう'),
        PhraseAnswer(
            translation: NA.t('fudanhaiedetabemasu'),
            phraseParts: [
              FuriText(text: '普', furigana: '？', emphasize: true),
              FuriText(text: '段', furigana: 'だん', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'で'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べます'),
            ],
            answer: 'ふだん'),
        PhraseAnswer(
            translation: NA.t('sumahogafukyuushita'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'が'),
              FuriText(text: '普', furigana: '？', emphasize: true),
              FuriText(text: '及', furigana: 'きゅう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ふきゅう'),
      ]),
  Kanji(
      translation: NA.t('測'),
      kanji: '測',
      onYomi: 'ソク',
      kunYomi: 'はか(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shinchouwohakaru'),
            phraseParts: [
              FuriText(text: '身長', furigana: 'しんちょう'),
              FuriText(text: 'を'),
              FuriText(text: '測', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'はかる'),
        PhraseAnswer(
            translation: NA.t('kekkawoyosokusuru'),
            phraseParts: [
              FuriText(text: '結果', furigana: 'けっか'),
              FuriText(text: 'を'),
              FuriText(text: '予', furigana: 'よ', emphasize: true),
              FuriText(text: '測', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'よそく'),
        PhraseAnswer(
            translation: NA.t('taijuuwosokuteisuru'),
            phraseParts: [
              FuriText(text: '体重', furigana: 'たいじゅう'),
              FuriText(text: 'を'),
              FuriText(text: '測', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'そくてい'),
      ]),
  Kanji(
      translation: NA.t('豊'),
      kanji: '豊',
      onYomi: 'ホウ, ブ',
      kunYomi: 'ゆた(か), とよ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokunihashizengayutakada'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '国', furigana: 'くに'),
              FuriText(text: 'は'),
              FuriText(text: '自然', furigana: 'しぜん'),
              FuriText(text: 'が'),
              FuriText(text: '豊', furigana: '？', emphasize: true),
              FuriText(text: 'か', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ゆたか'),
        PhraseAnswer(
            translation: NA.t('keikengahoufunasenseidesu'),
            phraseParts: [
              FuriText(text: '経験', furigana: 'けいけん'),
              FuriText(text: 'が'),
              FuriText(text: '豊', furigana: '？', emphasize: true),
              FuriText(text: '富', furigana: 'ふ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'です'),
            ],
            answer: 'ほうふ'),
        PhraseAnswer(
            translation: NA.t('kotoshihakomegahousakuda'),
            phraseParts: [
              FuriText(text: '今年', furigana: 'ことし'),
              FuriText(text: 'は'),
              FuriText(text: '米', furigana: 'こめ'),
              FuriText(text: 'が'),
              FuriText(text: '豊', furigana: '？', emphasize: true),
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ほうさく'),
      ]),
  Kanji(
      translation: NA.t('厚'),
      kanji: '厚',
      onYomi: 'コウ',
      kunYomi: 'あつ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohonhaatsui'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'は'),
              FuriText(text: '厚', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'あつい'),
        PhraseAnswer(
            translation: NA.t('atsugiwoshitedekakeru'),
            phraseParts: [
              FuriText(text: '厚', furigana: '？', emphasize: true),
              FuriText(text: '着', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'をして'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'かける'),
            ],
            answer: 'あつぎ'),
        PhraseAnswer(
            translation: NA.t('buatsuisuteekiwotaberu'),
            phraseParts: [
              FuriText(text: '分', furigana: 'ぶ', emphasize: true),
              FuriText(text: '厚', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ステーキ', furigana: 'steak'),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'ぶあつい'),
      ]),
  Kanji(
      translation: NA.t('齢'),
      kanji: '齢',
      onYomi: 'レイ',
      kunYomi: 'よわい, とし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nenreiwokaitekudasai'),
            phraseParts: [
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '齢', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'いてください'),
            ],
            answer: 'ねんれい'),
        PhraseAnswer(
            translation: NA.t('koureishanisekiwoyuzuru'),
            phraseParts: [
              FuriText(text: '高', furigana: 'こう', emphasize: true),
              FuriText(text: '齢', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'を'),
              FuriText(text: '譲', furigana: 'ゆず'),
              FuriText(text: 'る'),
            ],
            answer: 'こうれいしゃ'),
        PhraseAnswer(
            translation: NA.t('koureinohahatokurasu'),
            phraseParts: [
              FuriText(text: '高', furigana: 'こう', emphasize: true),
              FuriText(text: '齢', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'と'),
              FuriText(text: '暮', furigana: 'く'),
              FuriText(text: 'らす'),
            ],
            answer: 'こうれい'),
      ]),
  Kanji(
      translation: NA.t('囲'),
      kanji: '囲',
      onYomi: 'イ',
      kunYomi: 'かこ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yamanikakomaretamachidesu'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'に'),
              FuriText(text: '囲', furigana: '？', emphasize: true),
              FuriText(text: 'まれた', emphasize: true),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'です'),
            ],
            answer: 'かこまれた'),
        PhraseAnswer(
            translation: NA.t('shuuigashizukaninatta'),
            phraseParts: [
              FuriText(text: '周', furigana: 'しゅう', emphasize: true),
              FuriText(text: '囲', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '静', furigana: 'しず'),
              FuriText(text: 'かになった'),
            ],
            answer: 'しゅうい'),
        PhraseAnswer(
            translation: NA.t('dekiruhanidetetsudaimasu'),
            phraseParts: [
              FuriText(text: 'できる'),
              FuriText(text: '範', furigana: 'はん', emphasize: true),
              FuriText(text: '囲', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'います'),
            ],
            answer: 'はんい'),
      ]),
  Kanji(
      translation: NA.t('卒'),
      kanji: '卒',
      onYomi: 'ソツ',
      kunYomi: 'そっ(する)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daigakuwosotsugyoushita'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'を'),
              FuriText(text: '卒', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'そつぎょう'),
        PhraseAnswer(
            translation: NA.t('sangatsunisotsugyoushikigaaru'),
            phraseParts: [
              FuriText(text: '三月', furigana: 'さんがつ'),
              FuriText(text: 'に'),
              FuriText(text: '卒', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '式', furigana: 'しき', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'そつぎょうしき'),
        PhraseAnswer(
            translation: NA.t('shinsotsudekaishanihaitta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '卒', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'しんそつ'),
      ]),
  Kanji(
      translation: NA.t('略'),
      kanji: '略',
      onYomi: 'リャク',
      kunYomi: 'ほぼ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('namaeworyakusu'),
            phraseParts: [
              FuriText(text: '名前', furigana: 'なまえ'),
              FuriText(text: 'を'),
              FuriText(text: '略', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'りゃくす'),
        PhraseAnswer(
            translation: NA.t('kuwashiisetsumeihashouryakushimasu'),
            phraseParts: [
              FuriText(text: '詳', furigana: 'くわ'),
              FuriText(text: 'しい'),
              FuriText(text: '説明', furigana: 'せつめい'),
              FuriText(text: 'は'),
              FuriText(text: '省', furigana: 'しょう', emphasize: true),
              FuriText(text: '略', furigana: '？', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'しょうりゃく'),
        PhraseAnswer(
            translation: NA.t('konbiniharyakugodesu'),
            phraseParts: [
              FuriText(text: '「'),
              FuriText(text: 'コンビニ', furigana: 'store'),
              FuriText(text: '」は'),
              FuriText(text: '略', furigana: '？', emphasize: true),
              FuriText(text: '語', furigana: 'ご', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'りゃくご'),
      ]),
  Kanji(
      translation: NA.t('承'),
      kanji: '承',
      onYomi: 'ショウ',
      kunYomi: 'うけたまわ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shouchishimashita'),
            phraseParts: [
              FuriText(text: '承', furigana: '？', emphasize: true),
              FuriText(text: '知', furigana: 'ち', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'しょうち'),
        PhraseAnswer(
            translation: NA.t('joushinoshouninwomorau'),
            phraseParts: [
              FuriText(text: '上司', furigana: 'じょうし'),
              FuriText(text: 'の'),
              FuriText(text: '承', furigana: '？', emphasize: true),
              FuriText(text: '認', furigana: 'にん', emphasize: true),
              FuriText(text: 'をもらう'),
            ],
            answer: 'しょうにん'),
        PhraseAnswer(
            translation: NA.t('gochuumonwouketamawarimasu'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '注文', furigana: 'ちゅうもん'),
              FuriText(text: 'を'),
              FuriText(text: '承', furigana: '？', emphasize: true),
              FuriText(text: 'ります', emphasize: true),
            ],
            answer: 'うけたまわります'),
      ]),
  Kanji(
      translation: NA.t('順'),
      kanji: '順',
      onYomi: 'ジュン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('junbanwomamottekudasai'),
            phraseParts: [
              FuriText(text: '順', furigana: '？', emphasize: true),
              FuriText(text: '番', furigana: 'ばん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'ってください'),
            ],
            answer: 'じゅんばん'),
        PhraseAnswer(
            translation: NA.t('tsukaikatanotejunwoyomu'),
            phraseParts: [
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'い'),
              FuriText(text: '方', furigana: 'かた'),
              FuriText(text: 'の'),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: '順', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'てじゅん'),
        PhraseAnswer(
            translation: NA.t('shigotohajunchoudesu'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'は'),
              FuriText(text: '順', furigana: '？', emphasize: true),
              FuriText(text: '調', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'じゅんちょう'),
      ]),
  Kanji(
      translation: NA.t('練'),
      kanji: '練',
      onYomi: 'レン',
      kunYomi: 'ね(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('pianoworenshuusuru'),
            phraseParts: [
              FuriText(text: 'ピアノ', furigana: 'piano'),
              FuriText(text: 'を'),
              FuriText(text: '練', furigana: '？', emphasize: true),
              FuriText(text: '習', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'れんしゅう'),
        PhraseAnswer(
            translation: NA.t('jishinnokunrenwosuru'),
            phraseParts: [
              FuriText(text: '地震', furigana: 'じしん'),
              FuriText(text: 'の'),
              FuriText(text: '訓', furigana: 'くん', emphasize: true),
              FuriText(text: '練', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'くんれん'),
        PhraseAnswer(
            translation: NA.t('sakusenwoneru'),
            phraseParts: [
              FuriText(text: '作戦', furigana: 'さくせん'),
              FuriText(text: 'を'),
              FuriText(text: '練', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ねる'),
      ]),
  Kanji(
      translation: NA.t('軽'),
      kanji: '軽',
      onYomi: 'ケイ',
      kunYomi: 'かる(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konopasokonhakarui'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'パソコン', furigana: 'computer'),
              FuriText(text: 'は'),
              FuriText(text: '軽', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'かるい'),
        PhraseAnswer(
            translation: NA.t('okigarunidouzo'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '軽', furigana: '？', emphasize: true),
              FuriText(text: 'にどうぞ'),
            ],
            answer: 'きがる'),
        PhraseAnswer(
            translation: NA.t('keijidoushaninotteiru'),
            phraseParts: [
              FuriText(text: '軽', furigana: '？', emphasize: true),
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'っている'),
            ],
            answer: 'けいじどうしゃ'),
      ]),
  Kanji(
      translation: NA.t('了'),
      kanji: '了',
      onYomi: 'リョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tetsuzukigakanryoushimashita'),
            phraseParts: [
              FuriText(text: '手続', furigana: 'てつづ'),
              FuriText(text: 'きが'),
              FuriText(text: '完', furigana: 'かん', emphasize: true),
              FuriText(text: '了', furigana: '？', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'かんりょう'),
        PhraseAnswer(
            translation: NA.t('ryoukaidesu'),
            phraseParts: [
              FuriText(text: '了', furigana: '？', emphasize: true),
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: 'です！'),
            ],
            answer: 'りょうかい'),
        PhraseAnswer(
            translation: NA.t('uketsukehashuuryoushimashita'),
            phraseParts: [
              FuriText(text: '受付', furigana: 'うけつけ'),
              FuriText(text: 'は'),
              FuriText(text: '終', furigana: 'しゅう', emphasize: true),
              FuriText(text: '了', furigana: '？', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'しゅうりょう'),
      ]),
  Kanji(
      translation: NA.t('庁'),
      kanji: '庁',
      onYomi: 'チョウ',
      kunYomi: 'やくしょ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kishouchounohappyouwomiru'),
            phraseParts: [
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '象', furigana: 'しょう', emphasize: true),
              FuriText(text: '庁', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '発表', furigana: 'はっぴょう'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'きしょうちょう'),
        PhraseAnswer(
            translation: NA.t('kenchoudehataraiteiru'),
            phraseParts: [
              FuriText(text: '県', furigana: 'けん', emphasize: true),
              FuriText(text: '庁', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'いている'),
            ],
            answer: 'けんちょう'),
        PhraseAnswer(
            translation: NA.t('tochoukarafujisangamieru'),
            phraseParts: [
              FuriText(text: '都', furigana: 'と', emphasize: true),
              FuriText(text: '庁', furigana: '？', emphasize: true),
              FuriText(text: 'から'),
              FuriText(text: '富士山', furigana: 'ふじさん'),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'とちょう'),
      ]),
  Kanji(
      translation: NA.t('城'),
      kanji: '城',
      onYomi: 'ジョウ, セイ',
      kunYomi: 'しろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oshirowominiiku'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '城', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'しろ'),
        PhraseAnswer(
            translation: NA.t('oosakajouhaninkigaaru'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお', emphasize: true),
              FuriText(text: '阪', furigana: 'さか', emphasize: true),
              FuriText(text: '城', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '人気', furigana: 'にんき'),
              FuriText(text: 'がある'),
            ],
            answer: 'おおさかじょう'),
        PhraseAnswer(
            translation: NA.t('joukachouwoaruku'),
            phraseParts: [
              FuriText(text: '城', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: '町', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '歩', furigana: 'ある'),
              FuriText(text: 'く'),
            ],
            answer: 'じょうかちょう'),
      ]),
  Kanji(
      translation: NA.t('患'),
      kanji: '患',
      onYomi: 'カン',
      kunYomi: 'わずら(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanjasanwoshinsatsusuru'),
            phraseParts: [
              FuriText(text: '患', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'じゃ', emphasize: true),
              FuriText(text: 'さんを'),
              FuriText(text: '診察', furigana: 'しんさつ'),
              FuriText(text: 'する'),
            ],
            answer: 'かんじゃ'),
        PhraseAnswer(
            translation: NA.t('kyuukangahakobaretekita'),
            phraseParts: [
              FuriText(text: '急', furigana: 'きゅう', emphasize: true),
              FuriText(text: '患', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '運', furigana: 'はこ'),
              FuriText(text: 'ばれてきた'),
            ],
            answer: 'きゅうかん'),
        PhraseAnswer(
            translation: NA.t('iwowazuratteiru'),
            phraseParts: [
              FuriText(text: '胃', furigana: 'い'),
              FuriText(text: 'を'),
              FuriText(text: '患', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'わずらって'),
      ]),
  Kanji(
      translation: NA.t('層'),
      kanji: '層',
      onYomi: 'ソウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sansounokeekiwotsukuru'),
            phraseParts: [
              FuriText(text: '三', furigana: 'さん'),
              FuriText(text: '層', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ケーキ', furigana: 'cake'),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'そう'),
        PhraseAnswer(
            translation: NA.t('kousoubiruganarandeiru'),
            phraseParts: [
              FuriText(text: '高', furigana: 'こう', emphasize: true),
              FuriText(text: '層', furigana: '？', emphasize: true),
              FuriText(text: 'ビル', furigana: 'building'),
              FuriText(text: 'が'),
              FuriText(text: '並', furigana: 'なら'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'こうそう'),
        PhraseAnswer(
            translation: NA.t('wakaidokushasounininkigaaru'),
            phraseParts: [
              FuriText(text: '若', furigana: 'わか'),
              FuriText(text: 'い'),
              FuriText(text: '読', furigana: 'どく', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: '層', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '人気', furigana: 'にんき'),
              FuriText(text: 'がある'),
            ],
            answer: 'どくしゃそう'),
      ]),
  Kanji(
      translation: NA.t('版'),
      kanji: '版',
      onYomi: 'ハン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('honwoshuppansuru'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '版', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しゅっぱん'),
        PhraseAnswer(
            translation: NA.t('atarashiihangadeta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '版', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'はん'),
        PhraseAnswer(
            translation: NA.t('genteibanwoyoyakushita'),
            phraseParts: [
              FuriText(text: '限', furigana: 'げん', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: '版', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '予約', furigana: 'よやく'),
              FuriText(text: 'した'),
            ],
            answer: 'げんていばん'),
      ]),
  Kanji(
      translation: NA.t('令'),
      kanji: '令',
      onYomi: 'レイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bukanimeireisuru'),
            phraseParts: [
              FuriText(text: '部下', furigana: 'ぶか'),
              FuriText(text: 'に'),
              FuriText(text: '命', furigana: 'めい', emphasize: true),
              FuriText(text: '令', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'めいれい'),
        PhraseAnswer(
            translation: NA.t('reiwahanisenjuukyuunennihajimatta'),
            phraseParts: [
              FuriText(text: '令', furigana: '？', emphasize: true),
              FuriText(text: '和', furigana: 'わ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '2019', furigana: 'にせんじゅうきゅう'),
              FuriText(text: '年', furigana: 'ねん'),
              FuriText(text: 'に'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'まった'),
            ],
            answer: 'れいわ'),
        PhraseAnswer(
            translation: NA.t('goureiniawaseteugoku'),
            phraseParts: [
              FuriText(text: '号', furigana: 'ごう', emphasize: true),
              FuriText(text: '令', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'わせて'),
              FuriText(text: '動', furigana: 'うご'),
              FuriText(text: 'く'),
            ],
            answer: 'ごうれい'),
      ]),
  Kanji(
      translation: NA.t('角'),
      kanji: '角',
      onYomi: 'カク',
      kunYomi: 'かど, つの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsuginokadowomiginimagaru'),
            phraseParts: [
              FuriText(text: '次', furigana: 'つぎ'),
              FuriText(text: 'の'),
              FuriText(text: '角', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '右', furigana: 'みぎ'),
              FuriText(text: 'に'),
              FuriText(text: '曲', furigana: 'ま'),
              FuriText(text: 'がる'),
            ],
            answer: 'かど'),
        PhraseAnswer(
            translation: NA.t('sankakunoonigiriwotsukuru'),
            phraseParts: [
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '角', furigana: '？', emphasize: true),
              FuriText(text: 'のおにぎりを'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'さんかく'),
        PhraseAnswer(
            translation: NA.t('shikanotsunohaookii'),
            phraseParts: [
              FuriText(text: '鹿', furigana: 'しか'),
              FuriText(text: 'の'),
              FuriText(text: '角', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'つの'),
      ]),
  Kanji(
      translation: NA.t('絡'),
      kanji: '絡',
      onYomi: 'ラク',
      kunYomi: 'から(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atoderenrakushimasu'),
            phraseParts: [
              FuriText(text: '後', furigana: 'あと'),
              FuriText(text: 'で'),
              FuriText(text: '連', furigana: 'れん', emphasize: true),
              FuriText(text: '絡', furigana: '？', emphasize: true),
              FuriText(text: 'します'),
            ],
            answer: 'れんらく'),
        PhraseAnswer(
            translation: NA.t('itogakaramatta'),
            phraseParts: [
              FuriText(text: '糸', furigana: 'いと'),
              FuriText(text: 'が'),
              FuriText(text: '絡', furigana: '？', emphasize: true),
              FuriText(text: 'まった', emphasize: true),
            ],
            answer: 'からまった'),
        PhraseAnswer(
            translation: NA.t('yottahitonikaramareta'),
            phraseParts: [
              FuriText(text: '酔', furigana: 'よ'),
              FuriText(text: 'った'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'に'),
              FuriText(text: '絡', furigana: '？', emphasize: true),
              FuriText(text: 'まれた', emphasize: true),
            ],
            answer: 'からまれた'),
      ]),
  Kanji(
      translation: NA.t('損'),
      kanji: '損',
      onYomi: 'ソン',
      kunYomi: 'そこ(なう)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kabudesonwoshita'),
            phraseParts: [
              FuriText(text: '株', furigana: 'かぶ'),
              FuriText(text: 'で'),
              FuriText(text: '損', furigana: '？', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'そん'),
        PhraseAnswer(
            translation: NA.t('kaishagasonshitsuwodashita'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '損', furigana: '？', emphasize: true),
              FuriText(text: '失', furigana: 'しつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'した'),
            ],
            answer: 'そんしつ'),
        PhraseAnswer(
            translation: NA.t('denshaninorisokonatta'),
            phraseParts: [
              FuriText(text: '電車', furigana: 'でんしゃ'),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'り'),
              FuriText(text: '損', furigana: '？', emphasize: true),
              FuriText(text: 'なった', emphasize: true),
            ],
            answer: 'そこなった'),
      ]),
  Kanji(
      translation: NA.t('募'),
      kanji: '募',
      onYomi: 'ボ',
      kunYomi: 'つの(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('arubaitowoboshuushiteiru'),
            phraseParts: [
              FuriText(text: 'アルバイト', furigana: 'part-time job'),
              FuriText(text: 'を'),
              FuriText(text: '募', furigana: '？', emphasize: true),
              FuriText(text: '集', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'ぼしゅう'),
        PhraseAnswer(
            translation: NA.t('bokinnikyouryokusuru'),
            phraseParts: [
              FuriText(text: '募', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '協力', furigana: 'きょうりょく'),
              FuriText(text: 'する'),
            ],
            answer: 'ぼきん'),
        PhraseAnswer(
            translation: NA.t('konkuurunioubosuru'),
            phraseParts: [
              FuriText(text: 'コンクール', furigana: 'contest'),
              FuriText(text: 'に'),
              FuriText(text: '応', furigana: 'おう', emphasize: true),
              FuriText(text: '募', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'おうぼ'),
      ]),
  Kanji(
      translation: NA.t('裏'),
      kanji: '裏',
      onYomi: 'リ',
      kunYomi: 'うら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaminouranikaku'),
            phraseParts: [
              FuriText(text: '紙', furigana: 'かみ'),
              FuriText(text: 'の'),
              FuriText(text: '裏', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'うら'),
        PhraseAnswer(
            translation: NA.t('tomodachiniuragirareta'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'に'),
              FuriText(text: '裏', furigana: '？', emphasize: true),
              FuriText(text: '切', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'られた', emphasize: true),
            ],
            answer: 'うらぎられた'),
        PhraseAnswer(
            translation: NA.t('uraguchikarahaittekudasai'),
            phraseParts: [
              FuriText(text: '裏', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'ぐち', emphasize: true),
              FuriText(text: 'から'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'ってください'),
            ],
            answer: 'うらぐち'),
      ]),
  Kanji(
      translation: NA.t('仏'),
      kanji: '仏',
      onYomi: 'ブツ',
      kunYomi: 'ほとけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('teranobutsuzouwomiru'),
            phraseParts: [
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'の'),
              FuriText(text: '仏', furigana: '？', emphasize: true),
              FuriText(text: '像', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'ぶつぞう'),
        PhraseAnswer(
            translation: NA.t('bukkyounitsuitemanabu'),
            phraseParts: [
              FuriText(text: '仏', furigana: '？', emphasize: true),
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: 'について'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'ぶっきょう'),
        PhraseAnswer(
            translation: NA.t('naranodaibutsuhaookii'),
            phraseParts: [
              FuriText(text: '奈良', furigana: 'なら'),
              FuriText(text: 'の'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '仏', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'だいぶつ'),
      ]),
  Kanji(
      translation: NA.t('績'),
      kanji: '績',
      onYomi: 'セキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gakkounoseisekigaii'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '成', furigana: 'せい', emphasize: true),
              FuriText(text: '績', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'せいせき'),
        PhraseAnswer(
            translation: NA.t('kaishanogyousekigaagatta'),
            phraseParts: [
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'の'),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: '績', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'ぎょうせき'),
        PhraseAnswer(
            translation: NA.t('konokaishahajissekigaaru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'は'),
              FuriText(text: '実', furigana: 'じっ', emphasize: true),
              FuriText(text: '績', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'じっせき'),
      ]),
  Kanji(
      translation: NA.t('築'),
      kanji: '築',
      onYomi: 'チク',
      kunYomi: 'きず(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kenchikunobenkyouwosuru'),
            phraseParts: [
              FuriText(text: '建', furigana: 'けん', emphasize: true),
              FuriText(text: '築', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'をする'),
            ],
            answer: 'けんちく'),
        PhraseAnswer(
            translation: NA.t('shinraikankeiwokizuku'),
            phraseParts: [
              FuriText(text: '信頼関係', furigana: 'しんらいかんけい'),
              FuriText(text: 'を'),
              FuriText(text: '築', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'きずく'),
        PhraseAnswer(
            translation: NA.t('shinchikunoiewokatta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '築', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'しんちく'),
      ]),
  Kanji(
      translation: NA.t('貨'),
      kanji: '貨',
      onYomi: 'カ',
      kunYomi: 'たから',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsuukahayuurodesu'),
            phraseParts: [
              FuriText(text: '通', furigana: 'つう', emphasize: true),
              FuriText(text: '貨', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: 'ユーロ', furigana: 'euro'),
              FuriText(text: 'です'),
            ],
            answer: 'つうか'),
        PhraseAnswer(
            translation: NA.t('zakkayadekoppuwokau'),
            phraseParts: [
              FuriText(text: '雑', furigana: 'ざっ', emphasize: true),
              FuriText(text: '貨', furigana: '？', emphasize: true),
              FuriText(text: '屋', furigana: 'や'),
              FuriText(text: 'で'),
              FuriText(text: 'コップ', furigana: 'cup'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ざっか'),
        PhraseAnswer(
            translation: NA.t('kamotsuresshagatooru'),
            phraseParts: [
              FuriText(text: '貨', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'もつ', emphasize: true),
              FuriText(text: '列車', furigana: 'れっしゃ'),
              FuriText(text: 'が'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'る'),
            ],
            answer: 'かもつ'),
      ]),
  Kanji(
      translation: NA.t('混'),
      kanji: '混',
      onYomi: 'コン',
      kunYomi: 'ま(ぜる), ま(じる), こ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyuujitsuhamichigakomu'),
            phraseParts: [
              FuriText(text: '休日', furigana: 'きゅうじつ'),
              FuriText(text: 'は'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'が'),
              FuriText(text: '混', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'こむ'),
        PhraseAnswer(
            translation: NA.t('tamagotosatouwomazeru'),
            phraseParts: [
              FuriText(text: '卵', furigana: 'たまご'),
              FuriText(text: 'と'),
              FuriText(text: '砂糖', furigana: 'さとう'),
              FuriText(text: 'を'),
              FuriText(text: '混', furigana: '？', emphasize: true),
              FuriText(text: 'ぜる', emphasize: true),
            ],
            answer: 'まぜる'),
        PhraseAnswer(
            translation: NA.t('ekigakonzatsushiteiru'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'が'),
              FuriText(text: '混', furigana: '？', emphasize: true),
              FuriText(text: '雑', furigana: 'ざつ', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'こんざつ'),
      ]),
  Kanji(
      translation: NA.t('昇'),
      kanji: '昇',
      onYomi: 'ショウ',
      kunYomi: 'のぼ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('asahiganoboru'),
            phraseParts: [
              FuriText(text: '朝日', furigana: 'あさひ'),
              FuriText(text: 'が'),
              FuriText(text: '昇', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'のぼる'),
        PhraseAnswer(
            translation: NA.t('kachounishoushinshita'),
            phraseParts: [
              FuriText(text: '課長', furigana: 'かちょう'),
              FuriText(text: 'に'),
              FuriText(text: '昇', furigana: '？', emphasize: true),
              FuriText(text: '進', furigana: 'しん', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しょうしん'),
        PhraseAnswer(
            translation: NA.t('kiongajoushoushiteiru'),
            phraseParts: [
              FuriText(text: '気温', furigana: 'きおん'),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'じょう', emphasize: true),
              FuriText(text: '昇', furigana: '？', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'じょうしょう'),
      ]),
  Kanji(
      translation: NA.t('池'),
      kanji: '池',
      onYomi: 'チ',
      kunYomi: 'いけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kouennoikenisakanagairu'),
            phraseParts: [
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'の'),
              FuriText(text: '池', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '魚', furigana: 'さかな'),
              FuriText(text: 'がいる'),
            ],
            answer: 'いけ'),
        PhraseAnswer(
            translation: NA.t('denchigakireta'),
            phraseParts: [
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: '池', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'れた'),
            ],
            answer: 'でんち'),
        PhraseAnswer(
            translation: NA.t('ikebukurodeeigawomiru'),
            phraseParts: [
              FuriText(text: '池', furigana: '？', emphasize: true),
              FuriText(text: '袋', furigana: 'ぶくろ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '映画', furigana: 'えいが'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'いけぶくろ'),
      ]),
  Kanji(
      translation: NA.t('血'),
      kanji: '血',
      onYomi: 'ケツ',
      kunYomi: 'ち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanakarachigadeta'),
            phraseParts: [
              FuriText(text: '鼻', furigana: 'はな'),
              FuriText(text: 'から'),
              FuriText(text: '血', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'ち'),
        PhraseAnswer(
            translation: NA.t('ketsuekikensawoukeru'),
            phraseParts: [
              FuriText(text: '血', furigana: '？', emphasize: true),
              FuriText(text: '液', furigana: 'えき', emphasize: true),
              FuriText(text: '検査', furigana: 'けんさ'),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'けつえき'),
        PhraseAnswer(
            translation: NA.t('shukketsugatomaranai'),
            phraseParts: [
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '血', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'まらない'),
            ],
            answer: 'しゅっけつ'),
      ]),
  Kanji(
      translation: NA.t('温'),
      kanji: '温',
      onYomi: 'オン',
      kunYomi: 'あたた(かい), ぬく',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('suupuwoatatameru'),
            phraseParts: [
              FuriText(text: 'スープ', furigana: 'soup'),
              FuriText(text: 'を'),
              FuriText(text: '温', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'あたためる'),
        PhraseAnswer(
            translation: NA.t('kyounokionhasanjuudoda'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'の'),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: '温', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '三十度', furigana: 'さんじゅうど'),
              FuriText(text: 'だ'),
            ],
            answer: 'きおん'),
        PhraseAnswer(
            translation: NA.t('atatakaiochaganomitai'),
            phraseParts: [
              FuriText(text: '温', furigana: '？', emphasize: true),
              FuriText(text: 'かい', emphasize: true),
              FuriText(text: 'お'),
              FuriText(text: '茶', furigana: 'ちゃ'),
              FuriText(text: 'が'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'みたい'),
            ],
            answer: 'あたたかい'),
      ]),
  Kanji(
      translation: NA.t('季'),
      kanji: '季',
      onYomi: 'キ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukinakisetsuhaitsudesuka'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '季', furigana: '？', emphasize: true),
              FuriText(text: '節', furigana: 'せつ', emphasize: true),
              FuriText(text: 'はいつですか？'),
            ],
            answer: 'きせつ'),
        PhraseAnswer(
            translation: NA.t('nihonnihashikigaaru'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'には'),
              FuriText(text: '四', furigana: 'し', emphasize: true),
              FuriText(text: '季', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'しき'),
        PhraseAnswer(
            translation: NA.t('ukigahajimatta'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'う', emphasize: true),
              FuriText(text: '季', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'まった'),
            ],
            answer: 'うき'),
      ]),
  Kanji(
      translation: NA.t('星'),
      kanji: '星',
      onYomi: 'セイ',
      kunYomi: 'ほし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yozoranihoshigamieru'),
            phraseParts: [
              FuriText(text: '夜空', furigana: 'よぞら'),
              FuriText(text: 'に'),
              FuriText(text: '星', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'ほし'),
        PhraseAnswer(
            translation: NA.t('kaseiniittemitai'),
            phraseParts: [
              FuriText(text: '火', furigana: 'か', emphasize: true),
              FuriText(text: '星', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'ってみたい'),
            ],
            answer: 'かせい'),
        PhraseAnswer(
            translation: NA.t('nagareboshininegaiwokakeru'),
            phraseParts: [
              FuriText(text: '流', furigana: 'なが', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: '星', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '願', furigana: 'ねが'),
              FuriText(text: 'いをかける'),
            ],
            answer: 'ながれぼし'),
      ]),
  Kanji(
      translation: NA.t('永'),
      kanji: '永',
      onYomi: 'エイ',
      kunYomi: 'なが(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('eiennikimiwoaisuru'),
            phraseParts: [
              FuriText(text: '永', furigana: '？', emphasize: true),
              FuriText(text: '遠', furigana: 'えん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '君', furigana: 'きみ'),
              FuriText(text: 'を'),
              FuriText(text: '愛', furigana: 'あい'),
              FuriText(text: 'する'),
            ],
            answer: 'えいえん'),
        PhraseAnswer(
            translation: NA.t('kokonieijuushitai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '永', furigana: '？', emphasize: true),
              FuriText(text: '住', furigana: 'じゅう', emphasize: true),
              FuriText(text: 'したい'),
            ],
            answer: 'えいじゅう'),
        PhraseAnswer(
            translation: NA.t('sofuhanagainemurinitsuita'),
            phraseParts: [
              FuriText(text: '祖父', furigana: 'そふ'),
              FuriText(text: 'は'),
              FuriText(text: '永', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '眠', furigana: 'ねむ'),
              FuriText(text: 'りについた'),
            ],
            answer: 'ながい'),
      ]),
  Kanji(
      translation: NA.t('著'),
      kanji: '著',
      onYomi: 'チョ, チャク',
      kunYomi: 'あらわ(す), いちじる(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohonnochoshahadaredesuka'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'の'),
              FuriText(text: '著', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '誰', furigana: 'だれ'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'ちょしゃ'),
        PhraseAnswer(
            translation: NA.t('karehachomeinasakkadesu'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '著', furigana: '？', emphasize: true),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '作家', furigana: 'さっか'),
              FuriText(text: 'です'),
            ],
            answer: 'ちょめい'),
        PhraseAnswer(
            translation: NA.t('chosakukenwomamoru'),
            phraseParts: [
              FuriText(text: '著', furigana: '？', emphasize: true),
              FuriText(text: '作', furigana: 'さく', emphasize: true),
              FuriText(text: '権', furigana: 'けん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'ちょさくけん'),
      ]),
  Kanji(
      translation: NA.t('誌'),
      kanji: '誌',
      onYomi: 'シ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sukinazasshiwoyomu'),
            phraseParts: [
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きな'),
              FuriText(text: '雑', furigana: 'ざっ', emphasize: true),
              FuriText(text: '誌', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'ざっし'),
        PhraseAnswer(
            translation: NA.t('mangashuukanshiwokau'),
            phraseParts: [
              FuriText(text: '漫画', furigana: 'まんが'),
              FuriText(text: '週', furigana: 'しゅう', emphasize: true),
              FuriText(text: '刊', furigana: 'かん', emphasize: true),
              FuriText(text: '誌', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'しゅうかんし'),
        PhraseAnswer(
            translation: NA.t('shimennishashinganotta'),
            phraseParts: [
              FuriText(text: '誌', furigana: '？', emphasize: true),
              FuriText(text: '面', furigana: 'めん', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'が'),
              FuriText(text: '載', furigana: 'の'),
              FuriText(text: 'った'),
            ],
            answer: 'しめん'),
      ]),
  Kanji(
      translation: NA.t('庫'),
      kanji: '庫',
      onYomi: 'コ, ク',
      kunYomi: 'くら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('reizoukogakarappoda'),
            phraseParts: [
              FuriText(text: '冷', furigana: 'れい', emphasize: true),
              FuriText(text: '蔵', furigana: 'ぞう', emphasize: true),
              FuriText(text: '庫', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '空', furigana: 'から'),
              FuriText(text: 'っぽだ'),
            ],
            answer: 'れいぞうこ'),
        PhraseAnswer(
            translation: NA.t('shakonikurumawoireru'),
            phraseParts: [
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: '庫', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'しゃこ'),
        PhraseAnswer(
            translation: NA.t('kinkonishoruiwoshimau'),
            phraseParts: [
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: '庫', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '書類', furigana: 'しょるい'),
              FuriText(text: 'をしまう'),
            ],
            answer: 'きんこ'),
      ]),
  Kanji(
      translation: NA.t('刊'),
      kanji: '刊',
      onYomi: 'カン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maiasachoukanwoyomu'),
            phraseParts: [
              FuriText(text: '毎朝', furigana: 'まいあさ'),
              FuriText(text: '朝', furigana: 'ちょう', emphasize: true),
              FuriText(text: '刊', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'ちょうかん'),
        PhraseAnswer(
            translation: NA.t('shuukanmangawoyomu'),
            phraseParts: [
              FuriText(text: '週', furigana: 'しゅう', emphasize: true),
              FuriText(text: '刊', furigana: '？', emphasize: true),
              FuriText(text: 'マンガ', furigana: 'manga'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'しゅうかん'),
        PhraseAnswer(
            translation: NA.t('shinkangahatsubaisareta'),
            phraseParts: [
              FuriText(text: '新', furigana: 'しん', emphasize: true),
              FuriText(text: '刊', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '発売', furigana: 'はつばい'),
              FuriText(text: 'された'),
            ],
            answer: 'しんかん'),
      ]),
  Kanji(
      translation: NA.t('像'),
      kanji: '像',
      onYomi: 'ゾウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('miraiwosouzousuru'),
            phraseParts: [
              FuriText(text: '未来', furigana: 'みらい'),
              FuriText(text: 'を'),
              FuriText(text: '想', furigana: 'そう', emphasize: true),
              FuriText(text: '像', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'そうぞう'),
        PhraseAnswer(
            translation: NA.t('kireinaeizoudesune'),
            phraseParts: [
              FuriText(text: 'きれいな'),
              FuriText(text: '映', furigana: 'えい', emphasize: true),
              FuriText(text: '像', furigana: '？', emphasize: true),
              FuriText(text: 'ですね'),
            ],
            answer: 'えいぞう'),
        PhraseAnswer(
            translation: NA.t('jiyuunomegamizouwomita'),
            phraseParts: [
              FuriText(text: '自', furigana: 'じ', emphasize: true),
              FuriText(text: '由', furigana: 'ゆう', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '女', furigana: 'め', emphasize: true),
              FuriText(text: '神', furigana: 'がみ', emphasize: true),
              FuriText(text: '像', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'じゆうのめがみぞう'),
      ]),
  Kanji(
      translation: NA.t('香'),
      kanji: '香',
      onYomi: 'コウ, キョウ',
      kunYomi: 'かお(り)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hananokaorigasuru'),
            phraseParts: [
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'の'),
              FuriText(text: '香', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'がする'),
            ],
            answer: 'かおり'),
        PhraseAnswer(
            translation: NA.t('kousuiwotsukeru'),
            phraseParts: [
              FuriText(text: '香', furigana: '？', emphasize: true),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'こうすい'),
        PhraseAnswer(
            translation: NA.t('okouwotaku'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '香', furigana: '？', emphasize: true),
              FuriText(text: 'をたく'),
            ],
            answer: 'おこう'),
      ]),
  Kanji(
      translation: NA.t('坂'),
      kanji: '坂',
      onYomi: 'ハン',
      kunYomi: 'さか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konosakahakyuuda'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '坂', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'だ'),
            ],
            answer: 'さか'),
        PhraseAnswer(
            translation: NA.t('sakamichiwojitenshadenoboru'),
            phraseParts: [
              FuriText(text: '坂', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'みち', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '自転車', furigana: 'じてんしゃ'),
              FuriText(text: 'で'),
              FuriText(text: '上', furigana: 'のぼ'),
              FuriText(text: 'る'),
            ],
            answer: 'さかみち'),
        PhraseAnswer(
            translation: NA.t('noborizakadetsukareta'),
            phraseParts: [
              FuriText(text: '上', furigana: 'のぼ', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '坂', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '疲', furigana: 'つか'),
              FuriText(text: 'れた'),
            ],
            answer: 'のぼりざか'),
      ]),
  Kanji(
      translation: NA.t('底'),
      kanji: '底',
      onYomi: 'テイ',
      kunYomi: 'そこ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('uminosokowomitai'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'の'),
              FuriText(text: '底', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'たい'),
            ],
            answer: 'そこ'),
        PhraseAnswer(
            translation: NA.t('tetteitekinisoujisuru'),
            phraseParts: [
              FuriText(text: '徹', furigana: 'てっ', emphasize: true),
              FuriText(text: '底', furigana: '？', emphasize: true),
              FuriText(text: '的', furigana: 'てき', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '掃除', furigana: 'そうじ'),
              FuriText(text: 'する'),
            ],
            answer: 'てっていてき'),
        PhraseAnswer(
            translation: NA.t('kaiteitonneruwotooru'),
            phraseParts: [
              FuriText(text: '海', furigana: 'かい', emphasize: true),
              FuriText(text: '底', furigana: '？', emphasize: true),
              FuriText(text: 'トンネル', furigana: 'tunnel'),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'る'),
            ],
            answer: 'かいてい'),
      ]),
  Kanji(
      translation: NA.t('布'),
      kanji: '布',
      onYomi: 'フ',
      kunYomi: 'ぬの, し(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nunodekabanwotsukuru'),
            phraseParts: [
              FuriText(text: '布', furigana: '？', emphasize: true),
              FuriText(text: 'でかばんを'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'ぬの'),
        PhraseAnswer(
            translation: NA.t('saifunisenenshikanai'),
            phraseParts: [
              FuriText(text: '財', furigana: 'さい', emphasize: true),
              FuriText(text: '布', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '千円', furigana: 'せんえん'),
              FuriText(text: 'しかない'),
            ],
            answer: 'さいふ'),
        PhraseAnswer(
            translation: NA.t('moufuwokaketeneru'),
            phraseParts: [
              FuriText(text: '毛', furigana: 'もう', emphasize: true),
              FuriText(text: '布', furigana: '？', emphasize: true),
              FuriText(text: 'をかけて'),
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'る'),
            ],
            answer: 'もうふ'),
      ]),
  Kanji(
      translation: NA.t('寺'),
      kanji: '寺',
      onYomi: 'ジ',
      kunYomi: 'てら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyoutonihaoteragaooi'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: 'には'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '寺', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'おてら'),
        PhraseAnswer(
            translation: NA.t('toudaijinodaibutsuwomiru'),
            phraseParts: [
              FuriText(text: '東', furigana: 'とう', emphasize: true),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '寺', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '大仏', furigana: 'だいぶつ'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'とうだいじ'),
        PhraseAnswer(
            translation: NA.t('jiinwomegurutabiwosuru'),
            phraseParts: [
              FuriText(text: '寺', furigana: '？', emphasize: true),
              FuriText(text: '院', furigana: 'いん', emphasize: true),
              FuriText(text: 'をめぐる'),
              FuriText(text: '旅', furigana: 'たび'),
              FuriText(text: 'をする'),
            ],
            answer: 'じいん'),
      ]),
  Kanji(
      translation: NA.t('宇'),
      kanji: '宇',
      onYomi: 'ウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('uchuuniikitai'),
            phraseParts: [
              FuriText(text: '宇', furigana: '？', emphasize: true),
              FuriText(text: '宙', furigana: 'ちゅう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'うちゅう'),
        PhraseAnswer(
            translation: NA.t('uchuujinhairutoomou'),
            phraseParts: [
              FuriText(text: '宇', furigana: '？', emphasize: true),
              FuriText(text: '宙', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'はいると'),
              FuriText(text: '思', furigana: 'おも'),
              FuriText(text: 'う？'),
            ],
            answer: 'うちゅうじん'),
        PhraseAnswer(
            translation: NA.t('uchuuhikoushininaru'),
            phraseParts: [
              FuriText(text: '宇', furigana: '？', emphasize: true),
              FuriText(text: '宙', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '飛行士', furigana: 'ひこうし'),
              FuriText(text: 'になる'),
            ],
            answer: 'うちゅう'),
      ]),
  Kanji(
      translation: NA.t('巨'),
      kanji: '巨',
      onYomi: 'キョ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kyodainakigaaru'),
            phraseParts: [
              FuriText(text: '巨', furigana: '？', emphasize: true),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'がある'),
            ],
            answer: 'きょだい'),
        PhraseAnswer(
            translation: NA.t('kyojinfandesu'),
            phraseParts: [
              FuriText(text: '巨', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'じん', emphasize: true),
              FuriText(text: 'ファン', furigana: 'fan'),
              FuriText(text: 'です'),
            ],
            answer: 'きょじん'),
        PhraseAnswer(
            translation: NA.t('kyogakunoshakkingaaru'),
            phraseParts: [
              FuriText(text: '巨', furigana: '？', emphasize: true),
              FuriText(text: '額', furigana: 'がく', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '借金', furigana: 'しゃっきん'),
              FuriText(text: 'がある'),
            ],
            answer: 'きょがく'),
      ]),
  Kanji(
      translation: NA.t('震'),
      kanji: '震',
      onYomi: 'シン',
      kunYomi: 'ふる(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ookiijishingaatta'),
            phraseParts: [
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
              FuriText(text: '地', furigana: 'じ', emphasize: true),
              FuriText(text: '震', furigana: '？', emphasize: true),
              FuriText(text: 'があった'),
            ],
            answer: 'じしん'),
        PhraseAnswer(
            translation: NA.t('samukutekaradagafurueru'),
            phraseParts: [
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'くて'),
              FuriText(text: '体', furigana: 'からだ'),
              FuriText(text: 'が'),
              FuriText(text: '震', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'ふるえる'),
        PhraseAnswer(
            translation: NA.t('shindohagodeshita'),
            phraseParts: [
              FuriText(text: '震', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '五', furigana: 'ご'),
              FuriText(text: 'でした'),
            ],
            answer: 'しんど'),
      ]),
  Kanji(
      translation: NA.t('希'),
      kanji: '希',
      onYomi: 'キ',
      kunYomi: 'まれ, こいねが(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mirainikibouwomotsu'),
            phraseParts: [
              FuriText(text: '未来', furigana: 'みらい'),
              FuriText(text: 'に'),
              FuriText(text: '希', furigana: '？', emphasize: true),
              FuriText(text: '望', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: 'も'),
              FuriText(text: 'つ'),
            ],
            answer: 'きぼう'),
        PhraseAnswer(
            translation: NA.t('kibounojikanhaarimasuka'),
            phraseParts: [
              FuriText(text: '希', furigana: '？', emphasize: true),
              FuriText(text: '望', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '時間', furigana: 'じかん'),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'きぼう'),
        PhraseAnswer(
            translation: NA.t('ensanwokishakusuru'),
            phraseParts: [
              FuriText(text: '塩酸', furigana: 'えんさん'),
              FuriText(text: 'を'),
              FuriText(text: '希', furigana: '？', emphasize: true),
              FuriText(text: '釈', furigana: 'しゃく', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きしゃく'),
      ]),
  Kanji(
      translation: NA.t('触'),
      kanji: '触',
      onYomi: 'ショク',
      kunYomi: 'ふ(れる), さわ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakuhinnisawaranaidekudasai'),
            phraseParts: [
              FuriText(text: '作品', furigana: 'さくひん'),
              FuriText(text: 'に'),
              FuriText(text: '触', furigana: '？', emphasize: true),
              FuriText(text: 'らないで', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'さわらないで'),
        PhraseAnswer(
            translation: NA.t('tegafureta'),
            phraseParts: [
              FuriText(text: '手', furigana: 'て'),
              FuriText(text: 'が'),
              FuriText(text: '触', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'ふれた'),
        PhraseAnswer(
            translation: NA.t('kurumanosesshokujikogaatta'),
            phraseParts: [
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'の'),
              FuriText(text: '接', furigana: 'せっ', emphasize: true),
              FuriText(text: '触', furigana: '？', emphasize: true),
              FuriText(text: '事故', furigana: 'じこ'),
              FuriText(text: 'があった'),
            ],
            answer: 'せっしょく'),
      ]),
  Kanji(
      translation: NA.t('依'),
      kanji: '依',
      onYomi: 'イ, エ',
      kunYomi: 'よ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senmonkaniiraisuru'),
            phraseParts: [
              FuriText(text: '専門家', furigana: 'せんもんか'),
              FuriText(text: 'に'),
              FuriText(text: '依', furigana: '？', emphasize: true),
              FuriText(text: '頼', furigana: 'らい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いらい'),
        PhraseAnswer(
            translation: NA.t('sumahoniizonshiteiru'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'に'),
              FuriText(text: '依', furigana: '？', emphasize: true),
              FuriText(text: '存', furigana: 'ぞん', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'いぞん'),
        PhraseAnswer(
            translation: NA.t('shigotonoiraigakita'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'の'),
              FuriText(text: '依', furigana: '？', emphasize: true),
              FuriText(text: '頼', furigana: 'らい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'き'),
              FuriText(text: 'た'),
            ],
            answer: 'いらい'),
      ]),
  Kanji(
      translation: NA.t('籍'),
      kanji: '籍',
      onYomi: 'セキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokusekihadokodesuka'),
            phraseParts: [
              FuriText(text: '国', furigana: 'こく', emphasize: true),
              FuriText(text: '籍', furigana: '？', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'こくせき'),
        PhraseAnswer(
            translation: NA.t('shiyakushodekosekiwotoru'),
            phraseParts: [
              FuriText(text: '市役所', furigana: 'しやくしょ'),
              FuriText(text: 'で'),
              FuriText(text: '戸', furigana: 'こ', emphasize: true),
              FuriText(text: '籍', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'る'),
            ],
            answer: 'こせき'),
        PhraseAnswer(
            translation: NA.t('shosekiuribahagokaidesu'),
            phraseParts: [
              FuriText(text: '書', furigana: 'しょ', emphasize: true),
              FuriText(text: '籍', furigana: '？', emphasize: true),
              FuriText(text: '売', furigana: 'う'),
              FuriText(text: 'り'),
              FuriText(text: '場', furigana: 'ば'),
              FuriText(text: 'は'),
              FuriText(text: '五階', furigana: 'ごかい'),
              FuriText(text: 'です'),
            ],
            answer: 'しょせき'),
      ]),
  Kanji(
      translation: NA.t('汚'),
      kanji: '汚',
      onYomi: 'オ',
      kunYomi: 'よご(す), きたな(い), けが(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heyagakitanai'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'が'),
              FuriText(text: '汚', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'きたない'),
        PhraseAnswer(
            translation: NA.t('fukugayogoreta'),
            phraseParts: [
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'が'),
              FuriText(text: '汚', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'よごれた'),
        PhraseAnswer(
            translation: NA.t('taikiosengamondaida'),
            phraseParts: [
              FuriText(text: '大気', furigana: 'たいき'),
              FuriText(text: '汚', furigana: '？', emphasize: true),
              FuriText(text: '染', furigana: 'せん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '問題', furigana: 'もんだい'),
              FuriText(text: 'だ'),
            ],
            answer: 'おせん'),
      ]),
  Kanji(
      translation: NA.t('枚'),
      kanji: '枚',
      onYomi: 'マイ, バイ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kippuwonimaikudasai'),
            phraseParts: [
              FuriText(text: '切符', furigana: 'きっぷ'),
              FuriText(text: 'を'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '枚', furigana: '？', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'にまい'),
        PhraseAnswer(
            translation: NA.t('saragananmaihitsuyoudesuka'),
            phraseParts: [
              FuriText(text: '皿', furigana: 'さら'),
              FuriText(text: 'が'),
              FuriText(text: '何', furigana: 'なん', emphasize: true),
              FuriText(text: '枚', furigana: '？', emphasize: true),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'なんまい'),
        PhraseAnswer(
            translation: NA.t('shashinnomaisuuwokazoeru'),
            phraseParts: [
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'の'),
              FuriText(text: '枚', furigana: '？', emphasize: true),
              FuriText(text: '数', furigana: 'すう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '数', furigana: 'かぞ'),
              FuriText(text: 'える'),
            ],
            answer: 'まいすう'),
      ]),
  Kanji(
      translation: NA.t('複'),
      kanji: '複',
      onYomi: 'フク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konochizuhafukuzatsuda'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '地図', furigana: 'ちず'),
              FuriText(text: 'は'),
              FuriText(text: '複', furigana: '？', emphasize: true),
              FuriText(text: '雑', furigana: 'ざつ', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'ふくざつ'),
        PhraseAnswer(
            translation: NA.t('kagiwofukuseisuru'),
            phraseParts: [
              FuriText(text: '鍵', furigana: 'かぎ'),
              FuriText(text: 'を'),
              FuriText(text: '複', furigana: '？', emphasize: true),
              FuriText(text: '製', furigana: 'せい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ふくせい'),
        PhraseAnswer(
            translation: NA.t('fukusuunohitogamiteita'),
            phraseParts: [
              FuriText(text: '複', furigana: '？', emphasize: true),
              FuriText(text: '数', furigana: 'すう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'ていた'),
            ],
            answer: 'ふくすう'),
      ]),
  Kanji(
      translation: NA.t('郵'),
      kanji: '郵',
      onYomi: 'ユウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yuubinkyokuhadokodesuka'),
            phraseParts: [
              FuriText(text: '郵', furigana: '？', emphasize: true),
              FuriText(text: '便', furigana: 'びん', emphasize: true),
              FuriText(text: '局', furigana: 'きょく', emphasize: true),
              FuriText(text: 'はどこですか？'),
            ],
            answer: 'ゆうびんきょく'),
        PhraseAnswer(
            translation: NA.t('shoruiwoyuusousuru'),
            phraseParts: [
              FuriText(text: '書類', furigana: 'しょるい'),
              FuriText(text: 'を'),
              FuriText(text: '郵', furigana: '？', emphasize: true),
              FuriText(text: '送', furigana: 'そう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ゆうそう'),
        PhraseAnswer(
            translation: NA.t('yuubinbangouwooshietekudasai'),
            phraseParts: [
              FuriText(text: '郵', furigana: '？', emphasize: true),
              FuriText(text: '便', furigana: 'びん', emphasize: true),
              FuriText(text: '番号', furigana: 'ばんごう'),
              FuriText(text: 'を'),
              FuriText(text: '教', furigana: 'おし'),
              FuriText(text: 'えてください'),
            ],
            answer: 'ゆうびん'),
      ]),
  Kanji(
      translation: NA.t('仲'),
      kanji: '仲',
      onYomi: 'チュウ',
      kunYomi: 'なか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('futarihanakagaii'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'は'),
              FuriText(text: '仲', furigana: '？', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'なか'),
        PhraseAnswer(
            translation: NA.t('tomodachitonakanaorishita'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'と'),
              FuriText(text: '仲', furigana: '？', emphasize: true),
              FuriText(text: '直', furigana: 'なお', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'なかなおり'),
        PhraseAnswer(
            translation: NA.t('shigotononakamatonominiiku'),
            phraseParts: [
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'の'),
              FuriText(text: '仲', furigana: '？', emphasize: true),
              FuriText(text: '間', furigana: 'ま', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'みに'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'なかま'),
      ]),
  Kanji(
      translation: NA.t('栄'),
      kanji: '栄',
      onYomi: 'エイ',
      kunYomi: 'さか(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('eiyounoarutabemono'),
            phraseParts: [
              FuriText(text: '栄', furigana: '？', emphasize: true),
              FuriText(text: '養', furigana: 'よう', emphasize: true),
              FuriText(text: 'のある'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べ'),
              FuriText(text: '物', furigana: 'もの'),
            ],
            answer: 'えいよう'),
        PhraseAnswer(
            translation: NA.t('konomachihamukashisakaeteita'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'は'),
              FuriText(text: '昔', furigana: 'むかし'),
              FuriText(text: '栄', furigana: '？', emphasize: true),
              FuriText(text: 'えて', emphasize: true),
              FuriText(text: 'いた'),
            ],
            answer: 'さかえて'),
        PhraseAnswer(
            translation: NA.t('yuushounoeikouwotsukamu'),
            phraseParts: [
              FuriText(text: '優勝', furigana: 'ゆうしょう'),
              FuriText(text: 'の'),
              FuriText(text: '栄', furigana: '？', emphasize: true),
              FuriText(text: '光', furigana: 'こう', emphasize: true),
              FuriText(text: 'をつかむ'),
            ],
            answer: 'えいこう'),
      ]),
  Kanji(
      translation: NA.t('札'),
      kanji: '札',
      onYomi: 'サツ',
      kunYomi: 'ふだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ichimanensatsushikanai'),
            phraseParts: [
              FuriText(text: '一万円', furigana: 'いちまんえん'),
              FuriText(text: '札', furigana: '？', emphasize: true),
              FuriText(text: 'しかない'),
            ],
            answer: 'さつ'),
        PhraseAnswer(
            translation: NA.t('nafudawotsuketekudasai'),
            phraseParts: [
              FuriText(text: '名', furigana: 'な', emphasize: true),
              FuriText(text: '札', furigana: '？', emphasize: true),
              FuriText(text: 'をつけてください'),
            ],
            answer: 'なふだ'),
        PhraseAnswer(
            translation: NA.t('kaisatsuguchidematteimasu'),
            phraseParts: [
              FuriText(text: '改', furigana: 'かい', emphasize: true),
              FuriText(text: '札', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'ぐち', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '待', furigana: 'ま'),
              FuriText(text: 'っています'),
            ],
            answer: 'かいさつぐち'),
      ]),
  Kanji(
      translation: NA.t('板'),
      kanji: '板',
      onYomi: 'ハン, バン',
      kunYomi: 'いた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseigakokubannijiwokaku'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'が'),
              FuriText(text: '黒', furigana: 'こく', emphasize: true),
              FuriText(text: '板', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '字', furigana: 'じ'),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'こくばん'),
        PhraseAnswer(
            translation: NA.t('itadetanawotsukuru'),
            phraseParts: [
              FuriText(text: '板', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '棚', furigana: 'たな'),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'いた'),
        PhraseAnswer(
            translation: NA.t('misenokanbanwomitsuketa'),
            phraseParts: [
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'の'),
              FuriText(text: '看', furigana: 'かん', emphasize: true),
              FuriText(text: '板', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'つけた'),
            ],
            answer: 'かんばん'),
      ]),
  Kanji(
      translation: NA.t('骨'),
      kanji: '骨',
      onYomi: 'コツ',
      kunYomi: 'ほね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakananohoneganodonisasatta'),
            phraseParts: [
              FuriText(text: '魚', furigana: 'さかな'),
              FuriText(text: 'の'),
              FuriText(text: '骨', furigana: '？', emphasize: true),
              FuriText(text: 'がのどに'),
              FuriText(text: '刺', furigana: 'さ'),
              FuriText(text: 'さった'),
            ],
            answer: 'ほね'),
        PhraseAnswer(
            translation: NA.t('ashinohonegaoreta'),
            phraseParts: [
              FuriText(text: '足', furigana: 'あし'),
              FuriText(text: 'の'),
              FuriText(text: '骨', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '折', furigana: 'お'),
              FuriText(text: 'れた'),
            ],
            answer: 'ほね'),
        PhraseAnswer(
            translation: NA.t('udewokossetsushita'),
            phraseParts: [
              FuriText(text: '腕', furigana: 'うで'),
              FuriText(text: 'を'),
              FuriText(text: '骨', furigana: '？', emphasize: true),
              FuriText(text: '折', furigana: 'せつ', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'こっせつ'),
      ]),
  Kanji(
      translation: NA.t('傾'),
      kanji: '傾',
      onYomi: 'ケイ',
      kunYomi: 'かたむ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('egakatamuiteiru'),
            phraseParts: [
              FuriText(text: '絵', furigana: 'え'),
              FuriText(text: 'が'),
              FuriText(text: '傾', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'かたむいて'),
        PhraseAnswer(
            translation: NA.t('keishagakyuunamichi'),
            phraseParts: [
              FuriText(text: '傾', furigana: '？', emphasize: true),
              FuriText(text: '斜', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'な'),
              FuriText(text: '道', furigana: 'みち'),
            ],
            answer: 'けいしゃ'),
        PhraseAnswer(
            translation: NA.t('saikinnokeikouwoshiraberu'),
            phraseParts: [
              FuriText(text: '最近', furigana: 'さいきん'),
              FuriText(text: 'の'),
              FuriText(text: '傾', furigana: '？', emphasize: true),
              FuriText(text: '向', furigana: 'こう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'けいこう'),
      ]),
  Kanji(
      translation: NA.t('届'),
      kanji: '届',
      onYomi: 'カイ',
      kunYomi: 'とど(ける), とど(く), とどけ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nimotsugatodoita'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'とどいた'),
        PhraseAnswer(
            translation: NA.t('shoruiwotodokeru'),
            phraseParts: [
              FuriText(text: '書類', furigana: 'しょるい'),
              FuriText(text: 'を'),
              FuriText(text: '届', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'とどける'),
        PhraseAnswer(
            translation: NA.t('kessekitodokewodasu'),
            phraseParts: [
              FuriText(text: '欠', furigana: 'けっ', emphasize: true),
              FuriText(text: '席', furigana: 'せき', emphasize: true),
              FuriText(text: '届', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'す'),
            ],
            answer: 'けっせきとどけ'),
      ]),
  Kanji(
      translation: NA.t('巻'),
      kanji: '巻',
      onYomi: 'カン',
      kunYomi: 'ま(く), まき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kubinimafuraawomaku'),
            phraseParts: [
              FuriText(text: '首', furigana: 'くび'),
              FuriText(text: 'に'),
              FuriText(text: 'マフラー', furigana: 'scarf'),
              FuriText(text: 'を'),
              FuriText(text: '巻', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'まく'),
        PhraseAnswer(
            translation: NA.t('manganoikkanwokatta'),
            phraseParts: [
              FuriText(text: '漫画', furigana: 'まんが'),
              FuriText(text: 'の'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '巻', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'いっかん'),
        PhraseAnswer(
            translation: NA.t('norimakiwotsukuru'),
            phraseParts: [
              FuriText(text: 'のり', emphasize: true),
              FuriText(text: '巻', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'のりまき'),
      ]),
  Kanji(
      translation: NA.t('燃'),
      kanji: '燃',
      onYomi: 'ネン',
      kunYomi: 'も(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kamigamoeru'),
            phraseParts: [
              FuriText(text: '紙', furigana: 'かみ'),
              FuriText(text: 'が'),
              FuriText(text: '燃', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'もえる'),
        PhraseAnswer(
            translation: NA.t('moerugominohidesu'),
            phraseParts: [
              FuriText(text: '燃', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
              FuriText(text: 'ごみの'),
              FuriText(text: '日', furigana: 'ひ'),
              FuriText(text: 'です'),
            ],
            answer: 'もえる'),
        PhraseAnswer(
            translation: NA.t('rokettononenryougakireta'),
            phraseParts: [
              FuriText(text: 'ロケット', furigana: 'rocket'),
              FuriText(text: 'の'),
              FuriText(text: '燃', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'れた'),
            ],
            answer: 'ねんりょう'),
      ]),
  Kanji(
      translation: NA.t('跡'),
      kanji: '跡',
      onYomi: 'セキ',
      kunYomi: 'あと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukinoueniashiatogaaru'),
            phraseParts: [
              FuriText(text: '雪', furigana: 'ゆき'),
              FuriText(text: 'の'),
              FuriText(text: '上', furigana: 'うえ'),
              FuriText(text: 'に'),
              FuriText(text: '足', furigana: 'あし', emphasize: true),
              FuriText(text: '跡', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'あしあと'),
        PhraseAnswer(
            translation: NA.t('atoganokotta'),
            phraseParts: [
              FuriText(text: '跡', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '残', furigana: 'のこ'),
              FuriText(text: 'った'),
            ],
            answer: 'あと'),
        PhraseAnswer(
            translation: NA.t('sorehakisekida'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '奇', furigana: 'き', emphasize: true),
              FuriText(text: '跡', furigana: '？', emphasize: true),
              FuriText(text: 'だ！'),
            ],
            answer: 'きせき'),
      ]),
  Kanji(
      translation: NA.t('包'),
      kanji: '包',
      onYomi: 'ホウ',
      kunYomi: 'つつ(む), つつみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('purezentowotsutsumu'),
            phraseParts: [
              FuriText(text: 'プレゼント', furigana: 'present'),
              FuriText(text: 'を'),
              FuriText(text: '包', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'つつむ'),
        PhraseAnswer(
            translation: NA.t('nimotsunokozutsumigatodoita'),
            phraseParts: [
              FuriText(text: '荷物', furigana: 'にもつ'),
              FuriText(text: 'の'),
              FuriText(text: '小', furigana: 'こ', emphasize: true),
              FuriText(text: '包', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'こづつみ'),
        PhraseAnswer(
            translation: NA.t('kizunihoutaiwomaku'),
            phraseParts: [
              FuriText(text: '傷', furigana: 'きず'),
              FuriText(text: 'に'),
              FuriText(text: '包', furigana: '？', emphasize: true),
              FuriText(text: '帯', furigana: 'たい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '巻', furigana: 'ま'),
              FuriText(text: 'く'),
            ],
            answer: 'ほうたい'),
      ]),
  Kanji(
      translation: NA.t('駐'),
      kanji: '駐',
      onYomi: 'チュウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokonichuushashinaide'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '駐', furigana: '？', emphasize: true),
              FuriText(text: '車', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'しないで'),
            ],
            answer: 'ちゅうしゃ'),
        PhraseAnswer(
            translation: NA.t('chuurinjounijitenshawotomeru'),
            phraseParts: [
              FuriText(text: '駐', furigana: '？', emphasize: true),
              FuriText(text: '輪', furigana: 'りん', emphasize: true),
              FuriText(text: '場', furigana: 'じょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '自転車', furigana: 'じてんしゃ'),
              FuriText(text: 'を'),
              FuriText(text: '止', furigana: 'と'),
              FuriText(text: 'める'),
            ],
            answer: 'ちゅうりんじょう'),
        PhraseAnswer(
            translation: NA.t('chichihadoitsunichuuzaishiteiru'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: 'ドイツ', furigana: 'Germany'),
              FuriText(text: 'に'),
              FuriText(text: '駐', furigana: '？', emphasize: true),
              FuriText(text: '在', furigana: 'ざい', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'ちゅうざい'),
      ]),
  Kanji(
      translation: NA.t('弱'),
      kanji: '弱',
      onYomi: 'ジャク',
      kunYomi: 'よわ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihaosakeniyowai'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'はお'),
              FuriText(text: '酒', furigana: 'さけ'),
              FuriText(text: 'に'),
              FuriText(text: '弱', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'よわい'),
        PhraseAnswer(
            translation: NA.t('hiwoyowameru'),
            phraseParts: [
              FuriText(text: '火', furigana: 'ひ'),
              FuriText(text: 'を'),
              FuriText(text: '弱', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'よわめる'),
        PhraseAnswer(
            translation: NA.t('suugakugawatashinojakutenda'),
            phraseParts: [
              FuriText(text: '数学', furigana: 'すうがく'),
              FuriText(text: 'が'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '弱', furigana: '？', emphasize: true),
              FuriText(text: '点', furigana: 'てん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'じゃくてん'),
      ]),
  Kanji(
      translation: NA.t('紹'),
      kanji: '紹',
      onYomi: 'ショウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jikoshoukaiwosuru'),
            phraseParts: [
              FuriText(text: '自己', furigana: 'じこ'),
              FuriText(text: '紹', furigana: '？', emphasize: true),
              FuriText(text: '介', furigana: 'かい', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'しょうかい'),
        PhraseAnswer(
            translation: NA.t('ryoushinnikarewoshoukaishita'),
            phraseParts: [
              FuriText(text: '両親', furigana: 'りょうしん'),
              FuriText(text: 'に'),
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'を'),
              FuriText(text: '紹', furigana: '？', emphasize: true),
              FuriText(text: '介', furigana: 'かい', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'しょうかい'),
        PhraseAnswer(
            translation: NA.t('osusumenomisewoshoukaisuru'),
            phraseParts: [
              FuriText(text: 'おすすめの'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'を'),
              FuriText(text: '紹', furigana: '？', emphasize: true),
              FuriText(text: '介', furigana: 'かい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しょうかい'),
      ]),
  Kanji(
      translation: NA.t('雇'),
      kanji: '雇',
      onYomi: 'コ',
      kunYomi: 'やと(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atarashiihitowoyatou'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'を'),
              FuriText(text: '雇', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'やとう'),
        PhraseAnswer(
            translation: NA.t('chichihakaishawokaikosareta'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '会社', furigana: 'かいしゃ'),
              FuriText(text: 'を'),
              FuriText(text: '解', furigana: 'かい', emphasize: true),
              FuriText(text: '雇', furigana: '？', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'かいこ'),
        PhraseAnswer(
            translation: NA.t('koyougafueteiru'),
            phraseParts: [
              FuriText(text: '雇', furigana: '？', emphasize: true),
              FuriText(text: '用', furigana: 'よう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '増', furigana: 'ふ'),
              FuriText(text: 'えている'),
            ],
            answer: 'こよう'),
      ]),
  Kanji(
      translation: NA.t('替'),
      kanji: '替',
      onYomi: 'タイ',
      kunYomi: 'か(える), か(わる), かえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fukuwokigaeru'),
            phraseParts: [
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: 'き', emphasize: true),
              FuriText(text: '替', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'きがえる'),
        PhraseAnswer(
            translation: NA.t('denkyuuwotorikaeru'),
            phraseParts: [
              FuriText(text: '電球', furigana: 'でんきゅう'),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'り'),
              FuriText(text: '替', furigana: '？', emphasize: true),
              FuriText(text: 'える', emphasize: true),
            ],
            answer: 'かえる'),
        PhraseAnswer(
            translation: NA.t('doruwoenniryougaesuru'),
            phraseParts: [
              FuriText(text: 'ドル', furigana: 'dollar'),
              FuriText(text: 'を'),
              FuriText(text: '円', furigana: 'えん'),
              FuriText(text: 'に'),
              FuriText(text: '両', furigana: 'りょう', emphasize: true),
              FuriText(text: '替', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'りょうがえ'),
      ]),
  Kanji(
      translation: NA.t('預'),
      kanji: '預',
      onYomi: 'ヨ',
      kunYomi: 'あず(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ginkouniokanewoazukeru'),
            phraseParts: [
              FuriText(text: '銀行', furigana: 'ぎんこう'),
              FuriText(text: 'にお'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'を'),
              FuriText(text: '預', furigana: '？', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'あずける'),
        PhraseAnswer(
            translation: NA.t('yokingasukunai'),
            phraseParts: [
              FuriText(text: '預', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '少', furigana: 'すく'),
              FuriText(text: 'ない'),
            ],
            answer: 'よきん'),
        PhraseAnswer(
            translation: NA.t('tomodachinonekowoazukaru'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'を'),
              FuriText(text: '預', furigana: '？', emphasize: true),
              FuriText(text: 'かる', emphasize: true),
            ],
            answer: 'あずかる'),
      ]),
  Kanji(
      translation: NA.t('焼'),
      kanji: '焼',
      onYomi: 'ショウ',
      kunYomi: 'や(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakanawoyaku'),
            phraseParts: [
              FuriText(text: '魚', furigana: 'さかな'),
              FuriText(text: 'を'),
              FuriText(text: '焼', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'やく'),
        PhraseAnswer(
            translation: NA.t('nikugayaketayo'),
            phraseParts: [
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'が'),
              FuriText(text: '焼', furigana: '？', emphasize: true),
              FuriText(text: 'けた', emphasize: true),
              FuriText(text: 'よ'),
            ],
            answer: 'やけた'),
        PhraseAnswer(
            translation: NA.t('umidehiyakeshita'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'で'),
              FuriText(text: '日', furigana: 'ひ', emphasize: true),
              FuriText(text: '焼', furigana: '？', emphasize: true),
              FuriText(text: 'け', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ひやけ'),
      ]),
  Kanji(
      translation: NA.t('章'),
      kanji: '章',
      onYomi: 'ショウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('daiichishouwoyomioeta'),
            phraseParts: [
              FuriText(text: '第一', furigana: 'だいいち'),
              FuriText(text: '章', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'み'),
              FuriText(text: '終', furigana: 'お'),
              FuriText(text: 'えた'),
            ],
            answer: 'しょう'),
        PhraseAnswer(
            translation: NA.t('nagaibunshouwokaku'),
            phraseParts: [
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '章', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ぶんしょう'),
        PhraseAnswer(
            translation: NA.t('bunshouwomijikakusuru'),
            phraseParts: [
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '章', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '短', furigana: 'みじか'),
              FuriText(text: 'くする'),
            ],
            answer: 'ぶんしょう'),
      ]),
  Kanji(
      translation: NA.t('臓'),
      kanji: '臓',
      onYomi: 'ゾウ',
      kunYomi: 'はらわた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shinzougadokidokisuru'),
            phraseParts: [
              FuriText(text: '心', furigana: 'しん', emphasize: true),
              FuriText(text: '臓', furigana: '？', emphasize: true),
              FuriText(text: 'がどきどきする'),
            ],
            answer: 'しんぞう'),
        PhraseAnswer(
            translation: NA.t('naizounokensawoukeru'),
            phraseParts: [
              FuriText(text: '内', furigana: 'ない', emphasize: true),
              FuriText(text: '臓', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '検査', furigana: 'けんさ'),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'ないぞう'),
        PhraseAnswer(
            translation: NA.t('zoukiwoteikyousuru'),
            phraseParts: [
              FuriText(text: '臓', furigana: '？', emphasize: true),
              FuriText(text: '器', furigana: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '提供', furigana: 'ていきょう'),
              FuriText(text: 'する'),
            ],
            answer: 'ぞうき'),
      ]),
  Kanji(
      translation: NA.t('律'),
      kanji: '律',
      onYomi: 'リツ, リチ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('houritsuwobenkyoushiteiru'),
            phraseParts: [
              FuriText(text: '法', furigana: 'ほう', emphasize: true),
              FuriText(text: '律', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '勉強', furigana: 'べんきょう'),
              FuriText(text: 'している'),
            ],
            answer: 'ほうりつ'),
        PhraseAnswer(
            translation: NA.t('sorehahouritsudekinshisareteiru'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '法', furigana: 'ほう', emphasize: true),
              FuriText(text: '律', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '禁止', furigana: 'きんし'),
              FuriText(text: 'されている'),
            ],
            answer: 'ほうりつ'),
        PhraseAnswer(
            translation: NA.t('kareharichiginahitoda'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '律', furigana: '？', emphasize: true),
              FuriText(text: '儀', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'だ'),
            ],
            answer: 'りちぎ'),
      ]),
  Kanji(
      translation: NA.t('贈'),
      kanji: '贈',
      onYomi: 'ゾウ',
      kunYomi: 'おく(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hahanihanawookuru'),
            phraseParts: [
              FuriText(text: '母', furigana: 'はは'),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'を'),
              FuriText(text: '贈', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'おくる'),
        PhraseAnswer(
            translation: NA.t('kekkonnookurimonowoerabu'),
            phraseParts: [
              FuriText(text: '結婚', furigana: 'けっこん'),
              FuriText(text: 'の'),
              FuriText(text: '贈', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'おくりもの'),
        PhraseAnswer(
            translation: NA.t('honwogakkounikizousuru'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'に'),
              FuriText(text: '寄', furigana: 'き', emphasize: true),
              FuriText(text: '贈', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きぞう'),
      ]),
  Kanji(
      translation: NA.t('照'),
      kanji: '照',
      onYomi: 'ショウ',
      kunYomi: 'て(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('taiyougamachiwoterasu'),
            phraseParts: [
              FuriText(text: '太陽', furigana: 'たいよう'),
              FuriText(text: 'が'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'を'),
              FuriText(text: '照', furigana: '？', emphasize: true),
              FuriText(text: 'らす', emphasize: true),
            ],
            answer: 'てらす'),
        PhraseAnswer(
            translation: NA.t('heyanoshoumeigakurai'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'の'),
              FuriText(text: '照', furigana: '？', emphasize: true),
              FuriText(text: '明', furigana: 'めい', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '暗', furigana: 'くら'),
              FuriText(text: 'い'),
            ],
            answer: 'しょうめい'),
        PhraseAnswer(
            translation: NA.t('homeraretetereru'),
            phraseParts: [
              FuriText(text: 'ほめられて'),
              FuriText(text: '照', furigana: '？', emphasize: true),
              FuriText(text: 'れる', emphasize: true),
            ],
            answer: 'てれる'),
      ]),
  Kanji(
      translation: NA.t('薄'),
      kanji: '薄',
      onYomi: 'ハク',
      kunYomi: 'うす(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konohonhausui'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'は'),
              FuriText(text: '薄', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'うすい'),
        PhraseAnswer(
            translation: NA.t('fuyunanoniusugidane'),
            phraseParts: [
              FuriText(text: '冬', furigana: 'ふゆ'),
              FuriText(text: 'なのに'),
              FuriText(text: '薄', furigana: '？', emphasize: true),
              FuriText(text: '着', furigana: 'ぎ', emphasize: true),
              FuriText(text: 'だね'),
            ],
            answer: 'うすぎ'),
        PhraseAnswer(
            translation: NA.t('usuajinoryourigasukida'),
            phraseParts: [
              FuriText(text: '薄', furigana: '？', emphasize: true),
              FuriText(text: '味', furigana: 'あじ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きだ'),
            ],
            answer: 'うすあじ'),
      ]),
  Kanji(
      translation: NA.t('群'),
      kanji: '群',
      onYomi: 'グン',
      kunYomi: 'む(れる), むら(がる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('torinomuregatondeiru'),
            phraseParts: [
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'の'),
              FuriText(text: '群', furigana: '？', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '飛', furigana: 'と'),
              FuriText(text: 'んでいる'),
            ],
            answer: 'むれ'),
        PhraseAnswer(
            translation: NA.t('utagabatsugunniumai'),
            phraseParts: [
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'が'),
              FuriText(text: '抜', furigana: 'ばつ', emphasize: true),
              FuriText(text: '群', furigana: '？', emphasize: true),
              FuriText(text: 'にうまい'),
            ],
            answer: 'ばつぐん'),
        PhraseAnswer(
            translation: NA.t('ekimaenigunshuugaatsumatta'),
            phraseParts: [
              FuriText(text: '駅前', furigana: 'えきまえ'),
              FuriText(text: 'に'),
              FuriText(text: '群', furigana: '？', emphasize: true),
              FuriText(text: '衆', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'まった'),
            ],
            answer: 'ぐんしゅう'),
      ]),
  Kanji(
      translation: NA.t('秒'),
      kanji: '秒',
      onYomi: 'ビョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atojuubyoudesu'),
            phraseParts: [
              FuriText(text: 'あと'),
              FuriText(text: '十', furigana: 'じゅう', emphasize: true),
              FuriText(text: '秒', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'じゅうびょう'),
        PhraseAnswer(
            translation: NA.t('ichibyoudemohayakuaitai'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いち', emphasize: true),
              FuriText(text: '秒', furigana: '？', emphasize: true),
              FuriText(text: 'でも'),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'く'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'いたい'),
            ],
            answer: 'いちびょう'),
        PhraseAnswer(
            translation: NA.t('tokeinobyoushingaugoku'),
            phraseParts: [
              FuriText(text: '時計', furigana: 'とけい'),
              FuriText(text: 'の'),
              FuriText(text: '秒', furigana: '？', emphasize: true),
              FuriText(text: '針', furigana: 'しん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '動', furigana: 'うご'),
              FuriText(text: 'く'),
            ],
            answer: 'びょうしん'),
      ]),
  Kanji(
      translation: NA.t('奥'),
      kanji: '奥',
      onYomi: 'オウ',
      kunYomi: 'おく',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('misenookunisekigaaru'),
            phraseParts: [
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'の'),
              FuriText(text: '奥', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'がある'),
            ],
            answer: 'おく'),
        PhraseAnswer(
            translation: NA.t('okusanhaogenkidesuka'),
            phraseParts: [
              FuriText(text: '奥', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'はお'),
              FuriText(text: '元気', furigana: 'げんき'),
              FuriText(text: 'ですか？'),
            ],
            answer: 'おくさん'),
        PhraseAnswer(
            translation: NA.t('hikidashinookuwosagasu'),
            phraseParts: [
              FuriText(text: '引', furigana: 'ひ'),
              FuriText(text: 'き'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'しの'),
              FuriText(text: '奥', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'す'),
            ],
            answer: 'おく'),
      ]),
  Kanji(
      translation: NA.t('詰'),
      kanji: '詰',
      onYomi: 'キツ',
      kunYomi: 'つ(める), つ(まる), つめ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kabannifukuwotsumeru'),
            phraseParts: [
              FuriText(text: 'かばんに'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'を'),
              FuriText(text: '詰', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'つめる'),
        PhraseAnswer(
            translation: NA.t('hanagatsumatteiru'),
            phraseParts: [
              FuriText(text: '鼻', furigana: 'はな'),
              FuriText(text: 'が'),
              FuriText(text: '詰', furigana: '？', emphasize: true),
              FuriText(text: 'まって', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'つまって'),
        PhraseAnswer(
            translation: NA.t('kanzumewoakeru'),
            phraseParts: [
              FuriText(text: '缶', furigana: 'かん', emphasize: true),
              FuriText(text: '詰', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'ける'),
            ],
            answer: 'かんづめ'),
      ]),
  Kanji(
      translation: NA.t('双'),
      kanji: '双',
      onYomi: 'ソウ',
      kunYomi: 'ふた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashitachihafutagodesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'たちは'),
              FuriText(text: '双', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'ご', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'ふたご'),
        PhraseAnswer(
            translation: NA.t('souhounoikenwokiku'),
            phraseParts: [
              FuriText(text: '双', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'を'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'く'),
            ],
            answer: 'そうほう'),
        PhraseAnswer(
            translation: NA.t('sougankyoudetoriwomiru'),
            phraseParts: [
              FuriText(text: '双', furigana: '？', emphasize: true),
              FuriText(text: '眼', furigana: 'がん', emphasize: true),
              FuriText(text: '鏡', furigana: 'きょう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'そうがんきょう'),
      ]),
  Kanji(
      translation: NA.t('刺'),
      kanji: '刺',
      onYomi: 'シ',
      kunYomi: 'さ(す), さし, とげ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanisasareta'),
            phraseParts: [
              FuriText(text: '蚊', furigana: 'か'),
              FuriText(text: 'に'),
              FuriText(text: '刺', furigana: '？', emphasize: true),
              FuriText(text: 'された', emphasize: true),
            ],
            answer: 'さされた'),
        PhraseAnswer(
            translation: NA.t('sashimiwotabetakotogaaru'),
            phraseParts: [
              FuriText(text: '刺', furigana: '？', emphasize: true),
              FuriText(text: '身', furigana: 'み', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べたことがある？'),
            ],
            answer: 'さしみ'),
        PhraseAnswer(
            translation: NA.t('kaigidemeishiwowatasu'),
            phraseParts: [
              FuriText(text: '会議', furigana: 'かいぎ'),
              FuriText(text: 'で'),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: '刺', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'す'),
            ],
            answer: 'めいし'),
      ]),
  Kanji(
      translation: NA.t('純'),
      kanji: '純',
      onYomi: 'ジュン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanojohajunsuinahitoda'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'は'),
              FuriText(text: '純', furigana: '？', emphasize: true),
              FuriText(text: '粋', furigana: 'すい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'だ'),
            ],
            answer: 'じゅんすい'),
        PhraseAnswer(
            translation: NA.t('kotaehatanjunda'),
            phraseParts: [
              FuriText(text: '答', furigana: 'こた'),
              FuriText(text: 'えは'),
              FuriText(text: '単', furigana: 'たん', emphasize: true),
              FuriText(text: '純', furigana: '？', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'たんじゅん'),
        PhraseAnswer(
            translation: NA.t('korehajunkinnoyubiwadesu'),
            phraseParts: [
              FuriText(text: 'これは'),
              FuriText(text: '純', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '指輪', furigana: 'ゆびわ'),
              FuriText(text: 'です'),
            ],
            answer: 'じゅんきん'),
      ]),
  Kanji(
      translation: NA.t('翌'),
      kanji: '翌',
      onYomi: 'ヨク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yokujitsunitegamigatodoita'),
            phraseParts: [
              FuriText(text: '翌', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '手紙', furigana: 'てがみ'),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'よくじつ'),
        PhraseAnswer(
            translation: NA.t('yokuasahayakushuppatsushita'),
            phraseParts: [
              FuriText(text: '翌', furigana: '？', emphasize: true),
              FuriText(text: '朝', furigana: 'あさ', emphasize: true),
              FuriText(text: '早', furigana: 'はや'),
              FuriText(text: 'く'),
              FuriText(text: '出発', furigana: 'しゅっぱつ'),
              FuriText(text: 'した'),
            ],
            answer: 'よくあさ'),
        PhraseAnswer(
            translation: NA.t('yokunendaigakunihaitta'),
            phraseParts: [
              FuriText(text: '翌', furigana: '？', emphasize: true),
              FuriText(text: '年', furigana: 'ねん', emphasize: true),
              FuriText(text: '、'),
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'よくねん'),
      ]),
  Kanji(
      translation: NA.t('快'),
      kanji: '快',
      onYomi: 'カイ',
      kunYomi: 'こころよ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaitekinahoterudeshita'),
            phraseParts: [
              FuriText(text: '快', furigana: '？', emphasize: true),
              FuriText(text: '適', furigana: 'てき', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: 'ホテル', furigana: 'hotel'),
              FuriText(text: 'でした'),
            ],
            answer: 'かいてき'),
        PhraseAnswer(
            translation: NA.t('kyouhakaiseida'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '快', furigana: '？', emphasize: true),
              FuriText(text: '晴', furigana: 'せい', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'かいせい'),
        PhraseAnswer(
            translation: NA.t('tomodachihakokoroyokutetsudattekureta'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'は'),
              FuriText(text: '快', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '手伝', furigana: 'てつだ'),
              FuriText(text: 'ってくれた'),
            ],
            answer: 'こころよく'),
      ]),
  Kanji(
      translation: NA.t('片'),
      kanji: '片',
      onYomi: 'ヘン',
      kunYomi: 'かた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heyawokatazukeru'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'を'),
              FuriText(text: '片', furigana: '？', emphasize: true),
              FuriText(text: '付', furigana: 'づ', emphasize: true),
              FuriText(text: 'ける', emphasize: true),
            ],
            answer: 'かたづける'),
        PhraseAnswer(
            translation: NA.t('katahounokutsuganai'),
            phraseParts: [
              FuriText(text: '片', furigana: '？', emphasize: true),
              FuriText(text: '方', furigana: 'ほう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'がない'),
            ],
            answer: 'かたほう'),
        PhraseAnswer(
            translation: NA.t('toukyoumadekatamichiikuradesuka'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'まで'),
              FuriText(text: '片', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'みち', emphasize: true),
              FuriText(text: 'いくらですか？'),
            ],
            answer: 'かたみち'),
      ]),
  Kanji(
      translation: NA.t('敬'),
      kanji: '敬',
      onYomi: 'ケイ',
      kunYomi: 'うやま(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('senseiwosonkeishiteimasu'),
            phraseParts: [
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'を'),
              FuriText(text: '尊', furigana: 'そん', emphasize: true),
              FuriText(text: '敬', furigana: '？', emphasize: true),
              FuriText(text: 'しています'),
            ],
            answer: 'そんけい'),
        PhraseAnswer(
            translation: NA.t('keigonotsukaikatagamuzukashii'),
            phraseParts: [
              FuriText(text: '敬', furigana: '？', emphasize: true),
              FuriText(text: '語', furigana: 'ご', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'い'),
              FuriText(text: '方', furigana: 'かた'),
              FuriText(text: 'が'),
              FuriText(text: '難', furigana: 'むずか'),
              FuriText(text: 'しい'),
            ],
            answer: 'けいご'),
        PhraseAnswer(
            translation: NA.t('otoshiyoriwouyamau'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '年寄', furigana: 'としよ'),
              FuriText(text: 'りを'),
              FuriText(text: '敬', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'うやまう'),
      ]),
  Kanji(
      translation: NA.t('悩'),
      kanji: '悩',
      onYomi: 'ノウ',
      kunYomi: 'なや(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shinronokotodenayandeiru'),
            phraseParts: [
              FuriText(text: '進路', furigana: 'しんろ'),
              FuriText(text: 'のことで'),
              FuriText(text: '悩', furigana: '？', emphasize: true),
              FuriText(text: 'んで', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'なやんで'),
        PhraseAnswer(
            translation: NA.t('nayamiwotomodachinihanasu'),
            phraseParts: [
              FuriText(text: '悩', furigana: '？', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'に'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'なやみ'),
        PhraseAnswer(
            translation: NA.t('kunounohibigatsuzuku'),
            phraseParts: [
              FuriText(text: '苦', furigana: 'く', emphasize: true),
              FuriText(text: '悩', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '日々', furigana: 'ひび'),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'く'),
            ],
            answer: 'くのう'),
      ]),
  Kanji(
      translation: NA.t('泉'),
      kanji: '泉',
      onYomi: 'セン',
      kunYomi: 'いずみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('onsennihairitai'),
            phraseParts: [
              FuriText(text: '温', furigana: 'おん', emphasize: true),
              FuriText(text: '泉', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'りたい'),
            ],
            answer: 'おんせん'),
        PhraseAnswer(
            translation: NA.t('morinonakaniizumigaaru'),
            phraseParts: [
              FuriText(text: '森', furigana: 'もり'),
              FuriText(text: 'の'),
              FuriText(text: '中', furigana: 'なか'),
              FuriText(text: 'に'),
              FuriText(text: '泉', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'いずみ'),
        PhraseAnswer(
            translation: NA.t('gensenhatotemoatsui'),
            phraseParts: [
              FuriText(text: '源', furigana: 'げん', emphasize: true),
              FuriText(text: '泉', furigana: '？', emphasize: true),
              FuriText(text: 'はとても'),
              FuriText(text: '熱', furigana: 'あつ'),
              FuriText(text: 'い'),
            ],
            answer: 'げんせん'),
      ]),
  Kanji(
      translation: NA.t('皮'),
      kanji: '皮',
      onYomi: 'ヒ',
      kunYomi: 'かわ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ringonokawawomuku'),
            phraseParts: [
              FuriText(text: 'りんごの'),
              FuriText(text: '皮', furigana: '？', emphasize: true),
              FuriText(text: 'をむく'),
            ],
            answer: 'かわ'),
        PhraseAnswer(
            translation: NA.t('hinikuwoiwanaide'),
            phraseParts: [
              FuriText(text: '皮', furigana: '？', emphasize: true),
              FuriText(text: '肉', furigana: 'にく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '言', furigana: 'い'),
              FuriText(text: 'わないで'),
            ],
            answer: 'ひにく'),
        PhraseAnswer(
            translation: NA.t('kegawanokootohaatatakai'),
            phraseParts: [
              FuriText(text: '毛', furigana: 'け', emphasize: true),
              FuriText(text: '皮', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'コート', furigana: 'coat'),
              FuriText(text: 'は'),
              FuriText(text: '暖', furigana: 'あたた'),
              FuriText(text: 'かい'),
            ],
            answer: 'けがわ'),
      ]),
  Kanji(
      translation: NA.t('漁'),
      kanji: '漁',
      onYomi: 'ギョ, リョウ',
      kunYomi: 'あさ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chichiharyoushidesu'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '漁', furigana: '？', emphasize: true),
              FuriText(text: '師', furigana: 'し', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'りょうし'),
        PhraseAnswer(
            translation: NA.t('gyogyougasakannamachi'),
            phraseParts: [
              FuriText(text: '漁', furigana: '？', emphasize: true),
              FuriText(text: '業', furigana: 'ぎょう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '盛', furigana: 'さか'),
              FuriText(text: 'んな'),
              FuriText(text: '町', furigana: 'まち'),
            ],
            answer: 'ぎょぎょう'),
        PhraseAnswer(
            translation: NA.t('gyosengaminatonimodoru'),
            phraseParts: [
              FuriText(text: '漁', furigana: '？', emphasize: true),
              FuriText(text: '船', furigana: 'せん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '港', furigana: 'みなと'),
              FuriText(text: 'に'),
              FuriText(text: '戻', furigana: 'もど'),
              FuriText(text: 'る'),
            ],
            answer: 'ぎょせん'),
      ]),
  Kanji(
      translation: NA.t('荒'),
      kanji: '荒',
      onYomi: 'コウ',
      kunYomi: 'あら(い), あ(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('umigaareteiru'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'が'),
              FuriText(text: '荒', furigana: '？', emphasize: true),
              FuriText(text: 'れて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'あれて'),
        PhraseAnswer(
            translation: NA.t('fuyuhategaareru'),
            phraseParts: [
              FuriText(text: '冬', furigana: 'ふゆ'),
              FuriText(text: 'は'),
              FuriText(text: '手', furigana: 'て'),
              FuriText(text: 'が'),
              FuriText(text: '荒', furigana: '？', emphasize: true),
              FuriText(text: 'れる', emphasize: true),
            ],
            answer: 'あれる'),
        PhraseAnswer(
            translation: NA.t('arainamigakuru'),
            phraseParts: [
              FuriText(text: '荒', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '波', furigana: 'なみ'),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'く'),
              FuriText(text: 'る'),
            ],
            answer: 'あらい'),
      ]),
  Kanji(
      translation: NA.t('貯'),
      kanji: '貯',
      onYomi: 'チョ',
      kunYomi: 'た(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maitsukichokinshiteiru'),
            phraseParts: [
              FuriText(text: '毎月', furigana: 'まいつき'),
              FuriText(text: '貯', furigana: '？', emphasize: true),
              FuriText(text: '金', furigana: 'きん', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'ちょきん'),
        PhraseAnswer(
            translation: NA.t('tankunimizuwotameru'),
            phraseParts: [
              FuriText(text: 'タンク', furigana: 'tank'),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '貯', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'ためる'),
        PhraseAnswer(
            translation: NA.t('shokuryouwochozousuru'),
            phraseParts: [
              FuriText(text: '食料', furigana: 'しょくりょう'),
              FuriText(text: 'を'),
              FuriText(text: '貯', furigana: '？', emphasize: true),
              FuriText(text: '蔵', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'ちょぞう'),
      ]),
  Kanji(
      translation: NA.t('硬'),
      kanji: '硬',
      onYomi: 'コウ',
      kunYomi: 'かた(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konopanhakatai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'は'),
              FuriText(text: '硬', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'かたい'),
        PhraseAnswer(
            translation: NA.t('koukawoiretekudasai'),
            phraseParts: [
              FuriText(text: '硬', furigana: '？', emphasize: true),
              FuriText(text: '貨', furigana: 'か', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れてください'),
            ],
            answer: 'こうか'),
        PhraseAnswer(
            translation: NA.t('daiyamondohaichibankataiishida'),
            phraseParts: [
              FuriText(text: 'ダイヤモンド', furigana: 'diamond'),
              FuriText(text: 'は'),
              FuriText(text: '一番', furigana: 'いちばん'),
              FuriText(text: '硬', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '石', furigana: 'いし'),
              FuriText(text: 'だ'),
            ],
            answer: 'かたい'),
      ]),
  Kanji(
      translation: NA.t('埋'),
      kanji: '埋',
      onYomi: 'マイ',
      kunYomi: 'う(める)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('niwanianawohotteumeru'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'に'),
              FuriText(text: '穴', furigana: 'あな'),
              FuriText(text: 'を'),
              FuriText(text: '掘', furigana: 'ほ'),
              FuriText(text: 'って'),
              FuriText(text: '埋', furigana: '？', emphasize: true),
              FuriText(text: 'める', emphasize: true),
            ],
            answer: 'うめる'),
        PhraseAnswer(
            translation: NA.t('sekigazenbuumatta'),
            phraseParts: [
              FuriText(text: '席', furigana: 'せき'),
              FuriText(text: 'が'),
              FuriText(text: '全部', furigana: 'ぜんぶ'),
              FuriText(text: '埋', furigana: '？', emphasize: true),
              FuriText(text: 'まった', emphasize: true),
            ],
            answer: 'うまった'),
        PhraseAnswer(
            translation: NA.t('takaragaumatteirushima'),
            phraseParts: [
              FuriText(text: '宝', furigana: 'たから'),
              FuriText(text: 'が'),
              FuriText(text: '埋', furigana: '？', emphasize: true),
              FuriText(text: 'まって', emphasize: true),
              FuriText(text: 'いる'),
              FuriText(text: '島', furigana: 'しま'),
            ],
            answer: 'うまって'),
      ]),
  Kanji(
      translation: NA.t('柱'),
      kanji: '柱',
      onYomi: 'チュウ',
      kunYomi: 'はしら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('teranofutoihashira'),
            phraseParts: [
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'の'),
              FuriText(text: '太', furigana: 'ふと'),
              FuriText(text: 'い'),
              FuriText(text: '柱', furigana: '？', emphasize: true),
            ],
            answer: 'はしら'),
        PhraseAnswer(
            translation: NA.t('denchuunikurumagabutsukatta'),
            phraseParts: [
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: '柱', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '車', furigana: 'くるま'),
              FuriText(text: 'がぶつかった'),
            ],
            answer: 'でんちゅう'),
        PhraseAnswer(
            translation: NA.t('hibashiragaagatta'),
            phraseParts: [
              FuriText(text: '火', furigana: 'ひ', emphasize: true),
              FuriText(text: '柱', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '上', furigana: 'あ'),
              FuriText(text: 'がった'),
            ],
            answer: 'ひばしら'),
      ]),
  Kanji(
      translation: NA.t('祭'),
      kanji: '祭',
      onYomi: 'サイ',
      kunYomi: 'まつ(り), まつ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('natsumatsuriniikou'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: '祭', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'こう'),
            ],
            answer: 'まつり'),
        PhraseAnswer(
            translation: NA.t('gakkounobunkasaideutau'),
            phraseParts: [
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'の'),
              FuriText(text: '文', furigana: 'ぶん', emphasize: true),
              FuriText(text: '化', furigana: 'か', emphasize: true),
              FuriText(text: '祭', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'う'),
            ],
            answer: 'ぶんかさい'),
        PhraseAnswer(
            translation: NA.t('saijitsuhagakkougayasumida'),
            phraseParts: [
              FuriText(text: '祭', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '学校', furigana: 'がっこう'),
              FuriText(text: 'が'),
              FuriText(text: '休', furigana: 'やす'),
              FuriText(text: 'みだ'),
            ],
            answer: 'さいじつ'),
      ]),
  Kanji(
      translation: NA.t('袋'),
      kanji: '袋',
      onYomi: 'タイ',
      kunYomi: 'ふくろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('fukurohairimasuka'),
            phraseParts: [
              FuriText(text: '袋', furigana: '？', emphasize: true),
              FuriText(text: 'はいりますか？'),
            ],
            answer: 'ふくろ'),
        PhraseAnswer(
            translation: NA.t('fuyuhatebukurowosuru'),
            phraseParts: [
              FuriText(text: '冬', furigana: 'ふゆ'),
              FuriText(text: 'は'),
              FuriText(text: '手', furigana: 'て', emphasize: true),
              FuriText(text: '袋', furigana: '？', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'てぶくろ'),
        PhraseAnswer(
            translation: NA.t('kamibukuroniiretekudasai'),
            phraseParts: [
              FuriText(text: '紙', furigana: 'かみ', emphasize: true),
              FuriText(text: '袋', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れてください'),
            ],
            answer: 'かみぶくろ'),
      ]),
  Kanji(
      translation: NA.t('筆'),
      kanji: '筆',
      onYomi: 'ヒツ',
      kunYomi: 'ふで',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('enpitsudekaitekudasai'),
            phraseParts: [
              FuriText(text: '鉛', furigana: 'えん', emphasize: true),
              FuriText(text: '筆', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'いてください'),
            ],
            answer: 'えんぴつ'),
        PhraseAnswer(
            translation: NA.t('fudedenamaewokaku'),
            phraseParts: [
              FuriText(text: '筆', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '名前', furigana: 'なまえ'),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'く'),
            ],
            answer: 'ふで'),
        PhraseAnswer(
            translation: NA.t('hikkiyouguwomottekite'),
            phraseParts: [
              FuriText(text: '筆', furigana: '？', emphasize: true),
              FuriText(text: '記', furigana: 'き', emphasize: true),
              FuriText(text: '用具', furigana: 'ようぐ'),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: 'も'),
              FuriText(text: 'ってきて'),
            ],
            answer: 'ひっき'),
      ]),
  Kanji(
      translation: NA.t('訓'),
      kanji: '訓',
      onYomi: 'クン',
      kunYomi: 'よ(む), くん(ずる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hinankunrenwosuru'),
            phraseParts: [
              FuriText(text: '避', furigana: 'ひ', emphasize: true),
              FuriText(text: '難', furigana: 'なん', emphasize: true),
              FuriText(text: '訓', furigana: '？', emphasize: true),
              FuriText(text: '練', furigana: 'れん', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'ひなんくんれん'),
        PhraseAnswer(
            translation: NA.t('kanjinokunyomiwooboeru'),
            phraseParts: [
              FuriText(text: '漢字', furigana: 'かんじ'),
              FuriText(text: 'の'),
              FuriText(text: '訓', furigana: '？', emphasize: true),
              FuriText(text: '読', furigana: 'よ', emphasize: true),
              FuriText(text: 'み', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: 'おぼ'),
              FuriText(text: 'える'),
            ],
            answer: 'くんよみ'),
        PhraseAnswer(
            translation: NA.t('shippaikarakyoukunwoeru'),
            phraseParts: [
              FuriText(text: '失敗', furigana: 'しっぱい'),
              FuriText(text: 'から'),
              FuriText(text: '教', furigana: 'きょう', emphasize: true),
              FuriText(text: '訓', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '得', furigana: 'え'),
              FuriText(text: 'る'),
            ],
            answer: 'きょうくん'),
      ]),
  Kanji(
      translation: NA.t('浴'),
      kanji: '浴',
      onYomi: 'ヨク',
      kunYomi: 'あ(びる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shawaawoabiru'),
            phraseParts: [
              FuriText(text: 'シャワー', furigana: 'shower'),
              FuriText(text: 'を'),
              FuriText(text: '浴', furigana: '？', emphasize: true),
              FuriText(text: 'びる', emphasize: true),
            ],
            answer: 'あびる'),
        PhraseAnswer(
            translation: NA.t('yukatawokitehanabiwomiru'),
            phraseParts: [
              FuriText(text: '浴', furigana: '？', emphasize: true),
              FuriText(text: '衣', furigana: 'た', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: 'き'),
              FuriText(text: 'て'),
              FuriText(text: '花火', furigana: 'はなび'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'ゆかた'),
        PhraseAnswer(
            translation: NA.t('yokushitsuwosoujisuru'),
            phraseParts: [
              FuriText(text: '浴', furigana: '？', emphasize: true),
              FuriText(text: '室', furigana: 'しつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '掃除', furigana: 'そうじ'),
              FuriText(text: 'する'),
            ],
            answer: 'よくしつ'),
      ]),
  Kanji(
      translation: NA.t('童'),
      kanji: '童',
      onYomi: 'ドウ',
      kunYomi: 'わらべ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('anderusennodouwawoyomu'),
            phraseParts: [
              FuriText(text: 'アンデルセン', furigana: 'Andersen'),
              FuriText(text: 'の'),
              FuriText(text: '童', furigana: '？', emphasize: true),
              FuriText(text: '話', furigana: 'わ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'どうわ'),
        PhraseAnswer(
            translation: NA.t('musumetodouyouwoutau'),
            phraseParts: [
              FuriText(text: '娘', furigana: 'むすめ'),
              FuriText(text: 'と'),
              FuriText(text: '童', furigana: '？', emphasize: true),
              FuriText(text: '謡', furigana: 'よう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '歌', furigana: 'うた'),
              FuriText(text: 'う'),
            ],
            answer: 'どうよう'),
        PhraseAnswer(
            translation: NA.t('karehadouganda'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '童', furigana: '？', emphasize: true),
              FuriText(text: '顔', furigana: 'がん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'どうがん'),
      ]),
  Kanji(
      translation: NA.t('宝'),
      kanji: '宝',
      onYomi: 'ホウ',
      kunYomi: 'たから',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kaizokunotakaramonowosagasu'),
            phraseParts: [
              FuriText(text: '海賊', furigana: 'かいぞく'),
              FuriText(text: 'の'),
              FuriText(text: '宝', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '探', furigana: 'さが'),
              FuriText(text: 'す'),
            ],
            answer: 'たからもの'),
        PhraseAnswer(
            translation: NA.t('housekinomisedeyubiwawokau'),
            phraseParts: [
              FuriText(text: '宝', furigana: '？', emphasize: true),
              FuriText(text: '石', furigana: 'せき', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '店', furigana: 'みせ'),
              FuriText(text: 'で'),
              FuriText(text: '指輪', furigana: 'ゆびわ'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'ほうせき'),
        PhraseAnswer(
            translation: NA.t('kodomohawatashinotakaradesu'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'は'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '宝', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'たから'),
      ]),
  Kanji(
      translation: NA.t('封'),
      kanji: '封',
      onYomi: 'フウ, ホウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ooyukidemichigafuusasareta'),
            phraseParts: [
              FuriText(text: '大雪', furigana: 'おおゆき'),
              FuriText(text: 'で'),
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'が'),
              FuriText(text: '封', furigana: '？', emphasize: true),
              FuriText(text: '鎖', furigana: 'さ', emphasize: true),
              FuriText(text: 'された'),
            ],
            answer: 'ふうさ'),
        PhraseAnswer(
            translation: NA.t('tegamiwofuutouniireru'),
            phraseParts: [
              FuriText(text: '手紙', furigana: 'てがみ'),
              FuriText(text: 'を'),
              FuriText(text: '封', furigana: '？', emphasize: true),
              FuriText(text: '筒', furigana: 'とう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'ふうとう'),
        PhraseAnswer(
            translation: NA.t('tegaminofuuwoakeru'),
            phraseParts: [
              FuriText(text: '手紙', furigana: 'てがみ'),
              FuriText(text: 'の'),
              FuriText(text: '封', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'ける'),
            ],
            answer: 'ふう'),
      ]),
  Kanji(
      translation: NA.t('胸'),
      kanji: '胸',
      onYomi: 'キョウ',
      kunYomi: 'むね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('munegaitai'),
            phraseParts: [
              FuriText(text: '胸', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'むね'),
        PhraseAnswer(
            translation: NA.t('munegaippaininatta'),
            phraseParts: [
              FuriText(text: '胸', furigana: '？', emphasize: true),
              FuriText(text: 'がいっぱいになった'),
            ],
            answer: 'むね'),
        PhraseAnswer(
            translation: NA.t('dokyougaarimasune'),
            phraseParts: [
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: '胸', furigana: '？', emphasize: true),
              FuriText(text: 'がありますね'),
            ],
            answer: 'どきょう'),
      ]),
  Kanji(
      translation: NA.t('砂'),
      kanji: '砂',
      onYomi: 'サ, シャ',
      kunYomi: 'すな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kutsunisunagahaitta'),
            phraseParts: [
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'に'),
              FuriText(text: '砂', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'った'),
            ],
            answer: 'すな'),
        PhraseAnswer(
            translation: NA.t('satouwoiremasuka'),
            phraseParts: [
              FuriText(text: '砂', furigana: '？', emphasize: true),
              FuriText(text: '糖', furigana: 'とう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れますか？'),
            ],
            answer: 'さとう'),
        PhraseAnswer(
            translation: NA.t('sabakuworakudadeiku'),
            phraseParts: [
              FuriText(text: '砂', furigana: '？', emphasize: true),
              FuriText(text: '漠', furigana: 'ばく', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: 'ラクダ', furigana: 'camel'),
              FuriText(text: 'で'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'さばく'),
      ]),
  Kanji(
      translation: NA.t('塩'),
      kanji: '塩',
      onYomi: 'エン',
      kunYomi: 'しお',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('suupunishiowoireru'),
            phraseParts: [
              FuriText(text: 'スープ', furigana: 'soup'),
              FuriText(text: 'に'),
              FuriText(text: '塩', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'しお'),
        PhraseAnswer(
            translation: NA.t('shokuenwosukoshitasu'),
            phraseParts: [
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: '塩', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '少', furigana: 'すこ'),
              FuriText(text: 'し'),
              FuriText(text: '足', furigana: 'た'),
              FuriText(text: 'す'),
            ],
            answer: 'しょくえん'),
        PhraseAnswer(
            translation: NA.t('enbunwoherasu'),
            phraseParts: [
              FuriText(text: '塩', furigana: '？', emphasize: true),
              FuriText(text: '分', furigana: 'ぶん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '減', furigana: 'へ'),
              FuriText(text: 'らす'),
            ],
            answer: 'えんぶん'),
      ]),
  Kanji(
      translation: NA.t('賢'),
      kanji: '賢',
      onYomi: 'ケン',
      kunYomi: 'かしこ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konoinuhakashikoi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'は'),
              FuriText(text: '賢', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'かしこい'),
        PhraseAnswer(
            translation: NA.t('sorehakenmeinahandanda'),
            phraseParts: [
              FuriText(text: 'それは'),
              FuriText(text: '賢', furigana: '？', emphasize: true),
              FuriText(text: '明', furigana: 'めい', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '判断', furigana: 'はんだん'),
              FuriText(text: 'だ'),
            ],
            answer: 'けんめい'),
        PhraseAnswer(
            translation: NA.t('kashikoikaimonowosuru'),
            phraseParts: [
              FuriText(text: '賢', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'い'),
              FuriText(text: '物', furigana: 'もの'),
              FuriText(text: 'をする'),
            ],
            answer: 'かしこい'),
      ]),
  Kanji(
      translation: NA.t('腕'),
      kanji: '腕',
      onYomi: 'ワン',
      kunYomi: 'うで',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('udegaitai'),
            phraseParts: [
              FuriText(text: '腕', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'うで'),
        PhraseAnswer(
            translation: NA.t('udetokeiwopurezentosuru'),
            phraseParts: [
              FuriText(text: '腕', furigana: '？', emphasize: true),
              FuriText(text: '時', furigana: 'と', emphasize: true),
              FuriText(text: '計', furigana: 'けい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: 'プレゼント', furigana: 'present'),
              FuriText(text: 'する'),
            ],
            answer: 'うでとけい'),
        PhraseAnswer(
            translation: NA.t('kareharyourinoudemaegaii'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'の'),
              FuriText(text: '腕', furigana: '？', emphasize: true),
              FuriText(text: '前', furigana: 'まえ', emphasize: true),
              FuriText(text: 'がいい'),
            ],
            answer: 'うでまえ'),
      ]),
  Kanji(
      translation: NA.t('兆'),
      kanji: '兆',
      onYomi: 'チョウ',
      kunYomi: 'きざ(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kuninoyosanhahyakuchouenda'),
            phraseParts: [
              FuriText(text: '国', furigana: 'くに'),
              FuriText(text: 'の'),
              FuriText(text: '予算', furigana: 'よさん'),
              FuriText(text: 'は'),
              FuriText(text: '百', furigana: 'ひゃく', emphasize: true),
              FuriText(text: '兆', furigana: '？', emphasize: true),
              FuriText(text: '円', furigana: 'えん'),
              FuriText(text: 'だ'),
            ],
            answer: 'ひゃくちょう'),
        PhraseAnswer(
            translation: NA.t('jishinnozenchoukamoshirenai'),
            phraseParts: [
              FuriText(text: '地震', furigana: 'じしん'),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'ぜん', emphasize: true),
              FuriText(text: '兆', furigana: '？', emphasize: true),
              FuriText(text: 'かもしれない'),
            ],
            answer: 'ぜんちょう'),
        PhraseAnswer(
            translation: NA.t('keikikaifukunokizashigamieru'),
            phraseParts: [
              FuriText(text: '景気回復', furigana: 'けいきかいふく'),
              FuriText(text: 'の'),
              FuriText(text: '兆', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'きざし'),
      ]),
  Kanji(
      translation: NA.t('床'),
      kanji: '床',
      onYomi: 'ショウ',
      kunYomi: 'とこ, ゆか',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yukanisuwaru'),
            phraseParts: [
              FuriText(text: '床', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'る'),
            ],
            answer: 'ゆか'),
        PhraseAnswer(
            translation: NA.t('maiasarokujinikishousuru'),
            phraseParts: [
              FuriText(text: '毎朝六時', furigana: 'まいあさろくじ'),
              FuriText(text: 'に'),
              FuriText(text: '起', furigana: 'き', emphasize: true),
              FuriText(text: '床', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'きしょう'),
        PhraseAnswer(
            translation: NA.t('tokoyadekamiwokiru'),
            phraseParts: [
              FuriText(text: '床', furigana: '？', emphasize: true),
              FuriText(text: '屋', furigana: 'や', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'を'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'とこや'),
      ]),
  Kanji(
      translation: NA.t('毛'),
      kanji: '毛',
      onYomi: 'モウ',
      kunYomi: 'け',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nekonokegatsuiteiru'),
            phraseParts: [
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'の'),
              FuriText(text: '毛', furigana: '？', emphasize: true),
              FuriText(text: 'がついている'),
            ],
            answer: 'け'),
        PhraseAnswer(
            translation: NA.t('keitodeboushiwoamu'),
            phraseParts: [
              FuriText(text: '毛', furigana: '？', emphasize: true),
              FuriText(text: '糸', furigana: 'いと', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '帽子', furigana: 'ぼうし'),
              FuriText(text: 'を'),
              FuriText(text: '編', furigana: 'あ'),
              FuriText(text: 'む'),
            ],
            answer: 'けいと'),
        PhraseAnswer(
            translation: NA.t('konoyoumounoseetaahaatatakai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '羊', furigana: 'よう', emphasize: true),
              FuriText(text: '毛', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'セーター', furigana: 'sweater'),
              FuriText(text: 'は'),
              FuriText(text: '暖', furigana: 'あたた'),
              FuriText(text: 'かい'),
            ],
            answer: 'ようもう'),
      ]),
  Kanji(
      translation: NA.t('緑'),
      kanji: '緑',
      onYomi: 'リョク, ロク',
      kunYomi: 'みどり',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('haruhamidorigakireida'),
            phraseParts: [
              FuriText(text: '春', furigana: 'はる'),
              FuriText(text: 'は'),
              FuriText(text: '緑', furigana: '？', emphasize: true),
              FuriText(text: 'がきれいだ'),
            ],
            answer: 'みどり'),
        PhraseAnswer(
            translation: NA.t('ryokuchawonomimasuka'),
            phraseParts: [
              FuriText(text: '緑', furigana: '？', emphasize: true),
              FuriText(text: '茶', furigana: 'ちゃ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'みますか？'),
            ],
            answer: 'りょくちゃ'),
        PhraseAnswer(
            translation: NA.t('midoriironokabanwokatta'),
            phraseParts: [
              FuriText(text: '緑', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'のかばんを'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'みどりいろ'),
      ]),
  Kanji(
      translation: NA.t('尊'),
      kanji: '尊',
      onYomi: 'ソン',
      kunYomi: 'とうと(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oyawosonkeishiteiru'),
            phraseParts: [
              FuriText(text: '親', furigana: 'おや'),
              FuriText(text: 'を'),
              FuriText(text: '尊', furigana: '？', emphasize: true),
              FuriText(text: '敬', furigana: 'けい', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'そんけい'),
        PhraseAnswer(
            translation: NA.t('aitenoikenwosonchousuru'),
            phraseParts: [
              FuriText(text: '相手', furigana: 'あいて'),
              FuriText(text: 'の'),
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'を'),
              FuriText(text: '尊', furigana: '？', emphasize: true),
              FuriText(text: '重', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'そんちょう'),
        PhraseAnswer(
            translation: NA.t('inochihatoutoi'),
            phraseParts: [
              FuriText(text: '命', furigana: 'いのち'),
              FuriText(text: 'は'),
              FuriText(text: '尊', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'とうとい'),
      ]),
  Kanji(
      translation: NA.t('祝'),
      kanji: '祝',
      onYomi: 'シュク',
      kunYomi: 'いわ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachinotanjoubiwoiwau'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: '誕生日', furigana: 'たんじょうび'),
              FuriText(text: 'を'),
              FuriText(text: '祝', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'いわう'),
        PhraseAnswer(
            translation: NA.t('ashitahashukujitsudesu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '祝', furigana: '？', emphasize: true),
              FuriText(text: '日', furigana: 'じつ', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'しゅくじつ'),
        PhraseAnswer(
            translation: NA.t('kekkonnooiwaiwookuru'),
            phraseParts: [
              FuriText(text: '結婚', furigana: 'けっこん'),
              FuriText(text: 'の'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '祝', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '送', furigana: 'おく'),
              FuriText(text: 'る'),
            ],
            answer: 'おいわい'),
      ]),
  Kanji(
      translation: NA.t('柔'),
      kanji: '柔',
      onYomi: 'ジュウ, ニュウ',
      kunYomi: 'やわ(らかい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konopanhayawarakai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'は'),
              FuriText(text: '柔', furigana: '？', emphasize: true),
              FuriText(text: 'らかい', emphasize: true),
            ],
            answer: 'やわらかい'),
        PhraseAnswer(
            translation: NA.t('juudounoshiaiwomiru'),
            phraseParts: [
              FuriText(text: '柔', furigana: '？', emphasize: true),
              FuriText(text: '道', furigana: 'どう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '試合', furigana: 'しあい'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'じゅうどう'),
        PhraseAnswer(
            translation: NA.t('juunannakangaekatagahitsuyouda'),
            phraseParts: [
              FuriText(text: '柔', furigana: '？', emphasize: true),
              FuriText(text: '軟', furigana: 'なん', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'え'),
              FuriText(text: '方', furigana: 'かた'),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'だ'),
            ],
            answer: 'じゅうなん'),
      ]),
  Kanji(
      translation: NA.t('殿'),
      kanji: '殿',
      onYomi: 'デン',
      kunYomi: 'との, どの',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokohashindennoatodesu'),
            phraseParts: [
              FuriText(text: 'ここは'),
              FuriText(text: '神', furigana: 'しん', emphasize: true),
              FuriText(text: '殿', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '跡', furigana: 'あと'),
              FuriText(text: 'です'),
            ],
            answer: 'しんでん'),
        PhraseAnswer(
            translation: NA.t('tonosamanoyounaseikatsu'),
            phraseParts: [
              FuriText(text: '殿', furigana: '？', emphasize: true),
              FuriText(text: '様', furigana: 'さま', emphasize: true),
              FuriText(text: 'のような'),
              FuriText(text: '生活', furigana: 'せいかつ'),
            ],
            answer: 'とのさま'),
        PhraseAnswer(
            translation: NA.t('rippanakyuudenwokengakushita'),
            phraseParts: [
              FuriText(text: '立派', furigana: 'りっぱ'),
              FuriText(text: 'な'),
              FuriText(text: '宮', furigana: 'きゅう', emphasize: true),
              FuriText(text: '殿', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見学', furigana: 'けんがく'),
              FuriText(text: 'した'),
            ],
            answer: 'きゅうでん'),
      ]),
  Kanji(
      translation: NA.t('濃'),
      kanji: '濃',
      onYomi: 'ノウ',
      kunYomi: 'こ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koohiigakoi'),
            phraseParts: [
              FuriText(text: 'コーヒー', furigana: 'coffee'),
              FuriText(text: 'が'),
              FuriText(text: '濃', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'こい'),
        PhraseAnswer(
            translation: NA.t('koiirogasukidesu'),
            phraseParts: [
              FuriText(text: '濃', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '色', furigana: 'いろ'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'こい'),
        PhraseAnswer(
            translation: NA.t('juusunonoudowoshiraberu'),
            phraseParts: [
              FuriText(text: 'ジュース', furigana: 'juice'),
              FuriText(text: 'の'),
              FuriText(text: '濃', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'のうど'),
      ]),
  Kanji(
      translation: NA.t('液'),
      kanji: '液',
      onYomi: 'エキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ekitaisenzaiwotsukau'),
            phraseParts: [
              FuriText(text: '液', furigana: '？', emphasize: true),
              FuriText(text: '体', furigana: 'たい', emphasize: true),
              FuriText(text: '洗剤', furigana: 'せんざい'),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
            ],
            answer: 'えきたい'),
        PhraseAnswer(
            translation: NA.t('ketsuekinokensawosuru'),
            phraseParts: [
              FuriText(text: '血', furigana: 'けつ', emphasize: true),
              FuriText(text: '液', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '検査', furigana: 'けんさ'),
              FuriText(text: 'をする'),
            ],
            answer: 'けつえき'),
        PhraseAnswer(
            translation: NA.t('sumahonoekishougawareta'),
            phraseParts: [
              FuriText(text: 'スマホ', furigana: 'smartphone'),
              FuriText(text: 'の'),
              FuriText(text: '液', furigana: '？', emphasize: true),
              FuriText(text: '晶', furigana: 'しょう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '割', furigana: 'わ'),
              FuriText(text: 'れた'),
            ],
            answer: 'えきしょう'),
      ]),
  Kanji(
      translation: NA.t('衣'),
      kanji: '衣',
      onYomi: 'イ, エ',
      kunYomi: 'ころも, きぬ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('natsunoiruiwokatazukeru'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'の'),
              FuriText(text: '衣', furigana: '？', emphasize: true),
              FuriText(text: '類', furigana: 'るい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '片付', furigana: 'かたづ'),
              FuriText(text: 'ける'),
            ],
            answer: 'いるい'),
        PhraseAnswer(
            translation: NA.t('butaiishounikigaeru'),
            phraseParts: [
              FuriText(text: '舞台', furigana: 'ぶたい'),
              FuriText(text: '衣', furigana: '？', emphasize: true),
              FuriText(text: '装', furigana: 'しょう', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '着替', furigana: 'きが'),
              FuriText(text: 'える'),
            ],
            answer: 'いしょう'),
        PhraseAnswer(
            translation: NA.t('byouinnohakuiwokiru'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'の'),
              FuriText(text: '白', furigana: 'はく', emphasize: true),
              FuriText(text: '衣', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '着', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'はくい'),
      ]),
  Kanji(
      translation: NA.t('肩'),
      kanji: '肩',
      onYomi: 'ケン',
      kunYomi: 'かた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('katagaitai'),
            phraseParts: [
              FuriText(text: '肩', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'かた'),
        PhraseAnswer(
            translation: NA.t('katawomondekureru'),
            phraseParts: [
              FuriText(text: '肩', furigana: '？', emphasize: true),
              FuriText(text: 'をもんでくれる？'),
            ],
            answer: 'かた'),
        PhraseAnswer(
            translation: NA.t('katakorigahidoi'),
            phraseParts: [
              FuriText(text: '肩', furigana: '？', emphasize: true),
              FuriText(text: 'こり', emphasize: true),
              FuriText(text: 'がひどい'),
            ],
            answer: 'かたこり'),
      ]),
  Kanji(
      translation: NA.t('零'),
      kanji: '零',
      onYomi: 'レイ',
      kunYomi: 'ぜろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('reidodemizugakooru'),
            phraseParts: [
              FuriText(text: '零', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'が'),
              FuriText(text: '凍', furigana: 'こお'),
              FuriText(text: 'る'),
            ],
            answer: 'れいど'),
        PhraseAnswer(
            translation: NA.t('kesahareikagododatta'),
            phraseParts: [
              FuriText(text: '今朝', furigana: 'けさ'),
              FuriText(text: 'は'),
              FuriText(text: '零', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'か', emphasize: true),
              FuriText(text: '五度', furigana: 'ごど'),
              FuriText(text: 'だった'),
            ],
            answer: 'れいか'),
        PhraseAnswer(
            translation: NA.t('chichihareisaikigyoudehataraku'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '零', furigana: '？', emphasize: true),
              FuriText(text: '細', furigana: 'さい', emphasize: true),
              FuriText(text: '企業', furigana: 'きぎょう'),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'く'),
            ],
            answer: 'れいさい'),
      ]),
  Kanji(
      translation: NA.t('幼'),
      kanji: '幼',
      onYomi: 'ヨウ',
      kunYomi: 'おさな(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('musumehamadaosanai'),
            phraseParts: [
              FuriText(text: '娘', furigana: 'むすめ'),
              FuriText(text: 'はまだ'),
              FuriText(text: '幼', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'おさない'),
        PhraseAnswer(
            translation: NA.t('youchiennosenseininaritai'),
            phraseParts: [
              FuriText(text: '幼', furigana: '？', emphasize: true),
              FuriText(text: '稚', furigana: 'ち', emphasize: true),
              FuriText(text: '園', furigana: 'えん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '先生', furigana: 'せんせい'),
              FuriText(text: 'になりたい'),
            ],
            answer: 'ようちえん'),
        PhraseAnswer(
            translation: NA.t('karehawatashinoosananajimida'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '幼', furigana: '？', emphasize: true),
              FuriText(text: 'なじみ', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'おさななじみ'),
      ]),
  Kanji(
      translation: NA.t('荷'),
      kanji: '荷',
      onYomi: 'カ',
      kunYomi: 'に',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('nimotsuwoazuketai'),
            phraseParts: [
              FuriText(text: '荷', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'もつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '預', furigana: 'あず'),
              FuriText(text: 'けたい'),
            ],
            answer: 'にもつ'),
        PhraseAnswer(
            translation: NA.t('shouhinwoshukkasuru'),
            phraseParts: [
              FuriText(text: '商品', furigana: 'しょうひん'),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'しゅっ', emphasize: true),
              FuriText(text: '荷', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しゅっか'),
        PhraseAnswer(
            translation: NA.t('atarashiihonganyuukashita'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'が'),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: '荷', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'にゅうか'),
      ]),
  Kanji(
      translation: NA.t('泊'),
      kanji: '泊',
      onYomi: 'ハク',
      kunYomi: 'と(まる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tomodachinoienitomaru'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'に'),
              FuriText(text: '泊', furigana: '？', emphasize: true),
              FuriText(text: 'まる', emphasize: true),
            ],
            answer: 'とまる'),
        PhraseAnswer(
            translation: NA.t('kyoutoniippakusuru'),
            phraseParts: [
              FuriText(text: '京都', furigana: 'きょうと'),
              FuriText(text: 'に'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '泊', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いっぱく'),
        PhraseAnswer(
            translation: NA.t('hoterunoshukuhakuryoukinwoshiraberu'),
            phraseParts: [
              FuriText(text: 'ホテル', furigana: 'hotel'),
              FuriText(text: 'の'),
              FuriText(text: '宿', furigana: 'しゅく', emphasize: true),
              FuriText(text: '泊', furigana: '？', emphasize: true),
              FuriText(text: '料金', furigana: 'りょうきん'),
              FuriText(text: 'を'),
              FuriText(text: '調', furigana: 'しら'),
              FuriText(text: 'べる'),
            ],
            answer: 'しゅくはく'),
      ]),
  Kanji(
      translation: NA.t('甘'),
      kanji: '甘',
      onYomi: 'カン',
      kunYomi: 'あま(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokeekihaamasugiru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'ケーキ', furigana: 'cake'),
              FuriText(text: 'は'),
              FuriText(text: '甘', furigana: '？', emphasize: true),
              FuriText(text: 'すぎる', emphasize: true),
            ],
            answer: 'あますぎる'),
        PhraseAnswer(
            translation: NA.t('kodomowoamayakasu'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'を'),
              FuriText(text: '甘', furigana: '？', emphasize: true),
              FuriText(text: 'やかす', emphasize: true),
            ],
            answer: 'あまやかす'),
        PhraseAnswer(
            translation: NA.t('amakuchinokareewokudasai'),
            phraseParts: [
              FuriText(text: '甘', furigana: '？', emphasize: true),
              FuriText(text: '口', furigana: 'くち', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'カレー', furigana: 'curry'),
              FuriText(text: 'をください'),
            ],
            answer: 'あまくち'),
      ]),
  Kanji(
      translation: NA.t('臣'),
      kanji: '臣',
      onYomi: 'シン, ジン',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shushougadaijinwoerabu'),
            phraseParts: [
              FuriText(text: '首相', furigana: 'しゅしょう'),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '臣', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '選', furigana: 'えら'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'だいじん'),
        PhraseAnswer(
            translation: NA.t('gaimudaijinniatta'),
            phraseParts: [
              FuriText(text: '外務', furigana: 'がいむ'),
              FuriText(text: '大', furigana: 'だい', emphasize: true),
              FuriText(text: '臣', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'った'),
            ],
            answer: 'だいじん'),
        PhraseAnswer(
            translation: NA.t('kashingatonosamanitsukaeru'),
            phraseParts: [
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: '臣', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '殿様', furigana: 'とのさま'),
              FuriText(text: 'に'),
              FuriText(text: '仕', furigana: 'つか'),
              FuriText(text: 'える'),
            ],
            answer: 'かしん'),
      ]),
  Kanji(
      translation: NA.t('浅'),
      kanji: '浅',
      onYomi: 'セン',
      kunYomi: 'あさ(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokawahaasai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'は'),
              FuriText(text: '浅', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'あさい'),
        PhraseAnswer(
            translation: NA.t('asakusawokankousuru'),
            phraseParts: [
              FuriText(text: '浅', furigana: '？', emphasize: true),
              FuriText(text: '草', furigana: 'くさ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '観光', furigana: 'かんこう'),
              FuriText(text: 'する'),
            ],
            answer: 'あさくさ'),
        PhraseAnswer(
            translation: NA.t('madakeikengaasai'),
            phraseParts: [
              FuriText(text: 'まだ'),
              FuriText(text: '経験', furigana: 'けいけん'),
              FuriText(text: 'が'),
              FuriText(text: '浅', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'あさい'),
      ]),
  Kanji(
      translation: NA.t('掃'),
      kanji: '掃',
      onYomi: 'ソウ',
      kunYomi: 'は(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('maiasagenkanwohaku'),
            phraseParts: [
              FuriText(text: '毎朝玄関', furigana: 'まいあさげんかん'),
              FuriText(text: 'を'),
              FuriText(text: '掃', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'はく'),
        PhraseAnswer(
            translation: NA.t('toirewosoujisuru'),
            phraseParts: [
              FuriText(text: 'トイレ', furigana: 'toilet'),
              FuriText(text: 'を'),
              FuriText(text: '掃', furigana: '？', emphasize: true),
              FuriText(text: '除', furigana: 'じ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'そうじ'),
        PhraseAnswer(
            translation: NA.t('birunoseisounoshigotowosuru'),
            phraseParts: [
              FuriText(text: 'ビル', furigana: 'building'),
              FuriText(text: 'の'),
              FuriText(text: '清', furigana: 'せい', emphasize: true),
              FuriText(text: '掃', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'をする'),
            ],
            answer: 'せいそう'),
      ]),
  Kanji(
      translation: NA.t('雲'),
      kanji: '雲',
      onYomi: 'ウン',
      kunYomi: 'くも',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('soranikumoganai'),
            phraseParts: [
              FuriText(text: '空', furigana: 'そら'),
              FuriText(text: 'に'),
              FuriText(text: '雲', furigana: '？', emphasize: true),
              FuriText(text: 'がない'),
            ],
            answer: 'くも'),
        PhraseAnswer(
            translation: NA.t('amagumogachikazuiteiru'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あま', emphasize: true),
              FuriText(text: '雲', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'づいている'),
            ],
            answer: 'あまぐも'),
        PhraseAnswer(
            translation: NA.t('yamanouedeunkaiwomita'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'の'),
              FuriText(text: '上', furigana: 'うえ'),
              FuriText(text: 'で'),
              FuriText(text: '雲', furigana: '？', emphasize: true),
              FuriText(text: '海', furigana: 'かい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'うんかい'),
      ]),
  Kanji(
      translation: NA.t('掘'),
      kanji: '掘',
      onYomi: 'クツ',
      kunYomi: 'ほ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('inuganiwanianawohoru'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'が'),
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'に'),
              FuriText(text: '穴', furigana: 'あな'),
              FuriText(text: 'を'),
              FuriText(text: '掘', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ほる'),
        PhraseAnswer(
            translation: NA.t('hatakedeimohoriwoshita'),
            phraseParts: [
              FuriText(text: '畑', furigana: 'はたけ'),
              FuriText(text: 'で'),
              FuriText(text: '芋', furigana: 'いも', emphasize: true),
              FuriText(text: '掘', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'いもほり'),
        PhraseAnswer(
            translation: NA.t('kyouryuunohonewohakkutsusuru'),
            phraseParts: [
              FuriText(text: '恐竜', furigana: 'きょうりゅう'),
              FuriText(text: 'の'),
              FuriText(text: '骨', furigana: 'ほね'),
              FuriText(text: 'を'),
              FuriText(text: '発', furigana: 'はっ', emphasize: true),
              FuriText(text: '掘', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'はっくつ'),
      ]),
  Kanji(
      translation: NA.t('捨'),
      kanji: '捨',
      onYomi: 'シャ',
      kunYomi: 'す(てる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gomiwosuteru'),
            phraseParts: [
              FuriText(text: 'ごみを'),
              FuriText(text: '捨', furigana: '？', emphasize: true),
              FuriText(text: 'てる', emphasize: true),
            ],
            answer: 'すてる'),
        PhraseAnswer(
            translation: NA.t('shishagonyuushitekudasai'),
            phraseParts: [
              FuriText(text: '四', furigana: 'し', emphasize: true),
              FuriText(text: '捨', furigana: '？', emphasize: true),
              FuriText(text: '五', furigana: 'ご', emphasize: true),
              FuriText(text: '入', furigana: 'にゅう', emphasize: true),
              FuriText(text: 'してください'),
            ],
            answer: 'ししゃごにゅう'),
        PhraseAnswer(
            translation: NA.t('sutenekowohirotta'),
            phraseParts: [
              FuriText(text: '捨', furigana: '？', emphasize: true),
              FuriText(text: 'て', emphasize: true),
              FuriText(text: '猫', furigana: 'ねこ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '拾', furigana: 'ひろ'),
              FuriText(text: 'った'),
            ],
            answer: 'すてねこ'),
      ]),
  Kanji(
      translation: NA.t('軟'),
      kanji: '軟',
      onYomi: 'ナン',
      kunYomi: 'やわ(らかい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kononikuhayawarakai'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'は'),
              FuriText(text: '軟', furigana: '？', emphasize: true),
              FuriText(text: 'らかい', emphasize: true),
            ],
            answer: 'やわらかい'),
        PhraseAnswer(
            translation: NA.t('kizuninankouwonuru'),
            phraseParts: [
              FuriText(text: '傷', furigana: 'きず'),
              FuriText(text: 'に'),
              FuriText(text: '軟', furigana: '？', emphasize: true),
              FuriText(text: '膏', furigana: 'こう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '塗', furigana: 'ぬ'),
              FuriText(text: 'る'),
            ],
            answer: 'なんこう'),
        PhraseAnswer(
            translation: NA.t('juunantaisouwosuru'),
            phraseParts: [
              FuriText(text: '柔', furigana: 'じゅう', emphasize: true),
              FuriText(text: '軟', furigana: '？', emphasize: true),
              FuriText(text: '体操', furigana: 'たいそう'),
              FuriText(text: 'をする'),
            ],
            answer: 'じゅうなん'),
      ]),
  Kanji(
      translation: NA.t('沈'),
      kanji: '沈',
      onYomi: 'チン, ジン',
      kunYomi: 'しず(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('funegashizunda'),
            phraseParts: [
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '沈', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'しずんだ'),
        PhraseAnswer(
            translation: NA.t('uminiyuuhigashizumu'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'に'),
              FuriText(text: '夕日', furigana: 'ゆうひ'),
              FuriText(text: 'が'),
              FuriText(text: '沈', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'しずむ'),
        PhraseAnswer(
            translation: NA.t('nagaichinmokugatsuzuita'),
            phraseParts: [
              FuriText(text: '長', furigana: 'なが'),
              FuriText(text: 'い'),
              FuriText(text: '沈', furigana: '？', emphasize: true),
              FuriText(text: '黙', furigana: 'もく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '続', furigana: 'つづ'),
              FuriText(text: 'いた'),
            ],
            answer: 'ちんもく'),
      ]),
  Kanji(
      translation: NA.t('凍'),
      kanji: '凍',
      onYomi: 'トウ',
      kunYomi: 'こお(る), こご(える)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mizuumigakootteiru'),
            phraseParts: [
              FuriText(text: '湖', furigana: 'みずうみ'),
              FuriText(text: 'が'),
              FuriText(text: '凍', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'こおって'),
        PhraseAnswer(
            translation: NA.t('reitoushokuhinwoatatameru'),
            phraseParts: [
              FuriText(text: '冷', furigana: 'れい', emphasize: true),
              FuriText(text: '凍', furigana: '？', emphasize: true),
              FuriText(text: '食品', furigana: 'しょくひん'),
              FuriText(text: 'を'),
              FuriText(text: '温', furigana: 'あたた'),
              FuriText(text: 'める'),
            ],
            answer: 'れいとう'),
        PhraseAnswer(
            translation: NA.t('samukutekogoesouda'),
            phraseParts: [
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'くて'),
              FuriText(text: '凍', furigana: '？', emphasize: true),
              FuriText(text: 'えそう', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'こごえそう'),
      ]),
  Kanji(
      translation: NA.t('乳'),
      kanji: '乳',
      onYomi: 'ニュウ',
      kunYomi: 'ちち, ち',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gyuunyuuwoipponkau'),
            phraseParts: [
              FuriText(text: '牛', furigana: 'ぎゅう', emphasize: true),
              FuriText(text: '乳', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '一本買', furigana: 'いっぽんか'),
              FuriText(text: 'う'),
            ],
            answer: 'ぎゅうにゅう'),
        PhraseAnswer(
            translation: NA.t('nyuuseihinwotaberaremasen'),
            phraseParts: [
              FuriText(text: '乳', furigana: '？', emphasize: true),
              FuriText(text: '製', furigana: 'せい', emphasize: true),
              FuriText(text: '品', furigana: 'ひん', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べられません'),
            ],
            answer: 'にゅうせいひん'),
        PhraseAnswer(
            translation: NA.t('akachannibonyuuwoageru'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'ちゃんに'),
              FuriText(text: '母', furigana: 'ぼ', emphasize: true),
              FuriText(text: '乳', furigana: '？', emphasize: true),
              FuriText(text: 'をあげる'),
            ],
            answer: 'ぼにゅう'),
      ]),
  Kanji(
      translation: NA.t('恋'),
      kanji: '恋',
      onYomi: 'レン',
      kunYomi: 'こい(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kanojonikoiwoshita'),
            phraseParts: [
              FuriText(text: '彼女', furigana: 'かのじょ'),
              FuriText(text: 'に'),
              FuriText(text: '恋', furigana: '？', emphasize: true),
              FuriText(text: 'をした'),
            ],
            answer: 'こい'),
        PhraseAnswer(
            translation: NA.t('koibitotodeetosuru'),
            phraseParts: [
              FuriText(text: '恋', furigana: '？', emphasize: true),
              FuriText(text: '人', furigana: 'びと', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: 'デート', furigana: 'date'),
              FuriText(text: 'する'),
            ],
            answer: 'こいびと'),
        PhraseAnswer(
            translation: NA.t('renaishousetsuwoyomu'),
            phraseParts: [
              FuriText(text: '恋', furigana: '？', emphasize: true),
              FuriText(text: '愛', furigana: 'あい', emphasize: true),
              FuriText(text: '小説', furigana: 'しょうせつ'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'れんあい'),
      ]),
  Kanji(
      translation: NA.t('紅'),
      kanji: '紅',
      onYomi: 'コウ, ク',
      kunYomi: 'べに, くれない',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atatakaikouchawokudasai'),
            phraseParts: [
              FuriText(text: '温', furigana: 'あたた'),
              FuriText(text: 'かい'),
              FuriText(text: '紅', furigana: '？', emphasize: true),
              FuriText(text: '茶', furigana: 'ちゃ', emphasize: true),
              FuriText(text: 'をください'),
            ],
            answer: 'こうちゃ'),
        PhraseAnswer(
            translation: NA.t('kagaminomaedekuchibeniwotsukeru'),
            phraseParts: [
              FuriText(text: '鏡', furigana: 'かがみ'),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'で'),
              FuriText(text: '口', furigana: 'くち', emphasize: true),
              FuriText(text: '紅', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'くちべに'),
        PhraseAnswer(
            translation: NA.t('yamadekouyouwomiru'),
            phraseParts: [
              FuriText(text: '山', furigana: 'やま'),
              FuriText(text: 'で'),
              FuriText(text: '紅', furigana: '？', emphasize: true),
              FuriText(text: '葉', furigana: 'よう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'こうよう'),
      ]),
  Kanji(
      translation: NA.t('郊'),
      kanji: '郊',
      onYomi: 'コウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kougainiiewokatta'),
            phraseParts: [
              FuriText(text: '郊', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '家', furigana: 'いえ'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'った'),
            ],
            answer: 'こうがい'),
        PhraseAnswer(
            translation: NA.t('toukyounokinkounisumu'),
            phraseParts: [
              FuriText(text: '東京', furigana: 'とうきょう'),
              FuriText(text: 'の'),
              FuriText(text: '近', furigana: 'きん', emphasize: true),
              FuriText(text: '郊', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'む'),
            ],
            answer: 'きんこう'),
        PhraseAnswer(
            translation: NA.t('kougaihayachingayasui'),
            phraseParts: [
              FuriText(text: '郊', furigana: '？', emphasize: true),
              FuriText(text: '外', furigana: 'がい', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '家賃', furigana: 'やちん'),
              FuriText(text: 'が'),
              FuriText(text: '安', furigana: 'やす'),
              FuriText(text: 'い'),
            ],
            answer: 'こうがい'),
      ]),
  Kanji(
      translation: NA.t('腰'),
      kanji: '腰',
      onYomi: 'ヨウ',
      kunYomi: 'こし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koshigaitakutesuwarenai'),
            phraseParts: [
              FuriText(text: '腰', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'くて'),
              FuriText(text: '座', furigana: 'すわ'),
              FuriText(text: 'れない'),
            ],
            answer: 'こし'),
        PhraseAnswer(
            translation: NA.t('benchinikoshiwokakeru'),
            phraseParts: [
              FuriText(text: 'ベンチ', furigana: 'bench'),
              FuriText(text: 'に'),
              FuriText(text: '腰', furigana: '？', emphasize: true),
              FuriText(text: 'をかける'),
            ],
            answer: 'こし'),
        PhraseAnswer(
            translation: NA.t('sobohayoutsuugaaru'),
            phraseParts: [
              FuriText(text: '祖母', furigana: 'そぼ'),
              FuriText(text: 'は'),
              FuriText(text: '腰', furigana: '？', emphasize: true),
              FuriText(text: '痛', furigana: 'つう', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ようつう'),
      ]),
  Kanji(
      translation: NA.t('炭'),
      kanji: '炭',
      onYomi: 'タン',
      kunYomi: 'すみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sumidenikuwoyaku'),
            phraseParts: [
              FuriText(text: '炭', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'を'),
              FuriText(text: '焼', furigana: 'や'),
              FuriText(text: 'く'),
            ],
            answer: 'すみ'),
        PhraseAnswer(
            translation: NA.t('tansansuiwonomu'),
            phraseParts: [
              FuriText(text: '炭', furigana: '？', emphasize: true),
              FuriText(text: '酸', furigana: 'さん', emphasize: true),
              FuriText(text: '水', furigana: 'すい'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'たんさん'),
        PhraseAnswer(
            translation: NA.t('yoruhatansuikabutsuwotabenai'),
            phraseParts: [
              FuriText(text: '夜', furigana: 'よる'),
              FuriText(text: 'は'),
              FuriText(text: '炭', furigana: '？', emphasize: true),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '化', furigana: 'か', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べない'),
            ],
            answer: 'たんすいかぶつ'),
      ]),
  Kanji(
      translation: NA.t('踊'),
      kanji: '踊',
      onYomi: 'ヨウ',
      kunYomi: 'おど(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ongakuniawaseteodoru'),
            phraseParts: [
              FuriText(text: '音楽', furigana: 'おんがく'),
              FuriText(text: 'に'),
              FuriText(text: '合', furigana: 'あ'),
              FuriText(text: 'わせて'),
              FuriText(text: '踊', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'おどる'),
        PhraseAnswer(
            translation: NA.t('odoriwonaratteiru'),
            phraseParts: [
              FuriText(text: '踊', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '習', furigana: 'なら'),
              FuriText(text: 'っている'),
            ],
            answer: 'おどり'),
        PhraseAnswer(
            translation: NA.t('natsunibonodoriwosuru'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'に'),
              FuriText(text: '盆', furigana: 'ぼん', emphasize: true),
              FuriText(text: '踊', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'ぼんおどり'),
      ]),
  Kanji(
      translation: NA.t('冊'),
      kanji: '冊',
      onYomi: 'サツ',
      kunYomi: 'ふみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('honwosansatsukarita'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '冊', furigana: '？', emphasize: true),
              FuriText(text: '借', furigana: 'か'),
              FuriText(text: 'りた'),
            ],
            answer: 'さんさつ'),
        PhraseAnswer(
            translation: NA.t('konohonhajougenisatsudesu'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'は'),
              FuriText(text: '上下', furigana: 'じょうげ'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '冊', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'にさつ'),
        PhraseAnswer(
            translation: NA.t('ekidekankounosasshiwomorau'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '観光', furigana: 'かんこう'),
              FuriText(text: 'の'),
              FuriText(text: '冊', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'をもらう'),
            ],
            answer: 'さっし'),
      ]),
  Kanji(
      translation: NA.t('勇'),
      kanji: '勇',
      onYomi: 'ユウ',
      kunYomi: 'いさ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yuukiwodashitehanashikaketa'),
            phraseParts: [
              FuriText(text: '勇', furigana: '？', emphasize: true),
              FuriText(text: '気', furigana: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '出', furigana: 'だ'),
              FuriText(text: 'して'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'しかけた'),
            ],
            answer: 'ゆうき'),
        PhraseAnswer(
            translation: NA.t('yuukannashouboushi'),
            phraseParts: [
              FuriText(text: '勇', furigana: '？', emphasize: true),
              FuriText(text: '敢', furigana: 'かん', emphasize: true),
              FuriText(text: 'な'),
              FuriText(text: '消防士', furigana: 'しょうぼうし'),
            ],
            answer: 'ゆうかん'),
        PhraseAnswer(
            translation: NA.t('geemunoyuushaninaru'),
            phraseParts: [
              FuriText(text: 'ゲーム', furigana: 'game'),
              FuriText(text: 'の'),
              FuriText(text: '勇', furigana: '？', emphasize: true),
              FuriText(text: '者', furigana: 'しゃ', emphasize: true),
              FuriText(text: 'になる'),
            ],
            answer: 'ゆうしゃ'),
      ]),
  Kanji(
      translation: NA.t('械'),
      kanji: '械',
      onYomi: 'カイ',
      kunYomi: 'かせ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokikaihafurui'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: '械', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '古', furigana: 'ふる'),
              FuriText(text: 'い'),
            ],
            answer: 'きかい'),
        PhraseAnswer(
            translation: NA.t('chichihakikainitsuyoi'),
            phraseParts: [
              FuriText(text: '父', furigana: 'ちち'),
              FuriText(text: 'は'),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: '械', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '強', furigana: 'つよ'),
              FuriText(text: 'い'),
            ],
            answer: 'きかい'),
        PhraseAnswer(
            translation: NA.t('daigakudekikaikougakuwomanabu'),
            phraseParts: [
              FuriText(text: '大学', furigana: 'だいがく'),
              FuriText(text: 'で'),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: '械', furigana: '？', emphasize: true),
              FuriText(text: '工学', furigana: 'こうがく'),
              FuriText(text: 'を'),
              FuriText(text: '学', furigana: 'まな'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'きかい'),
      ]),
  Kanji(
      translation: NA.t('菜'),
      kanji: '菜',
      onYomi: 'サイ',
      kunYomi: 'な',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mainichiyasaiwotaberu'),
            phraseParts: [
              FuriText(text: '毎日', furigana: 'まいにち'),
              FuriText(text: '野', furigana: 'や', emphasize: true),
              FuriText(text: '菜', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'やさい'),
        PhraseAnswer(
            translation: NA.t('hakusaidekimuchiwotsukuru'),
            phraseParts: [
              FuriText(text: '白', furigana: 'はく', emphasize: true),
              FuriText(text: '菜', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'キムチ', furigana: 'kimchi'),
              FuriText(text: 'を'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'る'),
            ],
            answer: 'はくさい'),
        PhraseAnswer(
            translation: NA.t('nanohanagasaiteiru'),
            phraseParts: [
              FuriText(text: '菜', furigana: '？', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '花', furigana: 'はな', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: 'さ'),
              FuriText(text: 'いている'),
            ],
            answer: 'なのはな'),
      ]),
  Kanji(
      translation: NA.t('珍'),
      kanji: '珍',
      onYomi: 'チン',
      kunYomi: 'めずら(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mezurashiitoriwomita'),
            phraseParts: [
              FuriText(text: '珍', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '鳥', furigana: 'とり'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'た'),
            ],
            answer: 'めずらしい'),
        PhraseAnswer(
            translation: NA.t('gaikokunochinmiwotaberu'),
            phraseParts: [
              FuriText(text: '外国', furigana: 'がいこく'),
              FuriText(text: 'の'),
              FuriText(text: '珍', furigana: '？', emphasize: true),
              FuriText(text: '味', furigana: 'み', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べる'),
            ],
            answer: 'ちんみ'),
        PhraseAnswer(
            translation: NA.t('karegakurunohamezurashii'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'が'),
              FuriText(text: '来', furigana: 'く'),
              FuriText(text: 'るのは'),
              FuriText(text: '珍', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'めずらしい'),
      ]),
  Kanji(
      translation: NA.t('卵'),
      kanji: '卵',
      onYomi: 'ラン',
      kunYomi: 'たまご',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tamagowowaru'),
            phraseParts: [
              FuriText(text: '卵', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '割', furigana: 'わ'),
              FuriText(text: 'る'),
            ],
            answer: 'たまご'),
        PhraseAnswer(
            translation: NA.t('tamagoyakigadaisukidesu'),
            phraseParts: [
              FuriText(text: '卵', furigana: '？', emphasize: true),
              FuriText(text: '焼', furigana: 'や', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大好', furigana: 'だいす'),
              FuriText(text: 'きです'),
            ],
            answer: 'たまごやき'),
        PhraseAnswer(
            translation: NA.t('kaerunosanrannojikida'),
            phraseParts: [
              FuriText(text: 'カエル', furigana: 'frog'),
              FuriText(text: 'の'),
              FuriText(text: '産', furigana: 'さん', emphasize: true),
              FuriText(text: '卵', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '時期', furigana: 'じき'),
              FuriText(text: 'だ'),
            ],
            answer: 'さんらん'),
      ]),
  Kanji(
      translation: NA.t('湖'),
      kanji: '湖',
      onYomi: 'コ',
      kunYomi: 'みずうみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mizuumidebootoninoru'),
            phraseParts: [
              FuriText(text: '湖', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'ボート', furigana: 'boat'),
              FuriText(text: 'に'),
              FuriText(text: '乗', furigana: 'の'),
              FuriText(text: 'る'),
            ],
            answer: 'みずうみ'),
        PhraseAnswer(
            translation: NA.t('biwakohanihonichiookii'),
            phraseParts: [
              FuriText(text: '琵', furigana: 'び', emphasize: true),
              FuriText(text: '琶', furigana: 'わ', emphasize: true),
              FuriText(text: '湖', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '日本一大', furigana: 'にほんいちおお'),
              FuriText(text: 'きい'),
            ],
            answer: 'びわこ'),
        PhraseAnswer(
            translation: NA.t('kohannohoterunitomaru'),
            phraseParts: [
              FuriText(text: '湖', furigana: '？', emphasize: true),
              FuriText(text: '畔', furigana: 'はん', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ホテル', furigana: 'hotel'),
              FuriText(text: 'に'),
              FuriText(text: '泊', furigana: 'と'),
              FuriText(text: 'まる'),
            ],
            answer: 'こはん'),
      ]),
  Kanji(
      translation: NA.t('喫'),
      kanji: '喫',
      onYomi: 'キツ',
      kunYomi: 'の(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kissatendekoohiiwonomu'),
            phraseParts: [
              FuriText(text: '喫', furigana: '？', emphasize: true),
              FuriText(text: '茶', furigana: 'さ', emphasize: true),
              FuriText(text: '店', furigana: 'てん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: 'コーヒー', furigana: 'coffee'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'きっさてん'),
        PhraseAnswer(
            translation: NA.t('kitsuenshohaachiradesu'),
            phraseParts: [
              FuriText(text: '喫', furigana: '？', emphasize: true),
              FuriText(text: '煙', furigana: 'えん', emphasize: true),
              FuriText(text: '所', furigana: 'しょ'),
              FuriText(text: 'はあちらです'),
            ],
            answer: 'きつえん'),
        PhraseAnswer(
            translation: NA.t('mankitsushitaichinichidatta'),
            phraseParts: [
              FuriText(text: '満', furigana: 'まん', emphasize: true),
              FuriText(text: '喫', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
              FuriText(text: '一日', furigana: 'いちにち'),
              FuriText(text: 'だった'),
            ],
            answer: 'まんきつ'),
      ]),
  Kanji(
      translation: NA.t('干'),
      kanji: '干',
      onYomi: 'カン',
      kunYomi: 'ほ(す), ひ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sentakumonowohosu'),
            phraseParts: [
              FuriText(text: '洗濯物', furigana: 'せんたくもの'),
              FuriText(text: 'を'),
              FuriText(text: '干', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'ほす'),
        PhraseAnswer(
            translation: NA.t('umeboshihasuppai'),
            phraseParts: [
              FuriText(text: '梅', furigana: 'うめ', emphasize: true),
              FuriText(text: '干', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: 'はすっぱい'),
            ],
            answer: 'うめぼし'),
        PhraseAnswer(
            translation: NA.t('yasainosuibungahettehikarabita'),
            phraseParts: [
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'の'),
              FuriText(text: '水分', furigana: 'すいぶん'),
              FuriText(text: 'が'),
              FuriText(text: '減', furigana: 'へ'),
              FuriText(text: 'って'),
              FuriText(text: '干', furigana: '？', emphasize: true),
              FuriText(text: 'からびた', emphasize: true),
            ],
            answer: 'ひからびた'),
      ]),
  Kanji(
      translation: NA.t('虫'),
      kanji: '虫',
      onYomi: 'チュウ, キ',
      kunYomi: 'むし',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('watashihamushiganigatedesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '虫', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '苦手', furigana: 'にがて'),
              FuriText(text: 'です'),
            ],
            answer: 'むし'),
        PhraseAnswer(
            translation: NA.t('konchuunohonwoyomu'),
            phraseParts: [
              FuriText(text: '昆', furigana: 'こん', emphasize: true),
              FuriText(text: '虫', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'を'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'む'),
            ],
            answer: 'こんちゅう'),
        PhraseAnswer(
            translation: NA.t('nerumaenihawomigakanaitomushibaninaru'),
            phraseParts: [
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'る'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'に'),
              FuriText(text: '歯', furigana: 'は'),
              FuriText(text: 'を'),
              FuriText(text: '磨', furigana: 'みが'),
              FuriText(text: 'かないと'),
              FuriText(text: '虫', furigana: '？', emphasize: true),
              FuriText(text: '歯', furigana: 'ば', emphasize: true),
              FuriText(text: 'になる'),
            ],
            answer: 'むしば'),
      ]),
  Kanji(
      translation: NA.t('刷'),
      kanji: '刷',
      onYomi: 'サツ',
      kunYomi: 'す(る), は(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('chizuwoinsatsusuru'),
            phraseParts: [
              FuriText(text: '地図', furigana: 'ちず'),
              FuriText(text: 'を'),
              FuriText(text: '印', furigana: 'いん', emphasize: true),
              FuriText(text: '刷', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'いんさつ'),
        PhraseAnswer(
            translation: NA.t('posutaawosuru'),
            phraseParts: [
              FuriText(text: 'ポスター', furigana: 'poster'),
              FuriText(text: 'を'),
              FuriText(text: '刷', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'する'),
        PhraseAnswer(
            translation: NA.t('insatsushonigenkouwookuru'),
            phraseParts: [
              FuriText(text: '印', furigana: 'いん', emphasize: true),
              FuriText(text: '刷', furigana: '？', emphasize: true),
              FuriText(text: '所', furigana: 'しょ'),
              FuriText(text: 'に'),
              FuriText(text: '原稿', furigana: 'げんこう'),
              FuriText(text: 'を'),
              FuriText(text: '送', furigana: 'おく'),
              FuriText(text: 'る'),
            ],
            answer: 'いんさつ'),
      ]),
  Kanji(
      translation: NA.t('湯'),
      kanji: '湯',
      onYomi: 'トウ',
      kunYomi: 'ゆ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oyuwowakasu'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '湯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '沸', furigana: 'わ'),
              FuriText(text: 'かす'),
            ],
            answer: 'おゆ'),
        PhraseAnswer(
            translation: NA.t('kinjonosentouniiku'),
            phraseParts: [
              FuriText(text: '近所', furigana: 'きんじょ'),
              FuriText(text: 'の'),
              FuriText(text: '銭', furigana: 'せん', emphasize: true),
              FuriText(text: '湯', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'く'),
            ],
            answer: 'せんとう'),
        PhraseAnswer(
            translation: NA.t('kappuraamenninettouwososogu'),
            phraseParts: [
              FuriText(text: 'カップラーメン', furigana: 'cup ramen'),
              FuriText(text: 'に'),
              FuriText(text: '熱', furigana: 'ねっ', emphasize: true),
              FuriText(text: '湯', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '注', furigana: 'そそ'),
              FuriText(text: 'ぐ'),
            ],
            answer: 'ねっとう'),
      ]),
  Kanji(
      translation: NA.t('溶'),
      kanji: '溶',
      onYomi: 'ヨウ',
      kunYomi: 'と(ける)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('aisugatoketa'),
            phraseParts: [
              FuriText(text: 'アイス', furigana: 'ice cream'),
              FuriText(text: 'が'),
              FuriText(text: '溶', furigana: '？', emphasize: true),
              FuriText(text: 'けた', emphasize: true),
            ],
            answer: 'とけた'),
        PhraseAnswer(
            translation: NA.t('satouwooyunitokasu'),
            phraseParts: [
              FuriText(text: '砂糖', furigana: 'さとう'),
              FuriText(text: 'をお'),
              FuriText(text: '湯', furigana: 'ゆ'),
              FuriText(text: 'に'),
              FuriText(text: '溶', furigana: '？', emphasize: true),
              FuriText(text: 'かす', emphasize: true),
            ],
            answer: 'とかす'),
        PhraseAnswer(
            translation: NA.t('yougangaumininagareru'),
            phraseParts: [
              FuriText(text: '溶', furigana: '？', emphasize: true),
              FuriText(text: '岩', furigana: 'がん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'に'),
              FuriText(text: '流', furigana: 'なが'),
              FuriText(text: 'れる'),
            ],
            answer: 'ようがん'),
      ]),
  Kanji(
      translation: NA.t('鉱'),
      kanji: '鉱',
      onYomi: 'コウ',
      kunYomi: 'あらがね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kouzandehataraiteita'),
            phraseParts: [
              FuriText(text: '鉱', furigana: '？', emphasize: true),
              FuriText(text: '山', furigana: 'ざん', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '働', furigana: 'はたら'),
              FuriText(text: 'いていた'),
            ],
            answer: 'こうざん'),
        PhraseAnswer(
            translation: NA.t('kireinakousekiwoatsumeru'),
            phraseParts: [
              FuriText(text: 'きれいな'),
              FuriText(text: '鉱', furigana: '？', emphasize: true),
              FuriText(text: '石', furigana: 'せき', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'める'),
            ],
            answer: 'こうせき'),
        PhraseAnswer(
            translation: NA.t('konomizuhakoubutsugaooi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'は'),
              FuriText(text: '鉱', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'ぶつ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'こうぶつ'),
      ]),
  Kanji(
      translation: NA.t('涙'),
      kanji: '涙',
      onYomi: 'ルイ',
      kunYomi: 'なみだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('namidagoedehanasu'),
            phraseParts: [
              FuriText(text: '涙', furigana: '？', emphasize: true),
              FuriText(text: '声', furigana: 'ごえ', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'なみだごえ'),
        PhraseAnswer(
            translation: NA.t('ureshikutenamidagadeta'),
            phraseParts: [
              FuriText(text: 'うれしくて'),
              FuriText(text: '涙', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'なみだ'),
        PhraseAnswer(
            translation: NA.t('hankachidenamidawofuku'),
            phraseParts: [
              FuriText(text: 'ハンカチ', furigana: 'handkerchief'),
              FuriText(text: 'で'),
              FuriText(text: '涙', furigana: '？', emphasize: true),
              FuriText(text: 'をふく'),
            ],
            answer: 'なみだ'),
      ]),
  Kanji(
      translation: NA.t('匹'),
      kanji: '匹',
      onYomi: 'ヒツ',
      kunYomi: 'ひき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('inuwoippikikatteiru'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'を'),
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '匹', furigana: '？', emphasize: true),
              FuriText(text: '飼', furigana: 'か'),
              FuriText(text: 'っている'),
            ],
            answer: 'いっぴき'),
        PhraseAnswer(
            translation: NA.t('nekogasanbikiiru'),
            phraseParts: [
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'が'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '匹', furigana: '？', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'さんびき'),
        PhraseAnswer(
            translation: NA.t('kawadesakanawonihikitsutta'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'で'),
              FuriText(text: '魚', furigana: 'さかな'),
              FuriText(text: 'を'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '匹', furigana: '？', emphasize: true),
              FuriText(text: '釣', furigana: 'つ'),
              FuriText(text: 'った'),
            ],
            answer: 'にひき'),
      ]),
  Kanji(
      translation: NA.t('孫'),
      kanji: '孫',
      onYomi: 'ソン',
      kunYomi: 'まご',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('magogasanninimasu'),
            phraseParts: [
              FuriText(text: '孫', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '三人', furigana: 'さんにん'),
              FuriText(text: 'います'),
            ],
            answer: 'まご'),
        PhraseAnswer(
            translation: NA.t('magoniaunogatanoshimida'),
            phraseParts: [
              FuriText(text: '孫', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '会', furigana: 'あ'),
              FuriText(text: 'うのが'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しみだ'),
            ],
            answer: 'まご'),
        PhraseAnswer(
            translation: NA.t('shisonnotamenishizenwomamoru'),
            phraseParts: [
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: '孫', furigana: '？', emphasize: true),
              FuriText(text: 'のために'),
              FuriText(text: '自然', furigana: 'しぜん'),
              FuriText(text: 'を'),
              FuriText(text: '守', furigana: 'まも'),
              FuriText(text: 'る'),
            ],
            answer: 'しそん'),
      ]),
  Kanji(
      translation: NA.t('鋭'),
      kanji: '鋭',
      onYomi: 'エイ',
      kunYomi: 'するど(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kononaifuhasurudoi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: 'ナイフ', furigana: 'knife'),
              FuriText(text: 'は'),
              FuriText(text: '鋭', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'するどい'),
        PhraseAnswer(
            translation: NA.t('surudoishitsumondesune'),
            phraseParts: [
              FuriText(text: '鋭', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '質問', furigana: 'しつもん'),
              FuriText(text: 'ですね'),
            ],
            answer: 'するどい'),
        PhraseAnswer(
            translation: NA.t('inuhasurudoihanawomotsu'),
            phraseParts: [
              FuriText(text: '犬', furigana: 'いぬ'),
              FuriText(text: 'は'),
              FuriText(text: '鋭', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '鼻', furigana: 'はな'),
              FuriText(text: 'を'),
              FuriText(text: '持', furigana: 'も'),
              FuriText(text: 'つ'),
            ],
            answer: 'するどい'),
      ]),
  Kanji(
      translation: NA.t('枝'),
      kanji: '枝',
      onYomi: 'シ',
      kunYomi: 'えだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kinoedagaoreta'),
            phraseParts: [
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'の'),
              FuriText(text: '枝', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '折', furigana: 'お'),
              FuriText(text: 'れた'),
            ],
            answer: 'えだ'),
        PhraseAnswer(
            translation: NA.t('kaminoedagewokiru'),
            phraseParts: [
              FuriText(text: '髪', furigana: 'かみ'),
              FuriText(text: 'の'),
              FuriText(text: '枝', furigana: '？', emphasize: true),
              FuriText(text: '毛', furigana: 'げ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'る'),
            ],
            answer: 'えだげ'),
        PhraseAnswer(
            translation: NA.t('edamametobiiruwokudasai'),
            phraseParts: [
              FuriText(text: '枝', furigana: '？', emphasize: true),
              FuriText(text: '豆', furigana: 'まめ', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: 'ビール', furigana: 'beer'),
              FuriText(text: 'をください'),
            ],
            answer: 'えだまめ'),
      ]),
  Kanji(
      translation: NA.t('塗'),
      kanji: '塗',
      onYomi: 'ト',
      kunYomi: 'ぬ(る), ぬ(り)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kabenipenkiwonuru'),
            phraseParts: [
              FuriText(text: '壁', furigana: 'かべ'),
              FuriText(text: 'に'),
              FuriText(text: 'ペンキ', furigana: 'paint'),
              FuriText(text: 'を'),
              FuriText(text: '塗', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ぬる'),
        PhraseAnswer(
            translation: NA.t('kizunikusuriwonuru'),
            phraseParts: [
              FuriText(text: '傷', furigana: 'きず'),
              FuriText(text: 'に'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'を'),
              FuriText(text: '塗', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ぬる'),
        PhraseAnswer(
            translation: NA.t('pannibataawonuru'),
            phraseParts: [
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'に'),
              FuriText(text: 'バター', furigana: 'butter'),
              FuriText(text: 'を'),
              FuriText(text: '塗', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'ぬる'),
      ]),
  Kanji(
      translation: NA.t('軒'),
      kanji: '軒',
      onYomi: 'ケン',
      kunYomi: 'のき',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konotoorinipanyaganikenaru'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'りに'),
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: '屋', furigana: 'や'),
              FuriText(text: 'が'),
              FuriText(text: '二', furigana: 'に', emphasize: true),
              FuriText(text: '軒', furigana: '？', emphasize: true),
              FuriText(text: 'ある'),
            ],
            answer: 'にけん'),
        PhraseAnswer(
            translation: NA.t('ikkenyanisumitai'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '軒', furigana: '？', emphasize: true),
              FuriText(text: '家', furigana: 'や', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '住', furigana: 'す'),
              FuriText(text: 'みたい'),
            ],
            answer: 'いっけんや'),
        PhraseAnswer(
            translation: NA.t('nokishitadeamayadorisuru'),
            phraseParts: [
              FuriText(text: '軒', furigana: '？', emphasize: true),
              FuriText(text: '下', furigana: 'した', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '雨宿', furigana: 'あまやど'),
              FuriText(text: 'りする'),
            ],
            answer: 'のきした'),
      ]),
  Kanji(
      translation: NA.t('毒'),
      kanji: '毒',
      onYomi: 'ドク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokinokonihadokugaaru'),
            phraseParts: [
              FuriText(text: 'このきのこには'),
              FuriText(text: '毒', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'どく'),
        PhraseAnswer(
            translation: NA.t('tewoshoudokusuru'),
            phraseParts: [
              FuriText(text: '手', furigana: 'て'),
              FuriText(text: 'を'),
              FuriText(text: '消', furigana: 'しょう', emphasize: true),
              FuriText(text: '毒', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しょうどく'),
        PhraseAnswer(
            translation: NA.t('shokuchuudokuninatta'),
            phraseParts: [
              FuriText(text: '食', furigana: 'しょく', emphasize: true),
              FuriText(text: '中', furigana: 'ちゅう', emphasize: true),
              FuriText(text: '毒', furigana: '？', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'しょくちゅうどく'),
      ]),
  Kanji(
      translation: NA.t('叫'),
      kanji: '叫',
      onYomi: 'キョウ',
      kunYomi: 'さけ(ぶ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oogoedesakebu'),
            phraseParts: [
              FuriText(text: '大声', furigana: 'おおごえ'),
              FuriText(text: 'で'),
              FuriText(text: '叫', furigana: '？', emphasize: true),
              FuriText(text: 'ぶ', emphasize: true),
            ],
            answer: 'さけぶ'),
        PhraseAnswer(
            translation: NA.t('sotokarasakebikoegakikoeta'),
            phraseParts: [
              FuriText(text: '外', furigana: 'そと'),
              FuriText(text: 'から'),
              FuriText(text: '叫', furigana: '？', emphasize: true),
              FuriText(text: 'び', emphasize: true),
              FuriText(text: '声', furigana: 'こえ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '聞', furigana: 'き'),
              FuriText(text: 'こえた'),
            ],
            answer: 'さけびこえ'),
        PhraseAnswer(
            translation: NA.t('uminimukattesakenda'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'に'),
              FuriText(text: '向', furigana: 'む'),
              FuriText(text: 'かって'),
              FuriText(text: '叫', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'さけんだ'),
      ]),
  Kanji(
      translation: NA.t('拝'),
      kanji: '拝',
      onYomi: 'ハイ',
      kunYomi: 'おが(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('jinjadeogamu'),
            phraseParts: [
              FuriText(text: '神社', furigana: 'じんじゃ'),
              FuriText(text: 'で'),
              FuriText(text: '拝', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'おがむ'),
        PhraseAnswer(
            translation: NA.t('meeruwohaikenshimashita'),
            phraseParts: [
              FuriText(text: 'メール', furigana: 'email'),
              FuriText(text: 'を'),
              FuriText(text: '拝', furigana: '？', emphasize: true),
              FuriText(text: '見', furigana: 'けん', emphasize: true),
              FuriText(text: 'しました'),
            ],
            answer: 'はいけん'),
        PhraseAnswer(
            translation: NA.t('oteranisanpaisuru'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'に'),
              FuriText(text: '参', furigana: 'さん', emphasize: true),
              FuriText(text: '拝', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'さんぱい'),
      ]),
  Kanji(
      translation: NA.t('氷'),
      kanji: '氷',
      onYomi: 'ヒョウ',
      kunYomi: 'こおり, ひ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gurasunikooriwoireru'),
            phraseParts: [
              FuriText(text: 'グラス', furigana: 'glass'),
              FuriText(text: 'に'),
              FuriText(text: '氷', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'こおり'),
        PhraseAnswer(
            translation: NA.t('natsuhakakigoorigatabetai'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'は'),
              FuriText(text: 'かき', emphasize: true),
              FuriText(text: '氷', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べたい'),
            ],
            answer: 'かきごおり'),
        PhraseAnswer(
            translation: NA.t('hyougagatoketeiru'),
            phraseParts: [
              FuriText(text: '氷', furigana: '？', emphasize: true),
              FuriText(text: '河', furigana: 'が', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '解', furigana: 'と'),
              FuriText(text: 'けている'),
            ],
            answer: 'ひょうが'),
      ]),
  Kanji(
      translation: NA.t('乾'),
      kanji: '乾',
      onYomi: 'カン',
      kunYomi: 'かわ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sentakumonogakawaita'),
            phraseParts: [
              FuriText(text: '洗濯物', furigana: 'せんたくもの'),
              FuriText(text: 'が'),
              FuriText(text: '乾', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'かわいた'),
        PhraseAnswer(
            translation: NA.t('kuukigakansoushiteiru'),
            phraseParts: [
              FuriText(text: '空気', furigana: 'くうき'),
              FuriText(text: 'が'),
              FuriText(text: '乾', furigana: '？', emphasize: true),
              FuriText(text: '燥', furigana: 'そう', emphasize: true),
              FuriText(text: 'している'),
            ],
            answer: 'かんそう'),
        PhraseAnswer(
            translation: NA.t('yuushouwoiwattekanpaishita'),
            phraseParts: [
              FuriText(text: '優勝', furigana: 'ゆうしょう'),
              FuriText(text: 'を'),
              FuriText(text: '祝', furigana: 'いわ'),
              FuriText(text: 'って'),
              FuriText(text: '乾', furigana: '？', emphasize: true),
              FuriText(text: '杯', furigana: 'ぱい', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'かんぱい'),
      ]),
  Kanji(
      translation: NA.t('棒'),
      kanji: '棒',
      onYomi: 'ボウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('boudejimenniewokaku'),
            phraseParts: [
              FuriText(text: '棒', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '地面', furigana: 'じめん'),
              FuriText(text: 'に'),
              FuriText(text: '絵', furigana: 'え'),
              FuriText(text: 'をかく'),
            ],
            answer: 'ぼう'),
        PhraseAnswer(
            translation: NA.t('tetsuboudeasobu'),
            phraseParts: [
              FuriText(text: '鉄', furigana: 'てつ', emphasize: true),
              FuriText(text: '棒', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '遊', furigana: 'あそ'),
              FuriText(text: 'ぶ'),
            ],
            answer: 'てつぼう'),
        PhraseAnswer(
            translation: NA.t('dorobounihairareta'),
            phraseParts: [
              FuriText(text: '泥', furigana: 'どろ', emphasize: true),
              FuriText(text: '棒', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'られた'),
            ],
            answer: 'どろぼう'),
      ]),
  Kanji(
      translation: NA.t('祈'),
      kanji: '祈',
      onYomi: 'キ',
      kunYomi: 'いの(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('goukakuwoinoru'),
            phraseParts: [
              FuriText(text: '合格', furigana: 'ごうかく'),
              FuriText(text: 'を'),
              FuriText(text: '祈', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'いのる'),
        PhraseAnswer(
            translation: NA.t('kamisamaniinoriwosasageru'),
            phraseParts: [
              FuriText(text: '神様', furigana: 'かみさま'),
              FuriText(text: 'に'),
              FuriText(text: '祈', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'をささげる'),
            ],
            answer: 'いのり'),
        PhraseAnswer(
            translation: NA.t('bujiwoinotteimasu'),
            phraseParts: [
              FuriText(text: '無事', furigana: 'ぶじ'),
              FuriText(text: 'を'),
              FuriText(text: '祈', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'います'),
            ],
            answer: 'いのって'),
      ]),
  Kanji(
      translation: NA.t('拾'),
      kanji: '拾',
      onYomi: 'シュウ',
      kunYomi: 'ひろ(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('michideokanewohirotta'),
            phraseParts: [
              FuriText(text: '道', furigana: 'みち'),
              FuriText(text: 'でお'),
              FuriText(text: '金', furigana: 'かね'),
              FuriText(text: 'を'),
              FuriText(text: '拾', furigana: '？', emphasize: true),
              FuriText(text: 'った', emphasize: true),
            ],
            answer: 'ひろった'),
        PhraseAnswer(
            translation: NA.t('kouendegomiwohirou'),
            phraseParts: [
              FuriText(text: '公園', furigana: 'こうえん'),
              FuriText(text: 'でごみを'),
              FuriText(text: '拾', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'ひろう'),
        PhraseAnswer(
            translation: NA.t('umidekaiwohirou'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'で'),
              FuriText(text: '貝', furigana: 'かい'),
              FuriText(text: 'を'),
              FuriText(text: '拾', furigana: '？', emphasize: true),
              FuriText(text: 'う', emphasize: true),
            ],
            answer: 'ひろう'),
      ]),
  Kanji(
      translation: NA.t('粉'),
      kanji: '粉',
      onYomi: 'フン',
      kunYomi: 'こ, こな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('komugikonawokattekite'),
            phraseParts: [
              FuriText(text: '小', furigana: 'こ', emphasize: true),
              FuriText(text: '麦', furigana: 'むぎ', emphasize: true),
              FuriText(text: '粉', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'ってきて'),
            ],
            answer: 'こむぎこな'),
        PhraseAnswer(
            translation: NA.t('konokusurihakonada'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '薬', furigana: 'くすり'),
              FuriText(text: 'は'),
              FuriText(text: '粉', furigana: '？', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'こな'),
        PhraseAnswer(
            translation: NA.t('watashihakafunshoudesu'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'は'),
              FuriText(text: '花', furigana: 'か', emphasize: true),
              FuriText(text: '粉', furigana: '？', emphasize: true),
              FuriText(text: '症', furigana: 'しょう', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'かふんしょう'),
      ]),
  Kanji(
      translation: NA.t('糸'),
      kanji: '糸',
      onYomi: 'シ',
      kunYomi: 'いと',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hariniitowotoosu'),
            phraseParts: [
              FuriText(text: '針', furigana: 'はり'),
              FuriText(text: 'に'),
              FuriText(text: '糸', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '通', furigana: 'とお'),
              FuriText(text: 'す'),
            ],
            answer: 'いと'),
        PhraseAnswer(
            translation: NA.t('itogakireta'),
            phraseParts: [
              FuriText(text: '糸', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '切', furigana: 'き'),
              FuriText(text: 'れた'),
            ],
            answer: 'いと'),
        PhraseAnswer(
            translation: NA.t('akaikeitowokau'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'い'),
              FuriText(text: '毛', furigana: 'け', emphasize: true),
              FuriText(text: '糸', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'けいと'),
      ]),
  Kanji(
      translation: NA.t('綿'),
      kanji: '綿',
      onYomi: 'メン',
      kunYomi: 'わた',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mennoshatsugasukida'),
            phraseParts: [
              FuriText(text: '綿', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'シャツ', furigana: 'shirt'),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きだ'),
            ],
            answer: 'めん'),
        PhraseAnswer(
            translation: NA.t('mimiwomenboudesoujisuru'),
            phraseParts: [
              FuriText(text: '耳', furigana: 'みみ'),
              FuriText(text: 'を'),
              FuriText(text: '綿', furigana: '？', emphasize: true),
              FuriText(text: '棒', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '掃除', furigana: 'そうじ'),
              FuriText(text: 'する'),
            ],
            answer: 'めんぼう'),
        PhraseAnswer(
            translation: NA.t('matsuridewataamewokau'),
            phraseParts: [
              FuriText(text: '祭', furigana: 'まつ'),
              FuriText(text: 'りで'),
              FuriText(text: '綿', furigana: '？', emphasize: true),
              FuriText(text: 'あめ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'わたあめ'),
      ]),
  Kanji(
      translation: NA.t('汗'),
      kanji: '汗',
      onYomi: 'カン',
      kunYomi: 'あせ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atsukuteasedakuninatta'),
            phraseParts: [
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'くて'),
              FuriText(text: '汗', furigana: '？', emphasize: true),
              FuriText(text: 'だく', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'あせだく'),
        PhraseAnswer(
            translation: NA.t('hashitteasewokaita'),
            phraseParts: [
              FuriText(text: '走', furigana: 'はし'),
              FuriText(text: 'って'),
              FuriText(text: '汗', furigana: '？', emphasize: true),
              FuriText(text: 'をかいた'),
            ],
            answer: 'あせ'),
        PhraseAnswer(
            translation: NA.t('taorudeasewofuku'),
            phraseParts: [
              FuriText(text: 'タオル', furigana: 'towel'),
              FuriText(text: 'で'),
              FuriText(text: '汗', furigana: '？', emphasize: true),
              FuriText(text: 'をふく'),
            ],
            answer: 'あせ'),
      ]),
  Kanji(
      translation: NA.t('銅'),
      kanji: '銅',
      onYomi: 'ドウ',
      kunYomi: 'あかがね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('orinpikkudedoumedaruwototta'),
            phraseParts: [
              FuriText(text: 'オリンピック', furigana: 'Olympics'),
              FuriText(text: 'で'),
              FuriText(text: '銅', furigana: '？', emphasize: true),
              FuriText(text: 'メダル', furigana: 'medal'),
              FuriText(text: 'を'),
              FuriText(text: '取', furigana: 'と'),
              FuriText(text: 'った'),
            ],
            answer: 'どう'),
        PhraseAnswer(
            translation: NA.t('douzounomaedeshashinwotoru'),
            phraseParts: [
              FuriText(text: '銅', furigana: '？', emphasize: true),
              FuriText(text: '像', furigana: 'ぞう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '前', furigana: 'まえ'),
              FuriText(text: 'で'),
              FuriText(text: '写真', furigana: 'しゃしん'),
              FuriText(text: 'を'),
              FuriText(text: '撮', furigana: 'と'),
              FuriText(text: 'る'),
            ],
            answer: 'どうぞう'),
        PhraseAnswer(
            translation: NA.t('juuentamahadoudedekiteiru'),
            phraseParts: [
              FuriText(text: '十円玉', furigana: 'じゅうえんたま'),
              FuriText(text: 'は'),
              FuriText(text: '銅', furigana: '？', emphasize: true),
              FuriText(text: 'でできている'),
            ],
            answer: 'どう'),
      ]),
  Kanji(
      translation: NA.t('湿'),
      kanji: '湿',
      onYomi: 'シツ',
      kunYomi: 'しめ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('koshinishippuwoharu'),
            phraseParts: [
              FuriText(text: '腰', furigana: 'こし'),
              FuriText(text: 'に'),
              FuriText(text: '湿', furigana: '？', emphasize: true),
              FuriText(text: '布', furigana: 'ぷ', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '貼', furigana: 'は'),
              FuriText(text: 'る'),
            ],
            answer: 'しっぷ'),
        PhraseAnswer(
            translation: NA.t('taorugamadashimetteiru'),
            phraseParts: [
              FuriText(text: 'タオル', furigana: 'towel'),
              FuriText(text: 'がまだ'),
              FuriText(text: '湿', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'しめって'),
        PhraseAnswer(
            translation: NA.t('nihonnonatsuhashitsudogatakai'),
            phraseParts: [
              FuriText(text: '日本', furigana: 'にほん'),
              FuriText(text: 'の'),
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'は'),
              FuriText(text: '湿', furigana: '？', emphasize: true),
              FuriText(text: '度', furigana: 'ど', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
            ],
            answer: 'しつど'),
      ]),
  Kanji(
      translation: NA.t('瓶'),
      kanji: '瓶',
      onYomi: 'ビン',
      kunYomi: 'かめ, へい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('binnofutagaakanai'),
            phraseParts: [
              FuriText(text: '瓶', furigana: '？', emphasize: true),
              FuriText(text: 'のふたが'),
              FuriText(text: '開', furigana: 'あ'),
              FuriText(text: 'かない'),
            ],
            answer: 'びん'),
        PhraseAnswer(
            translation: NA.t('kabinnihanawokazaru'),
            phraseParts: [
              FuriText(text: '花', furigana: 'か', emphasize: true),
              FuriText(text: '瓶', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'を'),
              FuriText(text: '飾', furigana: 'かざ'),
              FuriText(text: 'る'),
            ],
            answer: 'かびん'),
        PhraseAnswer(
            translation: NA.t('akibinwosuteru'),
            phraseParts: [
              FuriText(text: '空', furigana: 'あ', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '瓶', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '捨', furigana: 'す'),
              FuriText(text: 'てる'),
            ],
            answer: 'あきびん'),
      ]),
  Kanji(
      translation: NA.t('咲'),
      kanji: '咲',
      onYomi: 'ショウ',
      kunYomi: 'さ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sakuragasaita'),
            phraseParts: [
              FuriText(text: '桜', furigana: 'さくら'),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'さいた'),
        PhraseAnswer(
            translation: NA.t('niwanibaragasaiteiru'),
            phraseParts: [
              FuriText(text: '庭', furigana: 'にわ'),
              FuriText(text: 'に'),
              FuriText(text: 'バラ', furigana: 'rose'),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: '？', emphasize: true),
              FuriText(text: 'いて', emphasize: true),
              FuriText(text: 'いる'),
            ],
            answer: 'さいて'),
        PhraseAnswer(
            translation: NA.t('hanagasakukisetsuninatta'),
            phraseParts: [
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: '季節', furigana: 'きせつ'),
              FuriText(text: 'になった'),
            ],
            answer: 'さく'),
      ]),
  Kanji(
      translation: NA.t('召'),
      kanji: '召',
      onYomi: 'ショウ',
      kunYomi: 'め(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('douzomeshiagattekudasai'),
            phraseParts: [
              FuriText(text: 'どうぞ'),
              FuriText(text: '召', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: '上', furigana: 'あ', emphasize: true),
              FuriText(text: 'がって', emphasize: true),
              FuriText(text: 'ください'),
            ],
            answer: 'めしあがって'),
        PhraseAnswer(
            translation: NA.t('senshuwoshoushuusuru'),
            phraseParts: [
              FuriText(text: '選手', furigana: 'せんしゅ'),
              FuriText(text: 'を'),
              FuriText(text: '召', furigana: '？', emphasize: true),
              FuriText(text: '集', furigana: 'しゅう', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'しょうしゅう'),
        PhraseAnswer(
            translation: NA.t('omeshimonowooazukarishimasu'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '召', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'をお'),
              FuriText(text: '預', furigana: 'あず'),
              FuriText(text: 'かりします'),
            ],
            answer: 'おめしもの'),
      ]),
  Kanji(
      translation: NA.t('缶'),
      kanji: '缶',
      onYomi: 'カン',
      kunYomi: 'かま',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kankoohiiwokau'),
            phraseParts: [
              FuriText(text: '缶', furigana: '？', emphasize: true),
              FuriText(text: 'コーヒー', furigana: 'coffee'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'かん'),
        PhraseAnswer(
            translation: NA.t('akikanhakokonisutetekudasai'),
            phraseParts: [
              FuriText(text: '空', furigana: 'あ', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: '缶', furigana: '？', emphasize: true),
              FuriText(text: 'はここに'),
              FuriText(text: '捨', furigana: 'す'),
              FuriText(text: 'ててください'),
            ],
            answer: 'あきかん'),
        PhraseAnswer(
            translation: NA.t('kanzumenotsunawotsukau'),
            phraseParts: [
              FuriText(text: '缶', furigana: '？', emphasize: true),
              FuriText(text: '詰', furigana: 'づめ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'ツナ', furigana: 'tuna'),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'う'),
            ],
            answer: 'かんづめ'),
      ]),
  Kanji(
      translation: NA.t('隻'),
      kanji: '隻',
      onYomi: 'セキ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minatonifunegasansekiaru'),
            phraseParts: [
              FuriText(text: '港', furigana: 'みなと'),
              FuriText(text: 'に'),
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '三', furigana: 'さん', emphasize: true),
              FuriText(text: '隻', furigana: '？', emphasize: true),
              FuriText(text: 'ある'),
            ],
            answer: 'さんせき'),
        PhraseAnswer(
            translation: NA.t('issekinofunegamieta'),
            phraseParts: [
              FuriText(text: '一', furigana: 'いっ', emphasize: true),
              FuriText(text: '隻', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'えた'),
            ],
            answer: 'いっせき'),
        PhraseAnswer(
            translation: NA.t('suusekinofunegaatsumatta'),
            phraseParts: [
              FuriText(text: '数', furigana: 'すう', emphasize: true),
              FuriText(text: '隻', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '船', furigana: 'ふね'),
              FuriText(text: 'が'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'まった'),
            ],
            answer: 'すうせき'),
      ]),
  Kanji(
      translation: NA.t('脂'),
      kanji: '脂',
      onYomi: 'シ',
      kunYomi: 'あぶら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kononikuhaaburagaooi'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '肉', furigana: 'にく'),
              FuriText(text: 'は'),
              FuriText(text: '脂', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '多', furigana: 'おお'),
              FuriText(text: 'い'),
            ],
            answer: 'あぶら'),
        PhraseAnswer(
            translation: NA.t('shibouwoherashitai'),
            phraseParts: [
              FuriText(text: '脂', furigana: '？', emphasize: true),
              FuriText(text: '肪', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '減', furigana: 'へ'),
              FuriText(text: 'らしたい'),
            ],
            answer: 'しぼう'),
        PhraseAnswer(
            translation: NA.t('aburakkoiryourihanigateda'),
            phraseParts: [
              FuriText(text: '脂', furigana: '？', emphasize: true),
              FuriText(text: 'っこい', emphasize: true),
              FuriText(text: '料理', furigana: 'りょうり'),
              FuriText(text: 'は'),
              FuriText(text: '苦手', furigana: 'にがて'),
              FuriText(text: 'だ'),
            ],
            answer: 'あぶらっこい'),
      ]),
  Kanji(
      translation: NA.t('蒸'),
      kanji: '蒸',
      onYomi: 'ジョウ, セイ',
      kunYomi: 'む(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('yasaiwomusu'),
            phraseParts: [
              FuriText(text: '野菜', furigana: 'やさい'),
              FuriText(text: 'を'),
              FuriText(text: '蒸', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'むす'),
        PhraseAnswer(
            translation: NA.t('kyouhamushiatsui'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '蒸', furigana: '？', emphasize: true),
              FuriText(text: 'し', emphasize: true),
              FuriText(text: '暑', furigana: 'あつ', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'むしあつい'),
        PhraseAnswer(
            translation: NA.t('mizugajouhatsusuru'),
            phraseParts: [
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'が'),
              FuriText(text: '蒸', furigana: '？', emphasize: true),
              FuriText(text: '発', furigana: 'はつ', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'じょうはつ'),
      ]),
  Kanji(
      translation: NA.t('肌'),
      kanji: '肌',
      onYomi: 'キ',
      kunYomi: 'はだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('akachannohadahayawarakai'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'ちゃんの'),
              FuriText(text: '肌', furigana: '？', emphasize: true),
              FuriText(text: 'は'),
              FuriText(text: '柔', furigana: 'やわ'),
              FuriText(text: 'らかい'),
            ],
            answer: 'はだ'),
        PhraseAnswer(
            translation: NA.t('kyouhahadasamuine'),
            phraseParts: [
              FuriText(text: '今日', furigana: 'きょう'),
              FuriText(text: 'は'),
              FuriText(text: '肌', furigana: '？', emphasize: true),
              FuriText(text: '寒', furigana: 'さむ', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'ね'),
            ],
            answer: 'はださむい'),
        PhraseAnswer(
            translation: NA.t('torihadagatatta'),
            phraseParts: [
              FuriText(text: '鳥', furigana: 'とり', emphasize: true),
              FuriText(text: '肌', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '立', furigana: 'た'),
              FuriText(text: 'った'),
            ],
            answer: 'とりはだ'),
      ]),
  Kanji(
      translation: NA.t('耕'),
      kanji: '耕',
      onYomi: 'コウ',
      kunYomi: 'たがや(す)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hatakewotagayasu'),
            phraseParts: [
              FuriText(text: '畑', furigana: 'はたけ'),
              FuriText(text: 'を'),
              FuriText(text: '耕', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'たがやす'),
        PhraseAnswer(
            translation: NA.t('noukougahajimattajidai'),
            phraseParts: [
              FuriText(text: '農', furigana: 'のう', emphasize: true),
              FuriText(text: '耕', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '始', furigana: 'はじ'),
              FuriText(text: 'まった'),
              FuriText(text: '時代', furigana: 'じだい'),
            ],
            answer: 'のうこう'),
        PhraseAnswer(
            translation: NA.t('torakutaadetagayasu'),
            phraseParts: [
              FuriText(text: 'トラクター', furigana: 'tractor'),
              FuriText(text: 'で'),
              FuriText(text: '耕', furigana: '？', emphasize: true),
              FuriText(text: 'す', emphasize: true),
            ],
            answer: 'たがやす'),
      ]),
  Kanji(
      translation: NA.t('鈍'),
      kanji: '鈍',
      onYomi: 'ドン',
      kunYomi: 'にぶ(い), なまく(ら)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('karehahontounidonkanda'),
            phraseParts: [
              FuriText(text: '彼', furigana: 'かれ'),
              FuriText(text: 'は'),
              FuriText(text: '本当', furigana: 'ほんとう'),
              FuriText(text: 'に'),
              FuriText(text: '鈍', furigana: '？', emphasize: true),
              FuriText(text: '感', furigana: 'かん', emphasize: true),
              FuriText(text: 'だ'),
            ],
            answer: 'どんかん'),
        PhraseAnswer(
            translation: NA.t('kataninibuiitamigaaru'),
            phraseParts: [
              FuriText(text: '肩', furigana: 'かた'),
              FuriText(text: 'に'),
              FuriText(text: '鈍', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'みがある'),
            ],
            answer: 'にぶい'),
        PhraseAnswer(
            translation: NA.t('samuitougokiganibukunaru'),
            phraseParts: [
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'いと'),
              FuriText(text: '動', furigana: 'うご'),
              FuriText(text: 'きが'),
              FuriText(text: '鈍', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
              FuriText(text: 'なる'),
            ],
            answer: 'にぶく'),
      ]),
  Kanji(
      translation: NA.t('泥'),
      kanji: '泥',
      onYomi: 'デイ',
      kunYomi: 'どろ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kutsunidorogatsuita'),
            phraseParts: [
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'に'),
              FuriText(text: '泥', furigana: '？', emphasize: true),
              FuriText(text: 'がついた'),
            ],
            answer: 'どろ'),
        PhraseAnswer(
            translation: NA.t('dorobouwotsukamaeta'),
            phraseParts: [
              FuriText(text: '泥', furigana: '？', emphasize: true),
              FuriText(text: '棒', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '捕', furigana: 'つか'),
              FuriText(text: 'まえた'),
            ],
            answer: 'どろぼう'),
        PhraseAnswer(
            translation: NA.t('kodomogadorodarakeninatta'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'が'),
              FuriText(text: '泥', furigana: '？', emphasize: true),
              FuriText(text: 'だらけ', emphasize: true),
              FuriText(text: 'になった'),
            ],
            answer: 'どろだらけ'),
      ]),
  Kanji(
      translation: NA.t('隅'),
      kanji: '隅',
      onYomi: 'グウ',
      kunYomi: 'すみ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('heyanosumininekogairu'),
            phraseParts: [
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'の'),
              FuriText(text: '隅', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '猫', furigana: 'ねこ'),
              FuriText(text: 'がいる'),
            ],
            answer: 'すみ'),
        PhraseAnswer(
            translation: NA.t('sumidakawanohanabiwomiru'),
            phraseParts: [
              FuriText(text: '隅', furigana: '？', emphasize: true),
              FuriText(text: '田', furigana: 'だ', emphasize: true),
              FuriText(text: '川', furigana: 'かわ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '花火', furigana: 'はなび'),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'る'),
            ],
            answer: 'すみだかわ'),
        PhraseAnswer(
            translation: NA.t('katasuminihanagasaiteiru'),
            phraseParts: [
              FuriText(text: '片', furigana: 'かた', emphasize: true),
              FuriText(text: '隅', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'が'),
              FuriText(text: '咲', furigana: 'さ'),
              FuriText(text: 'いている'),
            ],
            answer: 'かたすみ'),
      ]),
  Kanji(
      translation: NA.t('灯'),
      kanji: '灯',
      onYomi: 'トウ',
      kunYomi: 'ひ, あか(り)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tookunimachinoakarigamieru'),
            phraseParts: [
              FuriText(text: '遠', furigana: 'とお'),
              FuriText(text: 'くに'),
              FuriText(text: '町', furigana: 'まち'),
              FuriText(text: 'の'),
              FuriText(text: '灯', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'える'),
            ],
            answer: 'あかり'),
        PhraseAnswer(
            translation: NA.t('dentouwotsukeru'),
            phraseParts: [
              FuriText(text: '電', furigana: 'でん', emphasize: true),
              FuriText(text: '灯', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'でんとう'),
        PhraseAnswer(
            translation: NA.t('uminochikakunitoudaigaaru'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'の'),
              FuriText(text: '近', furigana: 'ちか'),
              FuriText(text: 'くに'),
              FuriText(text: '灯', furigana: '？', emphasize: true),
              FuriText(text: '台', furigana: 'だい', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'とうだい'),
      ]),
  Kanji(
      translation: NA.t('辛'),
      kanji: '辛',
      onYomi: 'シン',
      kunYomi: 'から(い), つら(い)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('shisenryourihakarai'),
            phraseParts: [
              FuriText(text: '四川料理', furigana: 'しせんりょうり'),
              FuriText(text: 'は'),
              FuriText(text: '辛', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'からい'),
        PhraseAnswer(
            translation: NA.t('atarashiishigotohashinbougahitsuyouda'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '仕事', furigana: 'しごと'),
              FuriText(text: 'は'),
              FuriText(text: '辛', furigana: '？', emphasize: true),
              FuriText(text: '抱', furigana: 'ぼう', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'だ'),
            ],
            answer: 'しんぼう'),
        PhraseAnswer(
            translation: NA.t('koushinryouwotsukattaryouri'),
            phraseParts: [
              FuriText(text: '香', furigana: 'こう', emphasize: true),
              FuriText(text: '辛', furigana: '？', emphasize: true),
              FuriText(text: '料', furigana: 'りょう', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '使', furigana: 'つか'),
              FuriText(text: 'った'),
              FuriText(text: '料理', furigana: 'りょうり'),
            ],
            answer: 'こうしんりょう'),
      ]),
  Kanji(
      translation: NA.t('磨'),
      kanji: '磨',
      onYomi: 'マ',
      kunYomi: 'みが(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hawomigaku'),
            phraseParts: [
              FuriText(text: '歯', furigana: 'は'),
              FuriText(text: 'を'),
              FuriText(text: '磨', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'みがく'),
        PhraseAnswer(
            translation: NA.t('kutsuwopikapikanimigaku'),
            phraseParts: [
              FuriText(text: '靴', furigana: 'くつ'),
              FuriText(text: 'をぴかぴかに'),
              FuriText(text: '磨', furigana: '？', emphasize: true),
              FuriText(text: 'く', emphasize: true),
            ],
            answer: 'みがく'),
        PhraseAnswer(
            translation: NA.t('hamigakiwowasurenaide'),
            phraseParts: [
              FuriText(text: '歯', furigana: 'は', emphasize: true),
              FuriText(text: '磨', furigana: '？', emphasize: true),
              FuriText(text: 'き', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '忘', furigana: 'わす'),
              FuriText(text: 'れないで'),
            ],
            answer: 'はみがき'),
      ]),
  Kanji(
      translation: NA.t('麦'),
      kanji: '麦',
      onYomi: 'バク',
      kunYomi: 'むぎ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('natsuhatsumetaimugichagaoishii'),
            phraseParts: [
              FuriText(text: '夏', furigana: 'なつ'),
              FuriText(text: 'は'),
              FuriText(text: '冷', furigana: 'つめ'),
              FuriText(text: 'たい'),
              FuriText(text: '麦', furigana: '？', emphasize: true),
              FuriText(text: '茶', furigana: 'ちゃ', emphasize: true),
              FuriText(text: 'がおいしい'),
            ],
            answer: 'むぎちゃ'),
        PhraseAnswer(
            translation: NA.t('komugiarerugiigaaru'),
            phraseParts: [
              FuriText(text: '小', furigana: 'こ', emphasize: true),
              FuriText(text: '麦', furigana: '？', emphasize: true),
              FuriText(text: 'アレルギー', furigana: 'allergy'),
              FuriText(text: 'がある'),
            ],
            answer: 'こむぎ'),
        PhraseAnswer(
            translation: NA.t('umidemugiwaraboushiwokaburu'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'で'),
              FuriText(text: '麦', furigana: '？', emphasize: true),
              FuriText(text: 'わら', emphasize: true),
              FuriText(text: '帽子', furigana: 'ぼうし'),
              FuriText(text: 'をかぶる'),
            ],
            answer: 'むぎわら'),
      ]),
  Kanji(
      translation: NA.t('姓'),
      kanji: '姓',
      onYomi: 'セイ, ショウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kokoniseimeiwokaitekudasai'),
            phraseParts: [
              FuriText(text: 'ここに'),
              FuriText(text: '姓', furigana: '？', emphasize: true),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '書', furigana: 'か'),
              FuriText(text: 'いてください'),
            ],
            answer: 'せいめい'),
        PhraseAnswer(
            translation: NA.t('kekkonshiteseigakawatta'),
            phraseParts: [
              FuriText(text: '結婚', furigana: 'けっこん'),
              FuriText(text: 'して'),
              FuriText(text: '姓', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '変', furigana: 'か'),
              FuriText(text: 'わった'),
            ],
            answer: 'せい'),
        PhraseAnswer(
            translation: NA.t('douseidoumeinohitogairu'),
            phraseParts: [
              FuriText(text: '同', furigana: 'どう', emphasize: true),
              FuriText(text: '姓', furigana: '？', emphasize: true),
              FuriText(text: '同名', furigana: 'どうめい'),
              FuriText(text: 'の'),
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'がいる'),
            ],
            answer: 'どうせい'),
      ]),
  Kanji(
      translation: NA.t('筒'),
      kanji: '筒',
      onYomi: 'トウ',
      kunYomi: 'つつ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('posutaawotsutsuniireru'),
            phraseParts: [
              FuriText(text: 'ポスター', furigana: 'poster'),
              FuriText(text: 'を'),
              FuriText(text: '筒', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'つつ'),
        PhraseAnswer(
            translation: NA.t('samuikarasuitouniatatakaiochawoireru'),
            phraseParts: [
              FuriText(text: '寒', furigana: 'さむ'),
              FuriText(text: 'いから'),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '筒', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '温', furigana: 'あたた'),
              FuriText(text: 'かいお'),
              FuriText(text: '茶', furigana: 'ちゃ'),
              FuriText(text: 'を'),
              FuriText(text: '入', furigana: 'い'),
              FuriText(text: 'れる'),
            ],
            answer: 'すいとう'),
        PhraseAnswer(
            translation: NA.t('shiroifuutouwokudasai'),
            phraseParts: [
              FuriText(text: '白', furigana: 'しろ'),
              FuriText(text: 'い'),
              FuriText(text: '封', furigana: 'ふう', emphasize: true),
              FuriText(text: '筒', furigana: '？', emphasize: true),
              FuriText(text: 'をください'),
            ],
            answer: 'ふうとう'),
      ]),
  Kanji(
      translation: NA.t('鼻'),
      kanji: '鼻',
      onYomi: 'ビ',
      kunYomi: 'はな',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanagakayui'),
            phraseParts: [
              FuriText(text: '鼻', furigana: '？', emphasize: true),
              FuriText(text: 'がかゆい'),
            ],
            answer: 'はな'),
        PhraseAnswer(
            translation: NA.t('kazedehanamizugaderu'),
            phraseParts: [
              FuriText(text: '風邪', furigana: 'かぜ'),
              FuriText(text: 'で'),
              FuriText(text: '鼻', furigana: '？', emphasize: true),
              FuriText(text: '水', furigana: 'みず', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'る'),
            ],
            answer: 'はなみず'),
        PhraseAnswer(
            translation: NA.t('kyuunihanajigadeta'),
            phraseParts: [
              FuriText(text: '急', furigana: 'きゅう'),
              FuriText(text: 'に'),
              FuriText(text: '鼻', furigana: '？', emphasize: true),
              FuriText(text: '血', furigana: 'ぢ', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '出', furigana: 'で'),
              FuriText(text: 'た'),
            ],
            answer: 'はなぢ'),
      ]),
  Kanji(
      translation: NA.t('粒'),
      kanji: '粒',
      onYomi: 'リュウ',
      kunYomi: 'つぶ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gohanhitotsubumonokosanai'),
            phraseParts: [
              FuriText(text: 'ご'),
              FuriText(text: '飯', furigana: 'はん'),
              FuriText(text: '一', furigana: 'ひと', emphasize: true),
              FuriText(text: '粒', furigana: '？', emphasize: true),
              FuriText(text: 'も'),
              FuriText(text: '残', furigana: 'のこ'),
              FuriText(text: 'さない'),
            ],
            answer: 'ひとつぶ'),
        PhraseAnswer(
            translation: NA.t('amenotsubugaookii'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'の'),
              FuriText(text: '粒', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '大', furigana: 'おお'),
              FuriText(text: 'きい'),
            ],
            answer: 'つぶ'),
        PhraseAnswer(
            translation: NA.t('tsubuangasukidesu'),
            phraseParts: [
              FuriText(text: '粒', furigana: '？', emphasize: true),
              FuriText(text: 'あんが'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きです'),
            ],
            answer: 'つぶ'),
      ]),
  Kanji(
      translation: NA.t('詞'),
      kanji: '詞',
      onYomi: 'シ',
      kunYomi: 'ことば',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('konokyokunokashigasukida'),
            phraseParts: [
              FuriText(text: 'この'),
              FuriText(text: '曲', furigana: 'きょく'),
              FuriText(text: 'の'),
              FuriText(text: '歌', furigana: 'か', emphasize: true),
              FuriText(text: '詞', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '好', furigana: 'す'),
              FuriText(text: 'きだ'),
            ],
            answer: 'かし'),
        PhraseAnswer(
            translation: NA.t('doushinokatsuyouwooboeru'),
            phraseParts: [
              FuriText(text: '動', furigana: 'どう', emphasize: true),
              FuriText(text: '詞', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '活用', furigana: 'かつよう'),
              FuriText(text: 'を'),
              FuriText(text: '覚', furigana: 'おぼ'),
              FuriText(text: 'える'),
            ],
            answer: 'どうし'),
        PhraseAnswer(
            translation: NA.t('nihongonomeishinihaseibetsuganai'),
            phraseParts: [
              FuriText(text: '日本語', furigana: 'にほんご'),
              FuriText(text: 'の'),
              FuriText(text: '名', furigana: 'めい', emphasize: true),
              FuriText(text: '詞', furigana: '？', emphasize: true),
              FuriText(text: 'には'),
              FuriText(text: '性別', furigana: 'せいべつ'),
              FuriText(text: 'がない'),
            ],
            answer: 'めいし'),
      ]),
  Kanji(
      translation: NA.t('胃'),
      kanji: '胃',
      onYomi: 'イ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('igaitai'),
            phraseParts: [
              FuriText(text: '胃', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '痛', furigana: 'いた'),
              FuriText(text: 'い'),
            ],
            answer: 'い'),
        PhraseAnswer(
            translation: NA.t('tabesugiteigusuriwononda'),
            phraseParts: [
              FuriText(text: '食', furigana: 'た'),
              FuriText(text: 'べすぎて'),
              FuriText(text: '胃', furigana: '？', emphasize: true),
              FuriText(text: '薬', furigana: 'ぐすり', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'んだ'),
            ],
            answer: 'いぐすり'),
        PhraseAnswer(
            translation: NA.t('ichounochoushigawarui'),
            phraseParts: [
              FuriText(text: '胃', furigana: '？', emphasize: true),
              FuriText(text: '腸', furigana: 'ちょう', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '調子', furigana: 'ちょうし'),
              FuriText(text: 'が'),
              FuriText(text: '悪', furigana: 'わる'),
              FuriText(text: 'い'),
            ],
            answer: 'いちょう'),
      ]),
  Kanji(
      translation: NA.t('畳'),
      kanji: '畳',
      onYomi: 'ジョウ, チョウ',
      kunYomi: 'たたみ, たた(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tataminoheyadeneru'),
            phraseParts: [
              FuriText(text: '畳', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'で'),
              FuriText(text: '寝', furigana: 'ね'),
              FuriText(text: 'る'),
            ],
            answer: 'たたみ'),
        PhraseAnswer(
            translation: NA.t('sentakumonowotatamu'),
            phraseParts: [
              FuriText(text: '洗濯物', furigana: 'せんたくもの'),
              FuriText(text: 'を'),
              FuriText(text: '畳', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'たたむ'),
        PhraseAnswer(
            translation: NA.t('rokujounoheyawokariru'),
            phraseParts: [
              FuriText(text: '六', furigana: 'ろく', emphasize: true),
              FuriText(text: '畳', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '部屋', furigana: 'へや'),
              FuriText(text: 'を'),
              FuriText(text: '借', furigana: 'か'),
              FuriText(text: 'りる'),
            ],
            answer: 'ろくじょう'),
      ]),
  Kanji(
      translation: NA.t('机'),
      kanji: '机',
      onYomi: 'キ',
      kunYomi: 'つくえ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tsukuenouewokatazukeru'),
            phraseParts: [
              FuriText(text: '机', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '上', furigana: 'うえ'),
              FuriText(text: 'を'),
              FuriText(text: '片付', furigana: 'かたづ'),
              FuriText(text: 'ける'),
            ],
            answer: 'つくえ'),
        PhraseAnswer(
            translation: NA.t('atarashiitsukuegatodoita'),
            phraseParts: [
              FuriText(text: '新', furigana: 'あたら'),
              FuriText(text: 'しい'),
              FuriText(text: '机', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '届', furigana: 'とど'),
              FuriText(text: 'いた'),
            ],
            answer: 'つくえ'),
        PhraseAnswer(
            translation: NA.t('benkyoutsukuewokattemoratta'),
            phraseParts: [
              FuriText(text: '勉', furigana: 'べん', emphasize: true),
              FuriText(text: '強', furigana: 'きょう', emphasize: true),
              FuriText(text: '机', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'ってもらった'),
            ],
            answer: 'べんきょうつくえ'),
      ]),
  Kanji(
      translation: NA.t('膚'),
      kanji: '膚',
      onYomi: 'フ',
      kunYomi: 'はだ',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hifugaakakunatta'),
            phraseParts: [
              FuriText(text: '皮', furigana: 'ひ', emphasize: true),
              FuriText(text: '膚', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '赤', furigana: 'あか'),
              FuriText(text: 'くなった'),
            ],
            answer: 'ひふ'),
        PhraseAnswer(
            translation: NA.t('hifukaniittahougaii'),
            phraseParts: [
              FuriText(text: '皮', furigana: 'ひ', emphasize: true),
              FuriText(text: '膚', furigana: '？', emphasize: true),
              FuriText(text: '科', furigana: 'か', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'ったほうがいい'),
            ],
            answer: 'ひふか'),
        PhraseAnswer(
            translation: NA.t('hifugayowai'),
            phraseParts: [
              FuriText(text: '皮', furigana: 'ひ', emphasize: true),
              FuriText(text: '膚', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '弱', furigana: 'よわ'),
              FuriText(text: 'い'),
            ],
            answer: 'ひふ'),
      ]),
  Kanji(
      translation: NA.t('濯'),
      kanji: '濯',
      onYomi: 'タク',
      kunYomi: 'すす(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sentakukigakowareta'),
            phraseParts: [
              FuriText(text: '洗', furigana: 'せん', emphasize: true),
              FuriText(text: '濯', furigana: '？', emphasize: true),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '壊', furigana: 'こわ'),
              FuriText(text: 'れた'),
            ],
            answer: 'せんたくき'),
        PhraseAnswer(
            translation: NA.t('shuumatsunimatometesentakusuru'),
            phraseParts: [
              FuriText(text: '週末', furigana: 'しゅうまつ'),
              FuriText(text: 'にまとめて'),
              FuriText(text: '洗', furigana: 'せん', emphasize: true),
              FuriText(text: '濯', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'せんたく'),
        PhraseAnswer(
            translation: NA.t('sentakumonogatamatteiru'),
            phraseParts: [
              FuriText(text: '洗', furigana: 'せん', emphasize: true),
              FuriText(text: '濯', furigana: '？', emphasize: true),
              FuriText(text: '物', furigana: 'もの', emphasize: true),
              FuriText(text: 'がたまっている'),
            ],
            answer: 'せんたくもの'),
      ]),
  Kanji(
      translation: NA.t('塔'),
      kanji: '塔',
      onYomi: 'トウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('efferutouniikitai'),
            phraseParts: [
              FuriText(text: 'エッフェル', furigana: 'Eiffel'),
              FuriText(text: '塔', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '行', furigana: 'い'),
              FuriText(text: 'きたい'),
            ],
            answer: 'とう'),
        PhraseAnswer(
            translation: NA.t('teranigojuunotougaaru'),
            phraseParts: [
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'に'),
              FuriText(text: '五', furigana: 'ご', emphasize: true),
              FuriText(text: '重', furigana: 'じゅう', emphasize: true),
              FuriText(text: 'の', emphasize: true),
              FuriText(text: '塔', furigana: '？', emphasize: true),
              FuriText(text: 'がある'),
            ],
            answer: 'ごじゅうのとう'),
        PhraseAnswer(
            translation: NA.t('takaitouninoboru'),
            phraseParts: [
              FuriText(text: '高', furigana: 'たか'),
              FuriText(text: 'い'),
              FuriText(text: '塔', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '登', furigana: 'のぼ'),
              FuriText(text: 'る'),
            ],
            answer: 'とう'),
      ]),
  Kanji(
      translation: NA.t('沸'),
      kanji: '沸',
      onYomi: 'フツ',
      kunYomi: 'わ(く)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('oyugawaita'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '湯', furigana: 'ゆ'),
              FuriText(text: 'が'),
              FuriText(text: '沸', furigana: '？', emphasize: true),
              FuriText(text: 'いた', emphasize: true),
            ],
            answer: 'わいた'),
        PhraseAnswer(
            translation: NA.t('mizuwofuttousaseru'),
            phraseParts: [
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'を'),
              FuriText(text: '沸', furigana: '？', emphasize: true),
              FuriText(text: '騰', furigana: 'とう', emphasize: true),
              FuriText(text: 'させる'),
            ],
            answer: 'ふっとう'),
        PhraseAnswer(
            translation: NA.t('ofurowowakasu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '風呂', furigana: 'ふろ'),
              FuriText(text: 'を'),
              FuriText(text: '沸', furigana: '？', emphasize: true),
              FuriText(text: 'かす', emphasize: true),
            ],
            answer: 'わかす'),
      ]),
  Kanji(
      translation: NA.t('灰'),
      kanji: '灰',
      onYomi: 'カイ',
      kunYomi: 'はい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('tabakonohaigaochita'),
            phraseParts: [
              FuriText(text: 'たばこの'),
              FuriText(text: '灰', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '落', furigana: 'お'),
              FuriText(text: 'ちた'),
            ],
            answer: 'はい'),
        PhraseAnswer(
            translation: NA.t('haiironosorawomiageru'),
            phraseParts: [
              FuriText(text: '灰', furigana: '？', emphasize: true),
              FuriText(text: '色', furigana: 'いろ', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: '空', furigana: 'そら'),
              FuriText(text: 'を'),
              FuriText(text: '見上', furigana: 'みあ'),
              FuriText(text: 'げる'),
            ],
            answer: 'はいいろ'),
        PhraseAnswer(
            translation: NA.t('haizarahaarimasuka'),
            phraseParts: [
              FuriText(text: '灰', furigana: '？', emphasize: true),
              FuriText(text: '皿', furigana: 'ざら', emphasize: true),
              FuriText(text: 'はありますか？'),
            ],
            answer: 'はいざら'),
      ]),
  Kanji(
      translation: NA.t('菓'),
      kanji: '菓',
      onYomi: 'カ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kodomoniokashiwoageru'),
            phraseParts: [
              FuriText(text: '子供', furigana: 'こども'),
              FuriText(text: 'に'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '菓', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'をあげる'),
            ],
            answer: 'おかし'),
        PhraseAnswer(
            translation: NA.t('ochatowakashiwotanoshimu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '茶', furigana: 'ちゃ'),
              FuriText(text: 'と'),
              FuriText(text: '和', furigana: 'わ', emphasize: true),
              FuriText(text: '菓', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '楽', furigana: 'たの'),
              FuriText(text: 'しむ'),
            ],
            answer: 'わかし'),
        PhraseAnswer(
            translation: NA.t('kashipanwokau'),
            phraseParts: [
              FuriText(text: '菓', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'かし'),
      ]),
  Kanji(
      translation: NA.t('帽'),
      kanji: '帽',
      onYomi: 'ボウ',
      kunYomi: 'ずきん, おお(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('atsuikaraboushiwokaburu'),
            phraseParts: [
              FuriText(text: '暑', furigana: 'あつ'),
              FuriText(text: 'いから'),
              FuriText(text: '帽', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'をかぶる'),
            ],
            answer: 'ぼうし'),
        PhraseAnswer(
            translation: NA.t('watashinoboushiwoshiranai'),
            phraseParts: [
              FuriText(text: '私', furigana: 'わたし'),
              FuriText(text: 'の'),
              FuriText(text: '帽', furigana: '？', emphasize: true),
              FuriText(text: '子', furigana: 'し', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '知', furigana: 'し'),
              FuriText(text: 'らない？'),
            ],
            answer: 'ぼうし'),
        PhraseAnswer(
            translation: NA.t('datsuboudesu'),
            phraseParts: [
              FuriText(text: '脱', furigana: 'だつ', emphasize: true),
              FuriText(text: '帽', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'だつぼう'),
      ]),
  Kanji(
      translation: NA.t('枯'),
      kanji: '枯',
      onYomi: 'コ',
      kunYomi: 'か(れる)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanagakareta'),
            phraseParts: [
              FuriText(text: '花', furigana: 'はな'),
              FuriText(text: 'が'),
              FuriText(text: '枯', furigana: '？', emphasize: true),
              FuriText(text: 'れた', emphasize: true),
            ],
            answer: 'かれた'),
        PhraseAnswer(
            translation: NA.t('karehawoatsumeru'),
            phraseParts: [
              FuriText(text: '枯', furigana: '？', emphasize: true),
              FuriText(text: 'れ', emphasize: true),
              FuriText(text: '葉', furigana: 'は', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '集', furigana: 'あつ'),
              FuriText(text: 'める'),
            ],
            answer: 'かれは'),
        PhraseAnswer(
            translation: NA.t('mizuwoyaranaitokareruyo'),
            phraseParts: [
              FuriText(text: '水', furigana: 'みず'),
              FuriText(text: 'をやらないと'),
              FuriText(text: '枯', furigana: '？', emphasize: true),
              FuriText(text: 'れる', emphasize: true),
              FuriText(text: 'よ'),
            ],
            answer: 'かれる'),
      ]),
  Kanji(
      translation: NA.t('涼'),
      kanji: '涼',
      onYomi: 'リョウ',
      kunYomi: 'すず(しい)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kinoshitahasuzushii'),
            phraseParts: [
              FuriText(text: '木', furigana: 'き'),
              FuriText(text: 'の'),
              FuriText(text: '下', furigana: 'した'),
              FuriText(text: 'は'),
              FuriText(text: '涼', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
            ],
            answer: 'すずしい'),
        PhraseAnswer(
            translation: NA.t('kawadesuzumu'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'で'),
              FuriText(text: '涼', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'すずむ'),
        PhraseAnswer(
            translation: NA.t('suzushiikazegafuku'),
            phraseParts: [
              FuriText(text: '涼', furigana: '？', emphasize: true),
              FuriText(text: 'しい', emphasize: true),
              FuriText(text: '風', furigana: 'かぜ'),
              FuriText(text: 'が'),
              FuriText(text: '吹', furigana: 'ふ'),
              FuriText(text: 'く'),
            ],
            answer: 'すずしい'),
      ]),
  Kanji(
      translation: NA.t('舟'),
      kanji: '舟',
      onYomi: 'シュウ',
      kunYomi: 'ふね',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kawawofunedewataru'),
            phraseParts: [
              FuriText(text: '川', furigana: 'かわ'),
              FuriText(text: 'を'),
              FuriText(text: '舟', furigana: '？', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '渡', furigana: 'わた'),
              FuriText(text: 'る'),
            ],
            answer: 'ふね'),
        PhraseAnswer(
            translation: NA.t('funewokogu'),
            phraseParts: [
              FuriText(text: '舟', furigana: '？', emphasize: true),
              FuriText(text: 'をこぐ'),
            ],
            answer: 'ふね'),
        PhraseAnswer(
            translation: NA.t('sasanokobunewonagasu'),
            phraseParts: [
              FuriText(text: '笹', furigana: 'ささ'),
              FuriText(text: 'の'),
              FuriText(text: '小', furigana: 'こ', emphasize: true),
              FuriText(text: '舟', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '流', furigana: 'なが'),
              FuriText(text: 'す'),
            ],
            answer: 'こぶね'),
      ]),
  Kanji(
      translation: NA.t('貝'),
      kanji: '貝',
      onYomi: 'バイ',
      kunYomi: 'かい',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('umidekaiwomitsuketa'),
            phraseParts: [
              FuriText(text: '海', furigana: 'うみ'),
              FuriText(text: 'で'),
              FuriText(text: '貝', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '見', furigana: 'み'),
              FuriText(text: 'つけた'),
            ],
            answer: 'かい'),
        PhraseAnswer(
            translation: NA.t('kaigarawomiminiateru'),
            phraseParts: [
              FuriText(text: '貝', furigana: '？', emphasize: true),
              FuriText(text: '殻', furigana: 'がら', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '耳', furigana: 'みみ'),
              FuriText(text: 'に'),
              FuriText(text: '当', furigana: 'あ'),
              FuriText(text: 'てる'),
            ],
            answer: 'かいがら'),
        PhraseAnswer(
            translation: NA.t('kainosuupuwonomu'),
            phraseParts: [
              FuriText(text: '貝', furigana: '？', emphasize: true),
              FuriText(text: 'の'),
              FuriText(text: 'スープ', furigana: 'soup'),
              FuriText(text: 'を'),
              FuriText(text: '飲', furigana: 'の'),
              FuriText(text: 'む'),
            ],
            answer: 'かい'),
      ]),
  Kanji(
      translation: NA.t('符'),
      kanji: '符',
      onYomi: 'フ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('bunnosaigonigimonfuwotsukeru'),
            phraseParts: [
              FuriText(text: '文', furigana: 'ぶん'),
              FuriText(text: 'の'),
              FuriText(text: '最後', furigana: 'さいご'),
              FuriText(text: 'に'),
              FuriText(text: '疑', furigana: 'ぎ', emphasize: true),
              FuriText(text: '問', furigana: 'もん', emphasize: true),
              FuriText(text: '符', furigana: '？', emphasize: true),
              FuriText(text: 'をつける'),
            ],
            answer: 'ぎもんふ'),
        PhraseAnswer(
            translation: NA.t('ekidekippuwokau'),
            phraseParts: [
              FuriText(text: '駅', furigana: 'えき'),
              FuriText(text: 'で'),
              FuriText(text: '切', furigana: 'きっ', emphasize: true),
              FuriText(text: '符', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '買', furigana: 'か'),
              FuriText(text: 'う'),
            ],
            answer: 'きっぷ'),
        PhraseAnswer(
            translation: NA.t('onpugayomenai'),
            phraseParts: [
              FuriText(text: '音', furigana: 'おん', emphasize: true),
              FuriText(text: '符', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '読', furigana: 'よ'),
              FuriText(text: 'めない'),
            ],
            answer: 'おんぷ'),
      ]),
  Kanji(
      translation: NA.t('憎'),
      kanji: '憎',
      onYomi: 'ゾウ',
      kunYomi: 'にく(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hanninganikui'),
            phraseParts: [
              FuriText(text: '犯人', furigana: 'はんにん'),
              FuriText(text: 'が'),
              FuriText(text: '憎', furigana: '？', emphasize: true),
              FuriText(text: 'い', emphasize: true),
            ],
            answer: 'にくい'),
        PhraseAnswer(
            translation: NA.t('hitowonikumanaide'),
            phraseParts: [
              FuriText(text: '人', furigana: 'ひと'),
              FuriText(text: 'を'),
              FuriText(text: '憎', furigana: '？', emphasize: true),
              FuriText(text: 'まないで', emphasize: true),
            ],
            answer: 'にくまないで'),
        PhraseAnswer(
            translation: NA.t('nikushimikarahananimoumarenai'),
            phraseParts: [
              FuriText(text: '憎', furigana: '？', emphasize: true),
              FuriText(text: 'しみ', emphasize: true),
              FuriText(text: 'からは'),
              FuriText(text: '何', furigana: 'なに'),
              FuriText(text: 'も'),
              FuriText(text: '生', furigana: 'う'),
              FuriText(text: 'まれない'),
            ],
            answer: 'にくしみ'),
      ]),
  Kanji(
      translation: NA.t('皿'),
      kanji: '皿',
      onYomi: 'ベイ',
      kunYomi: 'さら, ざら',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sarawonarabetekudasai'),
            phraseParts: [
              FuriText(text: '皿', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '並', furigana: 'なら'),
              FuriText(text: 'べてください'),
            ],
            answer: 'さら'),
        PhraseAnswer(
            translation: NA.t('osarawowatteshimatta'),
            phraseParts: [
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '皿', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '割', furigana: 'わ'),
              FuriText(text: 'ってしまった'),
            ],
            answer: 'おさら'),
        PhraseAnswer(
            translation: NA.t('maibansaraaraiwosuru'),
            phraseParts: [
              FuriText(text: '毎晩', furigana: 'まいばん'),
              FuriText(text: '皿', furigana: '？', emphasize: true),
              FuriText(text: '洗', furigana: 'あら', emphasize: true),
              FuriText(text: 'い', emphasize: true),
              FuriText(text: 'をする'),
            ],
            answer: 'さらあらい'),
      ]),
  Kanji(
      translation: NA.t('肯'),
      kanji: '肯',
      onYomi: 'コウ',
      kunYomi: 'がえんじ(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('sonoikenwokouteisuru'),
            phraseParts: [
              FuriText(text: 'その'),
              FuriText(text: '意見', furigana: 'いけん'),
              FuriText(text: 'を'),
              FuriText(text: '肯', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'こうてい'),
        PhraseAnswer(
            translation: NA.t('jibunwokouteisurunohadaijida'),
            phraseParts: [
              FuriText(text: '自分', furigana: 'じぶん'),
              FuriText(text: 'を'),
              FuriText(text: '肯', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: 'するのは'),
              FuriText(text: '大事', furigana: 'だいじ'),
              FuriText(text: 'だ'),
            ],
            answer: 'こうてい'),
        PhraseAnswer(
            translation: NA.t('kouteitekinikangaeru'),
            phraseParts: [
              FuriText(text: '肯', furigana: '？', emphasize: true),
              FuriText(text: '定', furigana: 'てい', emphasize: true),
              FuriText(text: '的', furigana: 'てき', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '考', furigana: 'かんが'),
              FuriText(text: 'える'),
            ],
            answer: 'こうていてき'),
      ]),
  Kanji(
      translation: NA.t('燥'),
      kanji: '燥',
      onYomi: 'ソウ',
      kunYomi: 'はしゃ(ぐ)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('hadagakansousuru'),
            phraseParts: [
              FuriText(text: '肌', furigana: 'はだ'),
              FuriText(text: 'が'),
              FuriText(text: '乾', furigana: 'かん', emphasize: true),
              FuriText(text: '燥', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かんそう'),
        PhraseAnswer(
            translation: NA.t('kansoukidefukuwokawakasu'),
            phraseParts: [
              FuriText(text: '乾', furigana: 'かん', emphasize: true),
              FuriText(text: '燥', furigana: '？', emphasize: true),
              FuriText(text: '機', furigana: 'き', emphasize: true),
              FuriText(text: 'で'),
              FuriText(text: '服', furigana: 'ふく'),
              FuriText(text: 'を'),
              FuriText(text: '乾', furigana: 'かわ'),
              FuriText(text: 'かす'),
            ],
            answer: 'かんそうき'),
        PhraseAnswer(
            translation: NA.t('fuyuhakuukigakansousuru'),
            phraseParts: [
              FuriText(text: '冬', furigana: 'ふゆ'),
              FuriText(text: 'は'),
              FuriText(text: '空気', furigana: 'くうき'),
              FuriText(text: 'が'),
              FuriText(text: '乾', furigana: 'かん', emphasize: true),
              FuriText(text: '燥', furigana: '？', emphasize: true),
              FuriText(text: 'する'),
            ],
            answer: 'かんそう'),
      ]),
  Kanji(
      translation: NA.t('畜'),
      kanji: '畜',
      onYomi: 'チク',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('kachikuniesawoyaru'),
            phraseParts: [
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: '畜', furigana: '？', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '餌', furigana: 'えさ'),
              FuriText(text: 'をやる'),
            ],
            answer: 'かちく'),
        PhraseAnswer(
            translation: NA.t('hokkaidouhachikusangasakanda'),
            phraseParts: [
              FuriText(text: '北海道', furigana: 'ほっかいどう'),
              FuriText(text: 'は'),
              FuriText(text: '畜', furigana: '？', emphasize: true),
              FuriText(text: '産', furigana: 'さん', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '盛', furigana: 'さか'),
              FuriText(text: 'んだ'),
            ],
            answer: 'ちくさん'),
        PhraseAnswer(
            translation: NA.t('ushiyabutahakachikudesu'),
            phraseParts: [
              FuriText(text: '牛', furigana: 'うし'),
              FuriText(text: 'や'),
              FuriText(text: '豚', furigana: 'ぶた'),
              FuriText(text: 'は'),
              FuriText(text: '家', furigana: 'か', emphasize: true),
              FuriText(text: '畜', furigana: '？', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'かちく'),
      ]),
  Kanji(
      translation: NA.t('坊'),
      kanji: '坊',
      onYomi: 'ボウ, ボッ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('mataneboushita'),
            phraseParts: [
              FuriText(text: 'また'),
              FuriText(text: '寝', furigana: 'ね', emphasize: true),
              FuriText(text: '坊', furigana: '？', emphasize: true),
              FuriText(text: 'した'),
            ],
            answer: 'ねぼう'),
        PhraseAnswer(
            translation: NA.t('oteranoobousantohanasu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '寺', furigana: 'てら'),
              FuriText(text: 'の'),
              FuriText(text: 'お', emphasize: true),
              FuriText(text: '坊', furigana: '？', emphasize: true),
              FuriText(text: 'さん', emphasize: true),
              FuriText(text: 'と'),
              FuriText(text: '話', furigana: 'はな'),
              FuriText(text: 'す'),
            ],
            answer: 'おぼうさん'),
        PhraseAnswer(
            translation: NA.t('akanbouganaiteiru'),
            phraseParts: [
              FuriText(text: '赤', furigana: 'あか', emphasize: true),
              FuriText(text: 'ん', emphasize: true),
              FuriText(text: '坊', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '泣', furigana: 'な'),
              FuriText(text: 'いている'),
            ],
            answer: 'あかんぼう'),
      ]),
  Kanji(
      translation: NA.t('挟'),
      kanji: '挟',
      onYomi: 'キョウ',
      kunYomi: 'はさ(む)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('doaniyubiwohasanda'),
            phraseParts: [
              FuriText(text: 'ドア', furigana: 'door'),
              FuriText(text: 'に'),
              FuriText(text: '指', furigana: 'ゆび'),
              FuriText(text: 'を'),
              FuriText(text: '挟', furigana: '？', emphasize: true),
              FuriText(text: 'んだ', emphasize: true),
            ],
            answer: 'はさんだ'),
        PhraseAnswer(
            translation: NA.t('pannihamuwohasamu'),
            phraseParts: [
              FuriText(text: 'パン', furigana: 'bread'),
              FuriText(text: 'に'),
              FuriText(text: 'ハム', furigana: 'ham'),
              FuriText(text: 'を'),
              FuriText(text: '挟', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'はさむ'),
        PhraseAnswer(
            translation: NA.t('honnishioriwohasamu'),
            phraseParts: [
              FuriText(text: '本', furigana: 'ほん'),
              FuriText(text: 'にしおりを'),
              FuriText(text: '挟', furigana: '？', emphasize: true),
              FuriText(text: 'む', emphasize: true),
            ],
            answer: 'はさむ'),
      ]),
  Kanji(
      translation: NA.t('曇'),
      kanji: '曇',
      onYomi: 'ドン',
      kunYomi: 'くも(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitahakumoridesu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: 'は'),
              FuriText(text: '曇', furigana: '？', emphasize: true),
              FuriText(text: 'り', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'くもり'),
        PhraseAnswer(
            translation: NA.t('soragakumottekita'),
            phraseParts: [
              FuriText(text: '空', furigana: 'そら'),
              FuriText(text: 'が'),
              FuriText(text: '曇', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'きた'),
            ],
            answer: 'くもって'),
        PhraseAnswer(
            translation: NA.t('meganegakumoru'),
            phraseParts: [
              FuriText(text: '眼鏡', furigana: 'めがね'),
              FuriText(text: 'が'),
              FuriText(text: '曇', furigana: '？', emphasize: true),
              FuriText(text: 'る', emphasize: true),
            ],
            answer: 'くもる'),
      ]),
  Kanji(
      translation: NA.t('滴'),
      kanji: '滴',
      onYomi: 'テキ',
      kunYomi: 'しずく, したた(る)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('gurasunisuitekigatsuku'),
            phraseParts: [
              FuriText(text: 'グラス', furigana: 'glass'),
              FuriText(text: 'に'),
              FuriText(text: '水', furigana: 'すい', emphasize: true),
              FuriText(text: '滴', furigana: '？', emphasize: true),
              FuriText(text: 'がつく'),
            ],
            answer: 'すいてき'),
        PhraseAnswer(
            translation: NA.t('byouindetentekiwoukeru'),
            phraseParts: [
              FuriText(text: '病院', furigana: 'びょういん'),
              FuriText(text: 'で'),
              FuriText(text: '点', furigana: 'てん', emphasize: true),
              FuriText(text: '滴', furigana: '？', emphasize: true),
              FuriText(text: 'を'),
              FuriText(text: '受', furigana: 'う'),
              FuriText(text: 'ける'),
            ],
            answer: 'てんてき'),
        PhraseAnswer(
            translation: NA.t('amenoshizukugaochiru'),
            phraseParts: [
              FuriText(text: '雨', furigana: 'あめ'),
              FuriText(text: 'の'),
              FuriText(text: '滴', furigana: '？', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '落', furigana: 'お'),
              FuriText(text: 'ちる'),
            ],
            answer: 'しずく'),
      ]),
  Kanji(
      translation: NA.t('伺'),
      kanji: '伺',
      onYomi: 'シ',
      kunYomi: 'うかが(う)',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('ashitaukagaimasu'),
            phraseParts: [
              FuriText(text: '明日', furigana: 'あした'),
              FuriText(text: '伺', furigana: '？', emphasize: true),
              FuriText(text: 'います', emphasize: true),
            ],
            answer: 'うかがいます'),
        PhraseAnswer(
            translation: NA.t('chottoukagattemoiidesuka'),
            phraseParts: [
              FuriText(text: 'ちょっと'),
              FuriText(text: '伺', furigana: '？', emphasize: true),
              FuriText(text: 'って', emphasize: true),
              FuriText(text: 'もいいですか？'),
            ],
            answer: 'うかがって'),
        PhraseAnswer(
            translation: NA.t('ohanashiwoukagaitaidesu'),
            phraseParts: [
              FuriText(text: 'お'),
              FuriText(text: '話', furigana: 'はなし'),
              FuriText(text: 'を'),
              FuriText(text: '伺', furigana: '？', emphasize: true),
              FuriText(text: 'いたい', emphasize: true),
              FuriText(text: 'です'),
            ],
            answer: 'うかがいたい'),
      ]),
  Kanji(
      translation: NA.t('協'),
      kanji: '協',
      onYomi: 'キョウ',
      kunYomi: '',
      phraseAnswers: [
        PhraseAnswer(
            translation: NA.t('minnadekyouryokushiyou'),
            phraseParts: [
              FuriText(text: 'みんなで'),
              FuriText(text: '協', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'しよう'),
            ],
            answer: 'きょうりょく'),
        PhraseAnswer(
            translation: NA.t('tomodachinokyouryokugahitsuyouda'),
            phraseParts: [
              FuriText(text: '友達', furigana: 'ともだち'),
              FuriText(text: 'の'),
              FuriText(text: '協', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'が'),
              FuriText(text: '必要', furigana: 'ひつよう'),
              FuriText(text: 'だ'),
            ],
            answer: 'きょうりょく'),
        PhraseAnswer(
            translation: NA.t('futaridekyouryokushitetsukutta'),
            phraseParts: [
              FuriText(text: '二人', furigana: 'ふたり'),
              FuriText(text: 'で'),
              FuriText(text: '協', furigana: '？', emphasize: true),
              FuriText(text: '力', furigana: 'りょく', emphasize: true),
              FuriText(text: 'して'),
              FuriText(text: '作', furigana: 'つく'),
              FuriText(text: 'った'),
            ],
            answer: 'きょうりょく'),
        PhraseAnswer(
            translation: NA.t('jimotonokyoukainihairu'),
            phraseParts: [
              FuriText(text: '地元', furigana: 'じもと'),
              FuriText(text: 'の'),
              FuriText(text: '協', furigana: '？', emphasize: true),
              FuriText(text: '会', furigana: 'かい', emphasize: true),
              FuriText(text: 'に'),
              FuriText(text: '入', furigana: 'はい'),
              FuriText(text: 'る'),
            ],
            answer: 'きょうかい'),
      ]),
];
