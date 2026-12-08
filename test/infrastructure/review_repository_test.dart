import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/domain/card.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/domain/grade.dart';
import 'package:seikai/domain/review.dart';
import 'package:seikai/infrastructure/database.dart';
import 'package:seikai/infrastructure/entry_repository.dart';
import 'package:seikai/infrastructure/review_repository.dart';

void main() {
  late AppDatabase db;
  late DriftReviewRepository reviews;
  late int cardId;
  final now = DateTime.utc(2026, 12, 8, 10);

  setUp(() async {
    db = AppDatabase(NativeDatabase.memory());
    reviews = DriftReviewRepository(db);
    const entry = Entry(id: 0, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
    final saved = await DriftEntryRepository(db)
        .add(entry, materialiseCards(entry), now);
    final cards = await (db.select(
      db.cards,
    )..where((card) => card.entry.equals(saved.id))).get();
    cardId = cards.first.id;
  });

  tearDown(() => db.close());

  Future<CardRow> storedCard() => (db.select(
    db.cards,
  )..where((card) => card.id.equals(cardId))).getSingle();

  Review review(Grade grade, {required bool correct}) => Review(
    cardId: cardId,
    grade: grade,
    responseMs: 500,
    chosen: 'kucing',
    correct: correct,
    reviewedAt: now,
  );

  test(
    'a very slow correct answer lapses because its Grade is again',
    () async {
      await reviews.record(
        review(Grade.again, correct: true),
        now.add(const Duration(days: 1)),
      );

      final card = await storedCard();
      expect(card.reps, 1);
      expect(card.lapses, 1);
      expect(card.lastReview, isNotNull);
      expect(card.lastReview!.isAtSameMomentAs(now), isTrue);
    },
  );

  test('a correct easy answer does not lapse', () async {
    await reviews.record(
      review(Grade.easy, correct: true),
      now.add(const Duration(days: 1)),
    );

    final card = await storedCard();
    expect(card.reps, 1);
    expect(card.lapses, 0);
  });
}
