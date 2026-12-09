import 'package:flutter_test/flutter_test.dart';
import 'package:seikai/features/review/domain/grade.dart';
import 'package:seikai/features/review/domain/grading.dart';
import 'package:seikai/features/review/domain/scheduler.dart';

void main() {
  group('gradeReview', () {
    test('a wrong answer is always again, however fast', () {
      expect(gradeReview(correct: false, responseMs: 100), Grade.again);
    });

    test('correct answers are graded by response time', () {
      expect(gradeReview(correct: true, responseMs: 0), Grade.easy);
      expect(gradeReview(correct: true, responseMs: 2999), Grade.easy);
      expect(gradeReview(correct: true, responseMs: 3000), Grade.good);
      expect(gradeReview(correct: true, responseMs: 6999), Grade.good);
      expect(gradeReview(correct: true, responseMs: 7000), Grade.hard);
      expect(gradeReview(correct: true, responseMs: 11999), Grade.hard);
      expect(gradeReview(correct: true, responseMs: 12000), Grade.again);
    });

    test('custom thresholds move the boundaries', () {
      const thresholds = GradingThresholds(
        easyMs: 500,
        goodMs: 1000,
        hardMs: 2000,
      );

      expect(
        gradeReview(correct: true, responseMs: 750, thresholds: thresholds),
        Grade.good,
      );
    });
  });

  test('FixedScheduler returns the same next due date for every Grade', () {
    final now = DateTime.utc(2026, 12, 7, 10);
    const scheduler = FixedScheduler();

    for (final grade in Grade.values) {
      expect(scheduler.nextDue(now, grade), now.add(const Duration(days: 1)));
    }
  });
}
