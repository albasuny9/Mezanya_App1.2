import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class AddTransactionParams {
  const AddTransactionParams({required this.transaction});

  final TransactionEntity transaction;
}

class AddTransactionUseCase {
  const AddTransactionUseCase(
    this._transactionRepository,
    this._walletRepository,
  );

  final TransactionRepository _transactionRepository;
  final WalletRepository _walletRepository;

  Future<void> call(AddTransactionParams params) async {
    final transaction = params.transaction;

    if (transaction.transferType == 'wallet-to-wallet') {
      throw ArgumentError(
        'Wallet-to-wallet transfers must use TransferBetweenWalletsUseCase',
      );
    }

    if (transaction.walletId == null) {
      throw ArgumentError('Transaction requires a walletId');
    }
    if (transaction.amount <= 0) {
      throw ArgumentError('Transaction amount must be positive');
    }

    final wallets = await _walletRepository.getWallets();
    final index = wallets.indexWhere((w) => w.id == transaction.walletId);
    if (index == -1) {
      throw StateError('Wallet not found');
    }

    final wallet = wallets[index];
    final updatedBalance = _applyBalanceChange(
      wallet.balance,
      transaction.type,
      transaction.amount,
    );
    if (updatedBalance < 0) {
      throw StateError('Insufficient wallet balance');
    }

    wallets[index] = wallet.copyWith(balance: updatedBalance);

    final transactions = await _transactionRepository.getTransactions();
    await _walletRepository.saveWallets(wallets);
    await _transactionRepository.saveTransactions([
      ...transactions,
      transaction,
    ]);
  }

  double _applyBalanceChange(
    double currentBalance,
    String type,
    double amount,
  ) {
    switch (type) {
      case 'income':
        return currentBalance + amount;
      case 'expense':
        return currentBalance - amount;
      default:
        throw ArgumentError('Unsupported transaction type: $type');
    }
  }
}
