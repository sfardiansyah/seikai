import 'dart:convert';

import 'package:drift/drift.dart' show Value;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/core/database/database.dart';
import 'package:seikai/features/note/data/entry_repository.dart';
import 'package:seikai/features/note/domain/card.dart';
import 'package:seikai/features/note/domain/entry.dart';
import 'package:seikai/features/note/domain/face.dart';
import 'package:seikai/features/review/data/study_repository.dart';

void main() {
  late AppDatabase db;
  late DriftEntryRepository entries;
  late DriftStudyRepository study;
  final now = DateTime.utc(2026, 12, 8, 10);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    entries = DriftEntryRepository(db);
    study = DriftStudyRepository(db);
  });

  tearDown(() => db.close());

  test('a Card is offered once its Decoy Pool is ready', () async {
    const entry = Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
    final saved = await entries.add(entry, materialiseCards(entry), now);

    expect(await study.nextDueCard(now), isNull);

    final poolId = await db
        .into(db.decoyPools)
        .insert(
          DecoyPoolsCompanion.insert(
            entryId: saved.id,
            face: 'gloss',
            items: jsonEncode(['anjing', 'burung', 'ikan']),
            source: const Value('test'),
            updatedAt: now,
          ),
        );

    expect(await study.nextDueCard(now), isNull);

    await (db.update(db.decoyPools)..where((pool) => pool.id.equals(poolId)))
        .write(const DecoyPoolsCompanion(status: Value('ready')));

    final card = await study.nextDueCard(now);
    expect(card, isNotNull);
    expect(card!.answerFace, Face.gloss);
  });
}
