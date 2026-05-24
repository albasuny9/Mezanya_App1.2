import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';

abstract class RecurringLocalDataSource {
  Future<List<RecurringTransactionEntity>> getRecurringTransactions();

  Future<void> saveRecurringTransactions(
    List<RecurringTransactionEntity> items,
  );
}
