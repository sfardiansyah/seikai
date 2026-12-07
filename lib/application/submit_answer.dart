import '../domain/grading.dart';
import '../domain/repositories.dart';
import '../domain/review.dart';
import '../domain/scheduler.dart';
import 'build_session.dart';

class SubmitAnswer {
  const SubmitAnswer({
    required this.reviews,
    required this.scheduler,
    this.thresholds = const GradingThresholds(),
  });

  final ReviewRepository reviews;
  final Scheduler scheduler;
  final GradingThresholds thresholds;

  Future<Review> call({
    required SessionCard sessionCard,
    required String chosen,
    required int responseMs,
    required DateTime now,
  }) async {
    final correct = chosen == sessionCard.answer;
    final grade = gradeReview(
      correct: correct,
      responseMs: responseMs,
      thresholds: thresholds,
    );
    final review = Review(
      cardId: sessionCard.card.id,
      grade: grade,
      responseMs: responseMs,
      chosen: chosen,
      correct: correct,
      reviewedAt: now,
    );

    await reviews.record(review, scheduler.nextDue(now, grade));
    return review;
  }
}
