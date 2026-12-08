import 'package:drift/drift.dart';

import '../domain/card.dart';
import '../domain/entry.dart';
import '../domain/face.dart';
import '../domain/repositories.dart';
import 'database.dart';

class DriftEntryRepository implements EntryRepository {
  const DriftEntryRepository(this.db);

  final AppDatabase db;

  @override
  Future<Entry?> findByKanji(String kanji) async {
    final row = await (db.select(
      db.entries,
    )..where((entry) => entry.kanji.equals(kanji))).getSingleOrNull();
    if (row == null) return null;

    return _toEntry(row);
  }

  @override
  Future<Entry> add(Entry entry, List<CardDirection> directions, DateTime now) {
    return db.transaction(() async {
      final id = await db
          .into(db.entries)
          .insert(
            EntriesCompanion.insert(
              kanji: entry.kanji,
              reading: entry.reading,
              gloss: entry.gloss,
              glossLanguage: Value(entry.glossLanguage),
              createdAt: now,
            ),
          );

      for (final direction in directions) {
        await db
            .into(db.cards)
            .insert(
              CardsCompanion.insert(
                entry: id,
                promptFace: direction.prompt.name,
                answerFace: direction.answer.name,
                due: now,
              ),
            );
      }

      return entry.withId(id);
    });
  }

  @override
  Future<List<EntryWithCards>> all() async {
    final entryRows = await (db.select(
      db.entries,
    )..orderBy([(entry) => OrderingTerm.desc(entry.createdAt)])).get();
    final cardRows = await (db.select(
      db.cards,
    )..orderBy([(card) => OrderingTerm.asc(card.id)])).get();

    final cardsByEntry = <int, List<Card>>{};
    for (final row in cardRows) {
      cardsByEntry
          .putIfAbsent(row.entry, () => [])
          .add(
            Card(
              id: row.id,
              entryId: row.entry,
              promptFace: Face.values.byName(row.promptFace),
              answerFace: Face.values.byName(row.answerFace),
            ),
          );
    }

    return [
      for (final row in entryRows)
        EntryWithCards(
          entry: _toEntry(row),
          cards: cardsByEntry[row.id] ?? const [],
        ),
    ];
  }

  Entry _toEntry(EntryRow row) => Entry(
    id: row.id,
    kanji: row.kanji,
    reading: row.reading,
    gloss: row.gloss,
    glossLanguage: row.glossLanguage,
  );
}
