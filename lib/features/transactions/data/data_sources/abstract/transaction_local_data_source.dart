import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';

abstract class TransactionLocalDataSource {
  Future<List<TransactionEntity>> getTransactions();

  Future<void> saveTransactions(List<TransactionEntity> transactions);
}
