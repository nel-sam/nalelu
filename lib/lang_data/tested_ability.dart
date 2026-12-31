/// A single skill that a question or a drill can test.
enum TestedAbility {
  // Verbs (one per form)
  verbCasualPresent('verb_casual_present'),
  verbCasualNegative('verb_casual_negative'),
  verbCasualPast('verb_casual_past'),
  verbCasualPastNegative('verb_casual_past_negative'),
  verbCasualProgressive('verb_casual_progressive'),
  verbCasualProgressiveNegative('verb_casual_progressive_negative'),
  verbTeForm('verb_te_form'),
  verbTeFormNegative('verb_te_form_negative'),

  // Particles は/が (one per pattern)
  haGaIntroducingTopic('ha_ga_introducing_topic'),
  haGaDescribingTopic('ha_ga_describing_topic'),
  haGaAnsweringQuestionWord('ha_ga_answering_question_word'),
  haGaTopicInQuestion('ha_ga_topic_in_question'),
  haGaQuestionWordAfter('ha_ga_question_word_after'),
  haGaFirstMention('ha_ga_first_mention'),
  haGaSecondMention('ha_ga_second_mention'),
  haGaNoticingSomethingNew('ha_ga_noticing_something_new'),
  haGaLikingNeedingExisting('ha_ga_liking_needing_existing'),
  haGaTopicAndSubjectTogether('ha_ga_topic_and_subject_together'),
  haGaTimePlaceAsTopic('ha_ga_time_place_as_topic'),
  haGaObjectAsTopic('ha_ga_object_as_topic'),
  haGaContrast('ha_ga_contrast'),
  haGaEmphasisOnWho('ha_ga_emphasis_on_who'),
  haGaInsideClause('ha_ga_inside_clause'),

  // Counting (one per counter)
  counterPeople('counter_people'),
  counterSmallAnimals('counter_small_animals'),
  counterBigAnimals('counter_big_animals'),
  counterFishes('counter_fishes'),
  counterBirdsRabbits('counter_birds_rabbits'),
  counterGeneralThings('counter_general_things'),
  counterLongThings('counter_long_things'),
  counterBooks('counter_books'),
  counterSlices('counter_slices'),
  counterMachinesFurniture('counter_machines_furniture'),
  counterMonths('counter_months'),
  counterDays('counter_days'),
  counterYears('counter_years'),

  // Age and time
  ageReading('age_reading'),
  timeHour('time_hour'),
  timeMinute('time_minute'),
  timeSecond('time_second'),

  // Only in Coach questions: particles
  particleOObject('particle_o_object'),
  particleOLeaving('particle_o_leaving'),
  particleGaSubject('particle_ga_subject'),
  particleNiTime('particle_ni_time'),
  particleNiLocation('particle_ni_location'),
  particleDePlace('particle_de_place'),
  particleDeMeans('particle_de_means'),
  particleKaraFrom('particle_kara_from'),
  particleMadeUntil('particle_made_until'),
  particleToWith('particle_to_with'),
  particleMoAlso('particle_mo_also'),

  // Only in Coach questions: verb forms and patterns
  verbPolitePresent('verb_polite_present'),
  verbPolitePast('verb_polite_past'),
  verbPoliteVolitional('verb_polite_volitional'),
  verbPoliteProgressive('verb_polite_progressive'),
  requestTeKudasai('request_te_kudasai'),
  permissionTeMoIi('permission_te_mo_ii'),
  prohibitionTeWaIkenai('prohibition_te_wa_ikenai'),
  sequenceTeKara('sequence_te_kara'),
  sequenceAtoDe('sequence_ato_de'),
  invitationMasenKa('invitation_masen_ka'),
  verbTaiForm('verb_tai_form'),
  purposeNiIku('purpose_ni_iku'),
  habitYouNiSuru('habit_you_ni_suru'),
  reasonKara('reason_kara'),
  concessionTeMo('concession_te_mo'),

  // Only in Coach questions: adjectives, copula, comparison
  iAdjectivePresent('i_adjective_present'),
  iAdjectiveNegative('i_adjective_negative'),
  iAdjectivePast('i_adjective_past'),
  naAdjectivePresent('na_adjective_present'),
  copulaDesu('copula_desu'),
  copulaNegative('copula_negative'),
  comparisonYori('comparison_yori'),
  superlativeIchiban('superlative_ichiban'),

  // Only in Coach questions: words and usage
  existenceIruAru('existence_iru_aru'),
  givingReceiving('giving_receiving'),
  lendingBorrowing('lending_borrowing'),
  demonstratives('demonstratives'),
  questionWords('question_words'),
  locationWords('location_words'),
  daysOfWeek('days_of_week'),
  frequencyAdverbs('frequency_adverbs');

  const TestedAbility(this.id);

  /// Saved with results, so never change it.
  final String id;
}
