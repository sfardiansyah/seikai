import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/application/build_session.dart';
import 'package:seikai/application/submit_answer.dart';
import 'package:seikai/domain/scheduler.dart';
import 'package:seikai/infrastructure/database.dart';
import 'package:seikai/infrastructure/review_repository.dart';
import 'package:seikai/infrastructure/seeder.dart';
import 'package:seikai/infrastructure/study_repository.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
  });

  tearDown(() => db.close());

  test('a submitted Review survives and reschedules its Card', () async {
    final now = DateTime.now();
    await WalkingSkeletonSeeder(db).seedIfEmpty();

    final study = DriftStudyRepository(db);
    final sessionCard = await BuildSession(study)(now);
    expect(sessionCard, isNotNull);
    expect(sessionCard!.prompt, '猫');
    expect(sessionCard.options.toSet(), {'kucing', 'anjing', 'burung', 'ikan'});

    final reviews = DriftReviewRepository(db);
    await SubmitAnswer(reviews: reviews, scheduler: const FixedScheduler())(
      sessionCard: sessionCard,
      chosen: 'kucing',
      responseMs: 900,
      now: now,
    );

    final restartedStudy = DriftStudyRepository(db);
    final restartedReviews = DriftReviewRepository(db);
    expect(await restartedReviews.count(), 1);
    expect(await restartedStudy.nextDueCard(now), isNull);
    expect(
      await restartedStudy.nextDueCard(now.add(const Duration(days: 1))),
      isNotNull,
    );
  });

  test('a slow correct answer does not count as a lapse', () async {
    final now = DateTime.now();
    await WalkingSkeletonSeeder(db).seedIfEmpty();

    final sessionCard = await BuildSession(DriftStudyRepository(db))(now);
    await SubmitAnswer(
      reviews: DriftReviewRepository(db),
      scheduler: const FixedScheduler(),
    )(sessionCard: sessionCard!, chosen: 'kucing', responseMs: 20000, now: now);

    final card = await db.select(db.cards).getSingle();
    expect(card.reps, 1);
    expect(card.lapses, 0);
  });

  test('a Review survives closing and reopening the database file', () async {
    final directory = await Directory.systemTemp.createTemp('seikai_test');
    final file = File('${directory.path}/seikai.sqlite');
    addTearDown(() => directory.delete(recursive: true));

    final now = DateTime.now();
    final first = AppDatabase(NativeDatabase(file));
    await WalkingSkeletonSeeder(first).seedIfEmpty();
    final sessionCard = await BuildSession(DriftStudyRepository(first))(now);
    await SubmitAnswer(
      reviews: DriftReviewRepository(first),
      scheduler: const FixedScheduler(),
    )(sessionCard: sessionCard!, chosen: 'kucing', responseMs: 900, now: now);
    await first.close();

    final reopened = AppDatabase(NativeDatabase(file));
    addTearDown(reopened.close);

    expect(await DriftReviewRepository(reopened).count(), 1);
    expect(await DriftStudyRepository(reopened).nextDueCard(now), isNull);
  });
}
