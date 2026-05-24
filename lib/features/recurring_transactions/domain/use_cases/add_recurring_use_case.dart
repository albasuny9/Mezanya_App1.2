import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';

class AddRecurringUseCase {
  const AddRecurringUseCase(this._repository);

  final RecurringRepository _repository;

  Future<void> call(RecurringTransactionEntity recurring) async {
    final items = await _repository.getRecurringTransactions();
    await _repository.saveRecurringTransactions([...items, recurring]);
  }
}
