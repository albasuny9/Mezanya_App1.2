import 'package:mezanya/features/transactions/data/data_sources/abstract/transaction_local_data_source.dart';
import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';

class TransactionRepositoryImpl implements TransactionRepository {
  TransactionRepositoryImpl(this._localDataSource);

  final TransactionLocalDataSource _localDataSource;

  @override
  Future<List<TransactionEntity>> getTransactions() =>
      _localDataSource.getTransactions();

  @override
  Future<void> saveTransactions(List<TransactionEntity> transactions) =>
      _localDataSource.saveTransactions(transactions);
}
