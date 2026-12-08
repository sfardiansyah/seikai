import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/domain/card.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/domain/face.dart';
import 'package:seikai/infrastructure/database.dart';
import 'package:seikai/infrastructure/entry_repository.dart';
import 'package:seikai/infrastructure/study_repository.dart';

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

  test('a Card without a Decoy Set is not offered for review', () async {
    const entry = Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
    final saved = await entries.add(entry, materialiseCards(entry), now);

    expect(await study.nextDueCard(now), isNull);

    final setId = await db
        .into(db.decoySets)
        .insert(
          DecoySetsCompanion.insert(entry: saved.id, answerFace: 'gloss'),
        );
    for (final text in ['anjing', 'burung', 'ikan']) {
      await db
          .into(db.decoys)
          .insert(DecoysCompanion.insert(decoySet: setId, decoyText: text));
    }

    final card = await study.nextDueCard(now);
    expect(card, isNotNull);
    expect(card!.answerFace, Face.gloss);
  });
}
