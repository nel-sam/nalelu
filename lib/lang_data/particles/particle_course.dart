import 'package:nalelu/na_helpers.dart';
import 'package:nalelu/lang_data/particles/particle_decks.dart';
import 'package:nalelu/lang_data/particles/particle_items.dart';
import 'package:nalelu/lang_data/particles/particle_patterns.dart';
import 'package:nalelu/lang_data/particles/particle_readings.dart';
import 'package:nalelu/services/speech_service.dart';
import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_course.dart';
import 'package:nrs_flutter_lib/spotlight/model/n_spotlight_language.dart';

/// Teaches は for what is already known and が for new information.
final particleCourse = NSpotlightCourse(
  language: NSpotlightLanguage(
    topicForms: ['は'],
    subjectForms: ['が'],
  ),
  patterns: particlePatterns,
  decks: particleDecks,
  items: particleItems,
  readings: particleReadings,
  t: NA.t,
  speak: SpeechService.speak,
);
