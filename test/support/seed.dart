import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:seikai/core/database/database.dart';
import 'package:seikai/features/note/domain/face.dart';

/// Inserts a due kanji→gloss Card with its Decoy Pool so review tests have
/// something presentable before the decoy engine exists.
Future<void> seedReviewableEntry(AppDatabase db) async {
  final now = DateTime.now();
  final deckId = await db
      .into(db.decks)
      .insert(
        DecksCompanion.insert(
          name: 'Test deck',
          glossLang: 'id',
          createdAt: now,
        ),
      );
  final entryId = await db
      .into(db.entries)
      .insert(
        EntriesCompanion.insert(
          deckId: Value(deckId),
          writing: 'kanji',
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
          entryId: entryId,
          promptFace: Face.kanji.name,
          answerFace: Face.gloss.name,
          due: now.subtract(const Duration(minutes: 1)),
        ),
      );

  await db
      .into(db.decoyPools)
      .insert(
        DecoyPoolsCompanion.insert(
          entryId: entryId,
          face: Face.gloss.name,
          items: jsonEncode(['anjing', 'burung', 'ikan']),
          status: const Value('ready'),
          source: const Value('test'),
          updatedAt: now,
        ),
      );
}
