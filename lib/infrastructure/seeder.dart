import 'package:drift/drift.dart';

import '../domain/face.dart';
import 'database.dart';

/// Inserts the one hardcoded Entry, Card, and Decoy Set the walking skeleton
/// studies. Safe to call on every launch.
class WalkingSkeletonSeeder {
  const WalkingSkeletonSeeder(this.db);

  final AppDatabase db;

  Future<void> seedIfEmpty() async {
    if (await db.select(db.entries).get().then((rows) => rows.isNotEmpty)) {
      return;
    }

    await db.transaction(() async {
      final entryId = await db
          .into(db.entries)
          .insert(
            EntriesCompanion.insert(
              kanji: '猫',
              reading: 'ねこ',
              gloss: 'kucing',
              createdAt: DateTime.now(),
            ),
          );

      await db
          .into(db.cards)
          .insert(
            CardsCompanion.insert(
              entry: entryId,
              promptFace: Face.kanji.name,
              answerFace: Face.gloss.name,
              due: DateTime.now().subtract(const Duration(minutes: 1)),
            ),
          );

      final decoySetId = await db
          .into(db.decoySets)
          .insert(
            DecoySetsCompanion.insert(
              entry: entryId,
              answerFace: Face.gloss.name,
            ),
          );

      for (final text in ['anjing', 'burung', 'ikan']) {
        await db
            .into(db.decoys)
            .insert(
              DecoysCompanion.insert(
                decoySet: decoySetId,
                decoyText: text,
                source: const Value('hardcoded'),
              ),
            );
      }
    });
  }
}
