import 'package:drift/drift.dart';

import '../../../core/database/database.dart';
import '../domain/grade.dart';
import '../domain/repositories.dart';
import '../domain/review.dart';

class DriftReviewRepository implements ReviewRepository {
  const DriftReviewRepository(this.db);

  final AppDatabase db;

  @override
  Future<void> record(Review review, DateTime nextDue) {
    return db.transaction(() async {
      await db
          .into(db.reviewLogs)
          .insert(
            ReviewLogsCompanion.insert(
              cardId: review.cardId,
              rating: review.grade.name,
              correct: review.correct,
              chosenOption: review.chosen,
              responseMs: review.responseMs,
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
    final count = db.reviewLogs.id.count();
    final row = await (db.selectOnly(
      db.reviewLogs,
    )..addColumns([count])).getSingle();
    return row.read(count) ?? 0;
  }
}
