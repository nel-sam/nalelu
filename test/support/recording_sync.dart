import 'package:flutter_test/flutter_test.dart';
import 'package:nrs_flutter_lib/study/study_progress.dart';
import 'package:nrs_flutter_lib/study/sync/n_study_sync.dart';

/// Keeps what the exercises send to the API, whether logged in or not.
class RecordingSync extends NStudySync {
  RecordingSync._() : super(app: 'test', books: const []);

  /// Takes the place of the real sync until the test ends.
  factory RecordingSync.install() {
    final sync = RecordingSync._();
    NStudySync.instance = sync;
    addTearDown(() => NStudySync.instance = null);
    return sync;
  }

  final events = <({
    String book,
    String itemKey,
    StudyResult result,
    Map<String, StudyResult> abilities,
  })>[];

  @override
  Future<void> record(
    String book,
    String itemKey,
    StudyResult result,
    DateTime at, {
    Map<String, StudyResult> abilities = const {},
  }) async {
    events.add((
      book: book,
      itemKey: itemKey,
      result: result,
      abilities: abilities,
    ));
  }
}
