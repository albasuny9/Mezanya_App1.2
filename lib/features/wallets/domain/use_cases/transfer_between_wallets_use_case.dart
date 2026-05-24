import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class TransferBetweenWalletsParams {
  const TransferBetweenWalletsParams({
    required this.transfer,
  });

  final WalletTransferEntity transfer;
}

class TransferBetweenWalletsUseCase {
  const TransferBetweenWalletsUseCase(this._repository);

  final WalletRepository _repository;

  Future<void> call(TransferBetweenWalletsParams params) async {
    final transfer = params.transfer;
    if (transfer.amount <= 0) {
      throw ArgumentError('Transfer amount must be positive');
    }
    if (transfer.fromWalletId == transfer.toWalletId) {
      throw ArgumentError('Cannot transfer to the same wallet');
    }

    final wallets = await _repository.getWallets();
    final fromIndex =
        wallets.indexWhere((w) => w.id == transfer.fromWalletId);
    final toIndex = wallets.indexWhere((w) => w.id == transfer.toWalletId);

    if (fromIndex == -1 || toIndex == -1) {
      throw StateError('Source or destination wallet not found');
    }

    final fromWallet = wallets[fromIndex];
    if (fromWallet.balance < transfer.amount) {
      throw StateError('Insufficient balance in source wallet');
    }

    wallets[fromIndex] = fromWallet.copyWith(
      balance: fromWallet.balance - transfer.amount,
    );
    wallets[toIndex] = wallets[toIndex].copyWith(
      balance: wallets[toIndex].balance + transfer.amount,
    );

    final transfers = await _repository.getWalletTransfers();
    await _repository.saveWallets(wallets);
    await _repository.saveWalletTransfers([...transfers, transfer]);
  }
}
