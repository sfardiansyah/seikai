import 'package:drift/drift.dart';
import 'package:seikai/infrastructure/database.dart';

/// Inserts a due kanji→gloss Card with its Decoy Set so review tests have
/// something presentable before the decoy engine exists.
Future<void> seedReviewableEntry(
  AppDatabase db, {
  DateTime? now,
  String kanji = '猫',
  String reading = 'ねこ',
  String gloss = 'kucing',
  List<String> decoys = const ['anjing', 'burung', 'ikan'],
}) async {
  final entryId = await db
      .into(db.entries)
      .insert(
        EntriesCompanion.insert(
          kanji: kanji,
          reading: reading,
          gloss: gloss,
          createdAt: now ?? DateTime.now(),
        ),
      );

  await db
      .into(db.cards)
      .insert(
        CardsCompanion.insert(
          entry: entryId,
          promptFace: 'kanji',
          answerFace: 'gloss',
          due: (now ?? DateTime.now()).subtract(const Duration(minutes: 1)),
        ),
      );

  final setId = await db
      .into(db.decoySets)
      .insert(
        DecoySetsCompanion.insert(entry: entryId, answerFace: 'gloss'),
      );
  for (final text in decoys) {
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
