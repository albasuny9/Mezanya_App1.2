import 'package:mezanya/features/recurring_transactions/data/data_sources/abstract/recurring_local_data_source.dart';
import 'package:mezanya/features/recurring_transactions/domain/entities/recurring_transaction_entity.dart';
import 'package:mezanya/features/recurring_transactions/domain/repositories/recurring_repository.dart';

class RecurringRepositoryImpl implements RecurringRepository {
  RecurringRepositoryImpl(this._dataSource);

  final RecurringLocalDataSource _dataSource;

  @override
  Future<List<RecurringTransactionEntity>> getRecurringTransactions() {
    return _dataSource.getRecurringTransactions();
  }

  @override
  Future<void> saveRecurringTransactions(
    List<RecurringTransactionEntity> items,
  ) {
    return _dataSource.saveRecurringTransactions(items);
  }
}
