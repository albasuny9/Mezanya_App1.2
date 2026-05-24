import 'package:mezanya/core/services/recurring_schedule_service.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/transactions/domain/use_cases/add_transaction_use_case.dart';
import 'package:uuid/uuid.dart';

class ProcessAutoRecurringUseCase {
  ProcessAutoRecurringUseCase(
    this._recurringRepository,
    this._transactionRepository,
    this._addTransactionUseCase,
    this._scheduleService,
  );

  final RecurringRepository _recurringRepository;
  final TransactionRepository _transactionRepository;
  final AddTransactionUseCase _addTransactionUseCase;
  final RecurringScheduleService _scheduleService;

  static final Set<String> _sessionProcessed = {};

  Future<int> call(DateTime now) async {
    final recurringList = await _recurringRepository.getRecurringTransactions();
    final transactions = await _transactionRepository.getTransactions();
    final today = DateTime(now.year, now.month, now.day);
    var processedCount = 0;

    for (final recurring in recurringList) {
      if (recurring.executionType != 'auto') continue;
      if (_isSnoozed(recurring, today)) continue;

      final occurrences = _scheduleService.occurrencesInRange(
        recurring.asSchedule,
        today,
        today,
      );

      for (final occurrence in occurrences) {
        final dedupKey =
            '${recurring.id}_${occurrence.year}-${occurrence.month}-${occurrence.day}';
        if (_sessionProcessed.contains(dedupKey)) continue;
        if (_scheduleService.wasHandled(recurring.asSchedule, occurrence)) {
          _sessionProcessed.add(dedupKey);
          continue;
        }
        if (_hasSameDayTransaction(recurring, transactions, occurrence)) {
          _sessionProcessed.add(dedupKey);
          continue;
        }

        final tx = TransactionEntity(
          id: const Uuid().v4(),
          walletId: recurring.walletId,
          allocationId: recurring.allocationId,
          budgetScope: recurring.budgetScope,
          incomeSourceId: recurring.incomeSourceId,
          categoryId:
              recurring.categoryIds.isNotEmpty ? recurring.categoryIds.first : null,
          amount: recurring.amount,
          type: recurring.type,
          createdAt: DateTime(
            occurrence.year,
            occurrence.month,
            occurrence.day,
            now.hour,
            now.minute,
          ),
          notes: recurring.notes ?? recurring.name,
        );

        await _addTransactionUseCase(AddTransactionParams(transaction: tx));

        final updated = recurring.copyWith(
          lastHandledOccurrenceAt: occurrence.toIso8601String(),
        );
        final all = await _recurringRepository.getRecurringTransactions();
        final index = all.indexWhere((r) => r.id == recurring.id);
        if (index != -1) {
          all[index] = updated;
          await _recurringRepository.saveRecurringTransactions(all);
        }

        _sessionProcessed.add(dedupKey);
        processedCount++;
        transactions.add(tx);
      }
    }

    return processedCount;
  }

  bool _isSnoozed(RecurringTransactionEntity recurring, DateTime today) {
    if (recurring.snoozedUntil == null) return false;
    final snoozed = DateTime.tryParse(recurring.snoozedUntil!);
    if (snoozed == null) return false;
    return !today.isAfter(DateTime(snoozed.year, snoozed.month, snoozed.day));
  }

  bool _hasSameDayTransaction(
    RecurringTransactionEntity recurring,
    List<TransactionEntity> transactions,
    DateTime occurrence,
  ) {
    return transactions.any((tx) {
      if (tx.walletId != recurring.walletId) return false;
      if (tx.type != recurring.type) return false;
      if ((tx.amount - recurring.amount).abs() > 0.01) return false;
      return tx.createdAt.year == occurrence.year &&
          tx.createdAt.month == occurrence.month &&
          tx.createdAt.day == occurrence.day;
    });
  }
}
