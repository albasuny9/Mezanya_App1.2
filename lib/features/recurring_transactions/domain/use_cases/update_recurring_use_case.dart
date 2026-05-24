import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';

class UpdateRecurringUseCase {
  const UpdateRecurringUseCase(this._repository);

  final RecurringRepository _repository;

  Future<void> call(RecurringTransactionEntity recurring) async {
    final items = await _repository.getRecurringTransactions();
    final index = items.indexWhere((r) => r.id == recurring.id);
    if (index == -1) {
      throw StateError('Recurring transaction not found');
    }
    items[index] = recurring;
    await _repository.saveRecurringTransactions(items);
  }
}
