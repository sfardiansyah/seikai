import 'grade.dart';

/// Schedules the next presentation of a Card.
abstract interface class Scheduler {
  DateTime nextDue(DateTime now, Grade grade);
}

/// Walking-skeleton scheduler: every Grade schedules one fixed day ahead.
class FixedScheduler implements Scheduler {
  const FixedScheduler();

  @override
  DateTime nextDue(DateTime now, Grade grade) =>
      now.add(const Duration(days: 1));
}
