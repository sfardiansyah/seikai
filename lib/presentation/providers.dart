import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../application/build_session.dart';
import '../application/submit_answer.dart';
import '../domain/dictionary.dart';
import '../domain/grading.dart';
import '../domain/repositories.dart';
import '../domain/scheduler.dart';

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
