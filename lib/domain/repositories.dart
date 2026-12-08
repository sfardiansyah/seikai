import 'card.dart';
import 'decoy_set.dart';
import 'entry.dart';
import 'face.dart';
import 'review.dart';

/// An Entry together with the Cards it was materialised into.
class EntryWithCards {
  const EntryWithCards({required this.entry, required this.cards});

  final Entry entry;
  final List<Card> cards;
}

abstract interface class EntryRepository {
  Future<Entry?> findByKanji(String kanji);

  /// Persists [entry] and its Cards, due immediately, and returns the stored
  /// Entry with its id.
  Future<Entry> add(Entry entry, List<CardDirection> directions, DateTime now);

  Future<List<EntryWithCards>> all();
}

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
