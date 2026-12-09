import '../../decoy/domain/decoy_set.dart';
import '../../note/domain/card.dart';
import '../../note/domain/entry.dart';
import '../../note/domain/face.dart';
import 'review.dart';

abstract interface class StudyRepository {
  /// The earliest Card due at or before [now], or null when the queue is empty.
  Future<Card?> nextDueCard(DateTime now);

  Future<Entry?> entryById(int id);

  Future<DecoySet?> decoySetFor(int entryId, Face answerFace);
}

abstract interface class ReviewRepository {
  /// Persists [review] and reschedules its Card in one transaction.
  Future<void> record(Review review, DateTime nextDue);

  Future<int> count();
}
