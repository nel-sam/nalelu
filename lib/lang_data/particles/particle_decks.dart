import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_slide.dart';

/// The slides that teach は and が, one deck per idea.
const particleDecks = [
  NSpotlightDeck('spotlight', [
    NSpotlightSlide(
      'spotlight_1',
      scenes: [NSpotlightScene.dim()],
      motion: NSpotlightMotion.enter,
      bubbles: [NSpotlightBubble.center('友だち', 'spotlight_line_my_friend')],
    ),
    NSpotlightSlide(
      'spotlight_2',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.sweep,
      bubbles: [
        NSpotlightBubble.question('だれが走っていますか。', 'spotlight_line_who_runs'),
        NSpotlightBubble.pending
      ],
    ),
    NSpotlightSlide(
      'spotlight_3',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.question('だれが走っていますか。', 'spotlight_line_who_runs'),
        NSpotlightBubble.answer('友だち{が}走っています。', 'spotlight_line_friend_ga')
      ],
    ),
    NSpotlightSlide(
      'spotlight_4',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.fade,
      bubbles: [
        NSpotlightBubble.question(
            '友だちは何をしていますか。', 'spotlight_line_friend_what'),
        NSpotlightBubble.pending
      ],
    ),
    NSpotlightSlide(
      'spotlight_5',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.lit(caption: 'が')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('友だち{は}走っています。', 'spotlight_line_friend_wa'),
        NSpotlightBubble.answer('友だち{が}走っています。', 'spotlight_line_friend_ga')
      ],
      hasReadingNote: true,
    ),
  ]),
  NSpotlightDeck('story', [
    NSpotlightSlide(
      'story_1',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('公園に犬{が}います。', 'spotlight_line_dog_ga')
      ],
    ),
    NSpotlightSlide(
      'story_2',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.fade,
      bubbles: [
        NSpotlightBubble.answer('その犬{は}大きいです。', 'spotlight_line_dog_wa')
      ],
    ),
    NSpotlightSlide(
      'story_3',
      scenes: [
        NSpotlightScene.lit(caption: 'が'),
        NSpotlightScene.dim(caption: 'は')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('公園に犬{が}います。', 'spotlight_line_dog_ga'),
        NSpotlightBubble.answer('その犬{は}大きいです。', 'spotlight_line_dog_wa')
      ],
    ),
  ]),
  NSpotlightDeck('notice', [
    NSpotlightSlide(
      'notice_1',
      scenes: [NSpotlightScene(bright: 0.08, hasFigure: false)],
      motion: NSpotlightMotion.enter,
    ),
    NSpotlightSlide(
      'notice_2',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.sweep,
      bubbles: [
        NSpotlightBubble.answer('あ、雨{が}降っています。', 'spotlight_line_rain')
      ],
    ),
    NSpotlightSlide(
      'notice_3',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [NSpotlightBubble.answer('星{が}見えます。', 'spotlight_line_stars')],
    ),
  ]),
  NSpotlightDeck('feeling', [
    NSpotlightSlide(
      'feeling_1',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('私は犬{が}好きです。', 'spotlight_line_like_dogs')
      ],
    ),
    NSpotlightSlide(
      'feeling_2',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('時間{が}ありません。', 'spotlight_line_no_time')
      ],
    ),
    NSpotlightSlide(
      'feeling_3',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.lit(caption: 'が')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('象{は}鼻{が}長いです。', 'spotlight_line_elephant')
      ],
    ),
  ]),
  NSpotlightDeck('moved', [
    NSpotlightSlide(
      'moved_1',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.enter,
      bubbles: [
        NSpotlightBubble.answer('今日{は}寒いです。', 'spotlight_line_today_cold')
      ],
    ),
    NSpotlightSlide(
      'moved_2',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.fade,
      bubbles: [
        NSpotlightBubble.answer('日本で{は}電車{が}便利です。', 'spotlight_line_trains')
      ],
    ),
    NSpotlightSlide(
      'moved_3',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('お酒{は}飲みません。', 'spotlight_line_no_alcohol')
      ],
    ),
  ]),
  NSpotlightDeck('contrast', [
    NSpotlightSlide(
      'contrast_1',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.dim(caption: 'は')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('コーヒー{は}飲みます。', 'spotlight_line_coffee'),
        NSpotlightBubble.answer('紅茶{は}飲みません。', 'spotlight_line_no_tea')
      ],
    ),
    NSpotlightSlide(
      'contrast_2',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.dim(caption: 'は')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer(
            'コーヒー{は}飲みますが、紅茶{は}飲みません。', 'spotlight_line_coffee_tea')
      ],
    ),
    NSpotlightSlide(
      'contrast_3',
      scenes: [NSpotlightScene(bright: 0.25)],
      motion: NSpotlightMotion.fade,
      bubbles: [
        NSpotlightBubble.answer('肉{は}食べません。', 'spotlight_line_no_meat')
      ],
    ),
  ]),
  NSpotlightDeck('clause', [
    NSpotlightSlide(
      'clause_1',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('私{が}作った料理', 'spotlight_line_food_i_made')
      ],
    ),
    NSpotlightSlide(
      'clause_2',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [
        NSpotlightBubble.answer('雨{が}降ったら、中止です。', 'spotlight_line_if_rain')
      ],
    ),
    NSpotlightSlide(
      'clause_3',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.lit(caption: 'が')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('これ{は}私{が}作った料理です。', 'spotlight_line_this_food')
      ],
    ),
  ]),
  NSpotlightDeck('who', [
    NSpotlightSlide(
      'who_1',
      scenes: [NSpotlightScene(bright: 0.08, hasFigure: false)],
      motion: NSpotlightMotion.enter,
      bubbles: [
        NSpotlightBubble.question('だれが行きますか。', 'spotlight_line_who_goes'),
        NSpotlightBubble.pending
      ],
    ),
    NSpotlightSlide(
      'who_2',
      scenes: [NSpotlightScene.lit()],
      motion: NSpotlightMotion.answer,
      bubbles: [NSpotlightBubble.answer('私{が}行きます。', 'spotlight_line_i_go')],
    ),
    NSpotlightSlide(
      'who_3',
      scenes: [
        NSpotlightScene.dim(caption: 'は'),
        NSpotlightScene.lit(caption: 'が')
      ],
      motion: NSpotlightMotion.settle,
      bubbles: [
        NSpotlightBubble.answer('私{は}学生です。', 'spotlight_line_student'),
        NSpotlightBubble.answer('私{が}行きます。', 'spotlight_line_i_go')
      ],
    ),
  ]),
];
