import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/features/note/domain/card.dart';
import 'package:seikai/features/note/domain/entry.dart';
import 'package:seikai/features/note/domain/face.dart';
import 'package:seikai/core/database/database.dart';
import 'package:seikai/features/note/data/entry_repository.dart';

void main() {
  late AppDatabase db;
  late DriftEntryRepository entries;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    entries = DriftEntryRepository(db);
  });

  tearDown(() => db.close());

  test('add stores the Entry and every Card it was given', () async {
    const entry = Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
    final now = DateTime.utc(2026, 12, 8, 10);

    final saved = await entries.add(entry, materialiseCards(entry), now);

    expect(saved.id, greaterThan(0));
    final stored = await entries.all();
    expect(stored, hasLength(1));
    expect(stored.single.entry.kanji, '猫');
    expect(stored.single.entry.gloss, 'kucing');
    expect(stored.single.cards, hasLength(6));
    expect(
      stored.single.cards.map((card) => (card.promptFace, card.answerFace)),
      contains((Face.reading, Face.gloss)),
    );

    final row = await (db.select(
      db.entries,
    )..where((entry) => entry.id.equals(saved.id))).getSingle();
    expect(row.writing, 'kanji');
  });

  test(
    'findByKanji finds the stored spelling and ignores anything else',
    () async {
      const entry = Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
      await entries.add(entry, materialiseCards(entry), DateTime.utc(2026));

      expect((await entries.findByKanji('猫'))?.gloss, 'kucing');
      expect(await entries.findByKanji('犬'), isNull);
    },
  );
}
