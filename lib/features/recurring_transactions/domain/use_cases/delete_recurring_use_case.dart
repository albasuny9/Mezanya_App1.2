import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';

class DeleteRecurringUseCase {
  const DeleteRecurringUseCase(this._repository);

  final RecurringRepository _repository;

  Future<void> call(String recurringId) async {
    final items = await _repository.getRecurringTransactions();
    await _repository.saveRecurringTransactions(
      items.where((r) => r.id != recurringId).toList(),
    );
  }
}
