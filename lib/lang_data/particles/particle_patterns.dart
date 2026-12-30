import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_pattern.dart';

/// The situations that decide between は and が, in the order they are
/// taught.
const particlePatterns = [
  NSpotlightPattern('TOPIC_INTRO', level: 1, deck: 'spotlight', slide: 0),
  NSpotlightPattern('DESCRIBE_TOPIC', level: 1, deck: 'spotlight', slide: 4),
  NSpotlightPattern('QWORD_SUBJECT', level: 1, deck: 'spotlight', slide: 2),
  NSpotlightPattern('TOPIC_IN_Q', level: 1, deck: 'spotlight', slide: 3),
  NSpotlightPattern('QWORD_PREDICATE', level: 1, deck: 'spotlight', slide: 4),
  NSpotlightPattern('FIRST_MENTION', level: 1, deck: 'story', slide: 0),
  NSpotlightPattern('BACK_REFERENCE', level: 1, deck: 'story', slide: 1),
  NSpotlightPattern('NOTICE_NEW', level: 2, deck: 'notice', slide: 1),
  NSpotlightPattern('FEELING_NEED_EXIST', level: 2, deck: 'feeling', slide: 0),
  NSpotlightPattern('DOUBLE_MARK', level: 2, deck: 'feeling', slide: 2),
  NSpotlightPattern('TIME_PLACE_TOPIC', level: 2, deck: 'moved', slide: 0),
  NSpotlightPattern('OBJECT_TOPIC', level: 2, deck: 'moved', slide: 2),
  NSpotlightPattern('CONTRAST', level: 3, deck: 'contrast', slide: 1),
  NSpotlightPattern('EMPHASIS_WHO', level: 3, deck: 'who', slide: 1),
  NSpotlightPattern('EMBEDDED_CLAUSE', level: 3, deck: 'clause', slide: 0),
];
