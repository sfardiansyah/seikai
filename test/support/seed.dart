import 'package:drift/drift.dart';
import 'package:seikai/domain/face.dart';
import 'package:seikai/infrastructure/database.dart';

/// Inserts a due kanji→gloss Card with its Decoy Set so review tests have
/// something presentable before the decoy engine exists.
Future<void> seedReviewableEntry(AppDatabase db) async {
  final now = DateTime.now();
  final entryId = await db
      .into(db.entries)
      .insert(
        EntriesCompanion.insert(
          kanji: '猫',
          reading: 'ねこ',
          gloss: 'kucing',
          createdAt: now,
        ),
      );

  await db
      .into(db.cards)
      .insert(
        CardsCompanion.insert(
          entry: entryId,
          promptFace: Face.kanji.name,
          answerFace: Face.gloss.name,
          due: now.subtract(const Duration(minutes: 1)),
        ),
      );

  final setId = await db
      .into(db.decoySets)
      .insert(
        DecoySetsCompanion.insert(entry: entryId, answerFace: Face.gloss.name),
      );
  for (final text in ['anjing', 'burung', 'ikan']) {
    await db
        .into(db.decoys)
        .insert(
          DecoysCompanion.insert(
            decoySet: setId,
            decoyText: text,
            source: const Value('test'),
          ),
        );
  }
}
