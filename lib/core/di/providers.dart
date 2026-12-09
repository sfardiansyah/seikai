import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/dictionary/domain/dictionary.dart';
import '../../features/note/application/insert_entry.dart';
import '../../features/note/domain/repositories.dart';
import '../../features/review/domain/build_session.dart';
import '../../features/review/domain/grading.dart';
import '../../features/review/domain/repositories.dart';
import '../../features/review/domain/scheduler.dart';
import '../../features/review/domain/submit_answer.dart';

final entryRepositoryProvider = Provider<EntryRepository>(
  (ref) =>
      throw UnimplementedError('entryRepositoryProvider must be overridden'),
);

final studyRepositoryProvider = Provider<StudyRepository>(
  (ref) =>
      throw UnimplementedError('studyRepositoryProvider must be overridden'),
);

final readingSourceProvider = Provider<ReadingSource>(
  (ref) => throw UnimplementedError('readingSourceProvider must be overridden'),
);

final reviewRepositoryProvider = Provider<ReviewRepository>(
  (ref) =>
      throw UnimplementedError('reviewRepositoryProvider must be overridden'),
);

final schedulerProvider = Provider<Scheduler>((ref) => const FixedScheduler());

final gradingThresholdsProvider = Provider<GradingThresholds>(
  (ref) => const GradingThresholds(),
);

final insertEntryProvider = Provider<InsertEntry>(
  (ref) => InsertEntry(ref.watch(entryRepositoryProvider)),
);

final entriesProvider = FutureProvider<List<EntryWithCards>>(
  (ref) => ref.watch(entryRepositoryProvider).all(),
);

final buildSessionProvider = Provider<BuildSession>(
  (ref) => BuildSession(ref.watch(studyRepositoryProvider)),
);

final submitAnswerProvider = Provider<SubmitAnswer>(
  (ref) => SubmitAnswer(
    reviews: ref.watch(reviewRepositoryProvider),
    scheduler: ref.watch(schedulerProvider),
    thresholds: ref.watch(gradingThresholdsProvider),
  ),
);

final sessionProvider = FutureProvider<SessionCard?>(
  (ref) => ref.watch(buildSessionProvider)(DateTime.now()),
);

final reviewCountProvider = FutureProvider<int>(
  (ref) => ref.watch(reviewRepositoryProvider).count(),
);
