import 'grade.dart';

/// Response-time boundaries, in milliseconds, for a correct answer.
class GradingThresholds {
  const GradingThresholds({
    this.easyMs = 3000,
    this.goodMs = 7000,
    this.hardMs = 12000,
  });

  final int easyMs;
  final int goodMs;
  final int hardMs;
}

/// The choice is the grading act. A wrong answer is always "again"; a correct
/// one is graded by how long it took.
Grade gradeReview({
  required bool correct,
  required int responseMs,
  GradingThresholds thresholds = const GradingThresholds(),
}) {
  if (!correct) return Grade.again;
  if (responseMs < thresholds.easyMs) return Grade.easy;
  if (responseMs < thresholds.goodMs) return Grade.good;
  if (responseMs < thresholds.hardMs) return Grade.hard;
  return Grade.again;
}
