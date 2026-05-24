import 'package:mezanya/core/services/budget_cycle_service.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';

class GetTransactionsInCycleParams {
  const GetTransactionsInCycleParams({
    required this.startDay,
    required this.referenceDate,
  });

  final int startDay;
  final DateTime referenceDate;
}

class GetTransactionsInCycleUseCase {
  const GetTransactionsInCycleUseCase(
    this._repository,
    this._cycleService,
  );

  final TransactionRepository _repository;
  final BudgetCycleService _cycleService;

  Future<List<TransactionEntity>> call(GetTransactionsInCycleParams params) async {
    final cycleStart =
        _cycleService.cycleStartFor(params.startDay, params.referenceDate);
    final cycleEnd = _cycleService.cycleEndFor(params.startDay, cycleStart);

    final transactions = await _repository.getTransactions();
    return transactions.where((tx) {
      if (tx.transferType == 'wallet-to-wallet') return false;
      return _cycleService.isInCycle(tx.createdAt, cycleStart, cycleEnd);
    }).toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
