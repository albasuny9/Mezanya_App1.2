import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class DeleteTransactionUseCase {
  const DeleteTransactionUseCase(
    this._transactionRepository,
    this._walletRepository,
  );

  final TransactionRepository _transactionRepository;
  final WalletRepository _walletRepository;

  Future<void> call(String transactionId) async {
    final transactions = await _transactionRepository.getTransactions();
    final transaction = transactions.firstWhere(
      (t) => t.id == transactionId,
      orElse: () => throw StateError('Transaction not found'),
    );

    if (transaction.transferType == 'wallet-to-wallet') {
      throw ArgumentError(
        'Wallet-to-wallet transfers are managed via wallet transfers',
      );
    }

    if (transaction.walletId != null) {
      final wallets = await _walletRepository.getWallets();
      final index = wallets.indexWhere((w) => w.id == transaction.walletId);
      if (index != -1) {
        final wallet = wallets[index];
        final reversedBalance = _reverseBalanceChange(
          wallet.balance,
          transaction.type,
          transaction.amount,
        );
        wallets[index] = wallet.copyWith(balance: reversedBalance);
        await _walletRepository.saveWallets(wallets);
      }
    }

    final updated =
        transactions.where((t) => t.id != transactionId).toList();
    await _transactionRepository.saveTransactions(updated);
  }

  double _reverseBalanceChange(
    double currentBalance,
    String type,
    double amount,
  ) {
    switch (type) {
      case 'income':
        return currentBalance - amount;
      case 'expense':
        return currentBalance + amount;
      default:
        return currentBalance;
    }
  }
}
