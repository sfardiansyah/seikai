import 'package:seikai/domain/card.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/domain/repositories.dart';

class FakeEntryRepository implements EntryRepository {
  final List<Entry> entries = [];
  final Map<int, List<CardFaces>> _cards = {};
  int _nextId = 1;

  List<CardFaces> cardsFor(int entryId) => _cards[entryId] ?? const [];

  @override
  Future<Entry?> findByKanji(String kanji) async =>
      entries.where((entry) => entry.kanji == kanji).firstOrNull;

  @override
  Future<Entry> add(Entry entry, List<CardFaces> cards, DateTime now) async {
    final saved = Entry(
      id: _nextId++,
      kanji: entry.kanji,
      reading: entry.reading,
      gloss: entry.gloss,
      glossLanguage: entry.glossLanguage,
    );
    entries.add(saved);
    _cards[saved.id] = cards;
    return saved;
  }

  @override
  Future<List<EntryWithCards>> all() async => [
    for (final entry in entries)
      EntryWithCards(entry: entry, cards: const []),
  ];
}
