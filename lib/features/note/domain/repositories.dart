import 'card.dart';
import 'entry.dart';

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
