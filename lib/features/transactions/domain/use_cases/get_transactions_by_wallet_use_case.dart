import 'package:mezanya/features/transactions/domain/entities/transaction_entity.dart';
import 'package:mezanya/features/transactions/domain/repositories/transaction_repository.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class GetTransactionsByWalletParams {
  const GetTransactionsByWalletParams({required this.walletId});

  final String walletId;
}

class GetTransactionsByWalletUseCase {
  const GetTransactionsByWalletUseCase(
    this._transactionRepository,
    this._walletRepository,
  );

  final TransactionRepository _transactionRepository;
  final WalletRepository _walletRepository;

  Future<List<TransactionEntity>> call(
    GetTransactionsByWalletParams params,
  ) async {
    final walletId = params.walletId;
    final transactions = await _transactionRepository.getTransactions();
    final walletTransactions = transactions
        .where((tx) => tx.walletId == walletId)
        .toList();

    final transfers = await _walletRepository.getWalletTransfers();
    final transferTransactions = transfers
        .where(
          (transfer) =>
              transfer.fromWalletId == walletId ||
              transfer.toWalletId == walletId,
        )
        .map(
          (transfer) => TransactionEntity(
            id: transfer.id,
            fromWalletId: transfer.fromWalletId,
            toWalletId: transfer.toWalletId,
            transferType: 'wallet-to-wallet',
            amount: transfer.amount,
            type: 'transfer',
            createdAt: transfer.createdAt,
            notes: transfer.notes,
            walletId: transfer.fromWalletId == walletId
                ? transfer.fromWalletId
                : transfer.toWalletId,
          ),
        )
        .toList();

    return [...walletTransactions, ...transferTransactions]
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
  }
}
