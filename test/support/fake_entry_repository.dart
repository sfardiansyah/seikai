import 'package:seikai/features/note/domain/card.dart';
import 'package:seikai/features/note/domain/entry.dart';
import 'package:seikai/features/note/domain/repositories.dart';

class FakeEntryRepository implements EntryRepository {
  final List<Entry> entries = [];
  final Map<int, List<CardDirection>> _cards = {};
  int _nextId = 1;

  List<CardDirection> cardsFor(int entryId) => _cards[entryId] ?? const [];

  @override
  Future<Entry?> findByKanji(String kanji) async =>
      entries.where((entry) => entry.kanji == kanji).firstOrNull;

  @override
  Future<Entry> add(
    Entry entry,
    List<CardDirection> directions,
    DateTime now,
  ) async {
    final saved = entry.withId(_nextId++);
    entries.add(saved);
    _cards[saved.id] = directions;
    return saved;
  }

  @override
  Future<List<EntryWithCards>> all() async => [
    for (final entry in entries) EntryWithCards(entry: entry, cards: const []),
  ];
}
