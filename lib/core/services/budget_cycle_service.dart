class BudgetCycleService {
  DateTime cycleStartFor(int startDay, DateTime date) {
    final normalized = DateTime(date.year, date.month, date.day);
    if (normalized.day >= startDay) {
      return DateTime(normalized.year, normalized.month, startDay);
    }
    final previousMonth = DateTime(normalized.year, normalized.month - 1, 1);
    return DateTime(previousMonth.year, previousMonth.month, startDay);
  }

  DateTime cycleEndFor(int startDay, DateTime cycleStart) {
    final nextCycleStart = DateTime(
      cycleStart.year,
      cycleStart.month + 1,
      startDay,
    );
    return nextCycleStart.subtract(const Duration(days: 1));
  }

  String cycleKeyFor(int startDay, DateTime date) {
    final start = cycleStartFor(startDay, date);
    final month = start.month.toString().padLeft(2, '0');
    final day = start.day.toString().padLeft(2, '0');
    return '${start.year}-$month-$day';
  }

  bool isInCycle(
    DateTime txDate,
    DateTime cycleStart,
    DateTime cycleEnd,
  ) {
    final normalized = DateTime(txDate.year, txDate.month, txDate.day);
    final start = DateTime(cycleStart.year, cycleStart.month, cycleStart.day);
    final end = DateTime(cycleEnd.year, cycleEnd.month, cycleEnd.day);
    return !normalized.isBefore(start) && !normalized.isAfter(end);
  }
}
