/// Basic recurring schedule helpers for planning and due-date checks.
class RecurringScheduleService {
  DateTime? nextOccurrence(
    RecurringScheduleEntity recurring,
    DateTime after,
  ) {
    final occurrences = occurrencesInRange(
      recurring,
      after,
      after.add(const Duration(days: 400)),
      planningMode: true,
    );
    for (final occurrence in occurrences) {
      if (occurrence.isAfter(after)) {
        return occurrence;
      }
    }
    return null;
  }

  List<DateTime> occurrencesInRange(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end, {
    bool planningMode = false,
  }) {
    final normalizedStart = _dateOnly(start);
    final normalizedEnd = _dateOnly(end);
    if (normalizedEnd.isBefore(normalizedStart)) return [];

    switch (recurring.recurrencePattern) {
      case 'daily':
        return _dailyOccurrences(normalizedStart, normalizedEnd);
      case 'weekly':
        return _weeklyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          planningMode: planningMode,
        );
      case 'biweekly':
        return _intervalWeeklyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          intervalWeeks: 2,
          planningMode: planningMode,
        );
      case 'every_3_weeks':
        return _intervalWeeklyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          intervalWeeks: 3,
          planningMode: planningMode,
        );
      case 'monthly':
        return _monthlyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
        );
      case 'every_2_months':
        return _everyNMonthsOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          months: 2,
        );
      case 'every_3_months':
        return _everyNMonthsOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          months: 3,
        );
      case 'every_6_months':
        return _everyNMonthsOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
          months: 6,
        );
      case 'yearly':
        return _yearlyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
        );
      default:
        return _monthlyOccurrences(
          recurring,
          normalizedStart,
          normalizedEnd,
        );
    }
  }

  bool wasHandled(RecurringScheduleEntity recurring, DateTime occurrence) {
    if (recurring.lastHandledOccurrenceAt == null) return false;
    final handled = DateTime.tryParse(recurring.lastHandledOccurrenceAt!);
    if (handled == null) return false;
    return _dateOnly(handled) == _dateOnly(occurrence);
  }

  List<DateTime> _dailyOccurrences(DateTime start, DateTime end) {
    final results = <DateTime>[];
    var cursor = start;
    while (!cursor.isAfter(end)) {
      results.add(cursor);
      cursor = cursor.add(const Duration(days: 1));
    }
    return results;
  }

  List<DateTime> _weeklyOccurrences(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end, {
    required bool planningMode,
  }) {
    return _intervalWeeklyOccurrences(
      recurring,
      start,
      end,
      intervalWeeks: 1,
      planningMode: planningMode,
    );
  }

  List<DateTime> _intervalWeeklyOccurrences(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end, {
    required int intervalWeeks,
    required bool planningMode,
  }) {
    final weekday = recurring.weekday ?? recurring.dayOfMonth % 7;
    final anchor = _anchorDate(recurring, planningMode: planningMode);
    final results = <DateTime>[];

    var cursor = start;
    while (!cursor.isAfter(end)) {
      if (cursor.weekday == weekday) {
        if (planningMode || anchor == null) {
          results.add(cursor);
        } else {
          final weeks = cursor.difference(anchor).inDays ~/ 7;
          if (weeks % intervalWeeks == 0) {
            results.add(cursor);
          }
        }
      }
      cursor = cursor.add(const Duration(days: 1));
    }
    return results;
  }

  List<DateTime> _monthlyOccurrences(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end,
  ) {
    final results = <DateTime>[];
    var year = start.year;
    var month = start.month;

    while (DateTime(year, month, 1).isBefore(end.add(const Duration(days: 32)))) {
      final day = _clampDay(year, month, recurring.dayOfMonth);
      final occurrence = DateTime(year, month, day);
      if (!occurrence.isBefore(start) && !occurrence.isAfter(end)) {
        results.add(occurrence);
      }
      month++;
      if (month > 12) {
        month = 1;
        year++;
      }
      if (DateTime(year, month, 1).isAfter(end)) break;
    }
    return results;
  }

  List<DateTime> _everyNMonthsOccurrences(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end, {
    required int months,
  }) {
    final results = <DateTime>[];
    var cursor = DateTime(start.year, start.month, recurring.dayOfMonth);

    while (!cursor.isAfter(end)) {
      if (!cursor.isBefore(start)) {
        results.add(_dateOnly(cursor));
      }
      final nextMonth = cursor.month + months;
      final yearOffset = (nextMonth - 1) ~/ 12;
      final month = ((nextMonth - 1) % 12) + 1;
      final day = _clampDay(cursor.year + yearOffset, month, recurring.dayOfMonth);
      cursor = DateTime(cursor.year + yearOffset, month, day);
    }
    return results;
  }

  List<DateTime> _yearlyOccurrences(
    RecurringScheduleEntity recurring,
    DateTime start,
    DateTime end,
  ) {
    final results = <DateTime>[];
    final month = recurring.monthOfYear ?? start.month;

    for (var year = start.year; year <= end.year; year++) {
      final day = _clampDay(year, month, recurring.dayOfMonth);
      final occurrence = DateTime(year, month, day);
      if (!occurrence.isBefore(start) && !occurrence.isAfter(end)) {
        results.add(occurrence);
      }
    }
    return results;
  }

  DateTime? _anchorDate(
    RecurringScheduleEntity recurring, {
    required bool planningMode,
  }) {
    if (planningMode) return null;
    if (recurring.anchorDate == null) return null;
    return DateTime.tryParse(recurring.anchorDate!);
  }

  DateTime _dateOnly(DateTime value) =>
      DateTime(value.year, value.month, value.day);

  int _clampDay(int year, int month, int day) {
    final lastDay = DateTime(year, month + 1, 0).day;
    return day.clamp(1, lastDay);
  }
}

/// Minimal schedule fields used by [RecurringScheduleService].
class RecurringScheduleEntity {
  const RecurringScheduleEntity({
    required this.dayOfMonth,
    required this.recurrencePattern,
    this.weekday,
    this.monthOfYear,
    this.anchorDate,
    this.lastHandledOccurrenceAt,
  });

  final int dayOfMonth;
  final String recurrencePattern;
  final int? weekday;
  final int? monthOfYear;
  final String? anchorDate;
  final String? lastHandledOccurrenceAt;
}
