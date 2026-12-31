import 'package:nrs_flutter_lib/study/sync/study_result_log.dart';

/// The Age exercise's results, by age.
const ageResults = StudyResultLog(
  id: 'age',
  resultsKey: 'ageResults',
  limit: 10,
);

/// The Time exercise's results, by unit and number, e.g. `hour:4`: the hour,
/// minute and second of a question are practiced apart.
const timeResults = StudyResultLog(
  id: 'time',
  resultsKey: 'timeResults',
  limit: 10,
);
