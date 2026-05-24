import 'package:flutter_test/flutter_test.dart';
import 'package:mezanya/core/services/budget_cycle_service.dart';

void main() {
  test('budget cycle key uses start day', () {
    final service = BudgetCycleService();
    final key = service.cycleKeyFor(5, DateTime(2026, 5, 1));
    expect(key, '2026-04-05');
  });
}
