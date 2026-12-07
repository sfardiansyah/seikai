import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/application/build_session.dart';
import 'package:seikai/application/submit_answer.dart';
import 'package:seikai/domain/card.dart';
import 'package:seikai/domain/decoy_set.dart';
import 'package:seikai/domain/entry.dart';
import 'package:seikai/domain/face.dart';
import 'package:seikai/domain/grade.dart';
import 'package:seikai/domain/repositories.dart';
import 'package:seikai/domain/review.dart';
import 'package:seikai/domain/scheduler.dart';

void main() {
  final entry = const Entry(id: 1, kanji: '猫', reading: 'ねこ', gloss: 'kucing');
  final card = const Card(
    id: 10,
    entryId: 1,
    promptFace: Face.kanji,
    answerFace: Face.gloss,
  );
  final decoySet = const DecoySet(
    id: 5,
    entryId: 1,
    answerFace: Face.gloss,
    decoys: ['anjing', 'burung', 'ikan'],
  );

  late SessionCard sessionCard;
  late FakeReviewRepository reviews;
  late SubmitAnswer submitAnswer;
  final now = DateTime.utc(2026, 12, 7, 10);

  setUp(() {
    sessionCard = SessionCard(
      card: card,
      entry: entry,
      decoySet: decoySet,
      random: Random(1),
    );
    reviews = FakeReviewRepository();
    submitAnswer = SubmitAnswer(
      reviews: reviews,
      scheduler: const FixedScheduler(),
    );
  });

  test(
    'a correct choice records correctness and schedules one day ahead',
    () async {
      final review = await submitAnswer(
        sessionCard: sessionCard,
        chosen: 'kucing',
        responseMs: 1200,
        now: now,
      );

      expect(review.correct, isTrue);
      expect(review.grade, Grade.easy);
      expect(review.responseMs, 1200);
      expect(reviews.recorded, review);
      expect(reviews.nextDue, now.add(const Duration(days: 1)));
    },
  );

  test('a wrong choice is recorded as again', () async {
    final review = await submitAnswer(
      sessionCard: sessionCard,
      chosen: 'anjing',
      responseMs: 200,
      now: now,
    );

    expect(review.correct, isFalse);
    expect(review.grade, Grade.again);
    expect(reviews.recorded, review);
  });
}

class FakeReviewRepository implements ReviewRepository {
  Review? recorded;
  DateTime? nextDue;

  @override
  Future<void> record(Review review, DateTime due) async {
    recorded = review;
    nextDue = due;
  }

  @override
  Future<int> count() async => recorded == null ? 0 : 1;
}
