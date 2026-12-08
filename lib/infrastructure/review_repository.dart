import 'package:drift/drift.dart';

import '../domain/grade.dart';
import '../domain/repositories.dart';
import '../domain/review.dart';
import 'database.dart';

class DriftReviewRepository implements ReviewRepository {
  const DriftReviewRepository(this.db);

  final AppDatabase db;

  @override
  Future<void> record(Review review, DateTime nextDue) {
    return db.transaction(() async {
      await db
          .into(db.reviews)
          .insert(
            ReviewsCompanion.insert(
              card: review.cardId,
              grade: review.grade.name,
              responseMs: review.responseMs,
              chosen: review.chosen,
              correct: review.correct,
              reviewedAt: review.reviewedAt,
            ),
          );

      final card = await (db.select(
        db.cards,
      )..where((card) => card.id.equals(review.cardId))).getSingle();

      await db
          .update(db.cards)
          .replace(
            card.copyWith(
              due: nextDue,
              lastReview: Value(review.reviewedAt),
              reps: card.reps + 1,
              // Lapses follow the Grade: a very slow correct answer is "again".
              lapses: review.grade == Grade.again
                  ? card.lapses + 1
                  : card.lapses,
            ),
          );
    });
  }

  @override
  Future<int> count() async {
    final count = db.reviews.id.count();
    final row = await (db.selectOnly(
      db.reviews,
    )..addColumns([count])).getSingle();
    return row.read(count) ?? 0;
  }
}
