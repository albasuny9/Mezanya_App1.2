import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class UpdateTransactionParams {
  const UpdateTransactionParams({
    required this.original,
    required this.updated,
  });

  final TransactionEntity original;
  final TransactionEntity updated;
}

class UpdateTransactionUseCase {
  const UpdateTransactionUseCase(
    this._transactionRepository,
    this._walletRepository,
  );

  final TransactionRepository _transactionRepository;
  final WalletRepository _walletRepository;

  Future<void> call(UpdateTransactionParams params) async {
    if (params.original.transferType == 'wallet-to-wallet' ||
        params.updated.transferType == 'wallet-to-wallet') {
      throw ArgumentError(
        'Wallet-to-wallet transfers are managed via wallet transfers',
      );
    }

    final wallets = await _walletRepository.getWallets();

    if (params.original.walletId != null) {
      final originalIndex =
          wallets.indexWhere((w) => w.id == params.original.walletId);
      if (originalIndex != -1) {
        final wallet = wallets[originalIndex];
        wallets[originalIndex] = wallet.copyWith(
          balance: _reverseBalanceChange(
            wallet.balance,
            params.original.type,
            params.original.amount,
          ),
        );
      }
    }

    if (params.updated.walletId != null) {
      final updatedIndex =
          wallets.indexWhere((w) => w.id == params.updated.walletId);
      if (updatedIndex == -1) {
        throw StateError('Updated wallet not found');
      }
      final wallet = wallets[updatedIndex];
      final newBalance = _applyBalanceChange(
        wallet.balance,
        params.updated.type,
        params.updated.amount,
      );
      if (newBalance < 0) {
        throw StateError('Insufficient wallet balance');
      }
      wallets[updatedIndex] = wallet.copyWith(balance: newBalance);
    }

    final transactions = await _transactionRepository.getTransactions();
    final updatedTransactions = transactions
        .map((t) => t.id == params.updated.id ? params.updated : t)
        .toList();

    await _walletRepository.saveWallets(wallets);
    await _transactionRepository.saveTransactions(updatedTransactions);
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
