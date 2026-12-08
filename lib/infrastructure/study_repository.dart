import 'package:drift/drift.dart';

import '../domain/card.dart';
import '../domain/decoy_set.dart';
import '../domain/entry.dart';
import '../domain/face.dart';
import '../domain/repositories.dart';
import 'database.dart';

class DriftStudyRepository implements StudyRepository {
  const DriftStudyRepository(this.db);

  final AppDatabase db;

  @override
  Future<Card?> nextDueCard(DateTime now) async {
    final row =
        await (db.select(db.cards).join([
                innerJoin(
                  db.decoySets,
                  db.decoySets.entry.equalsExp(db.cards.entry) &
                      db.decoySets.answerFace.equalsExp(db.cards.answerFace),
                ),
              ])
              ..where(db.cards.due.isSmallerOrEqualValue(now))
              ..orderBy([OrderingTerm.asc(db.cards.due)])
              ..limit(1))
            .getSingleOrNull();
    if (row == null) return null;

    final card = row.readTable(db.cards);
    return Card(
      id: card.id,
      entryId: card.entry,
      promptFace: Face.values.byName(card.promptFace),
      answerFace: Face.values.byName(card.answerFace),
    );
  }

  @override
  Future<Entry?> entryById(int id) async {
    final row = await (db.select(
      db.entries,
    )..where((entry) => entry.id.equals(id))).getSingleOrNull();
    if (row == null) return null;

    return Entry(
      id: row.id,
      kanji: row.kanji,
      reading: row.reading,
      gloss: row.gloss,
      glossLanguage: row.glossLanguage,
    );
  }

  @override
  Future<DecoySet?> decoySetFor(int entryId, Face answerFace) async {
    final set =
        await (db.select(db.decoySets)..where(
              (set) =>
                  set.entry.equals(entryId) &
                  set.answerFace.equals(answerFace.name),
            ))
            .getSingleOrNull();
    if (set == null) return null;

    final decoyRows = await (db.select(
      db.decoys,
    )..where((decoy) => decoy.decoySet.equals(set.id))).get();

    return DecoySet(
      id: set.id,
      entryId: set.entry,
      answerFace: Face.values.byName(set.answerFace),
      decoys: [for (final row in decoyRows) row.decoyText],
    );
  }
}
