import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';

class GetRecurringTransactionsUseCase {
  const GetRecurringTransactionsUseCase(this._repository);

  final RecurringRepository _repository;

  Future<List<RecurringTransactionEntity>> call() {
    return _repository.getRecurringTransactions();
  }
}
