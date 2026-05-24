import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class DeleteWalletUseCase {
  const DeleteWalletUseCase(this._repository);

  final WalletRepository _repository;

  Future<void> call(String walletId) async {
    final wallets = await _repository.getWallets();
    final updated = wallets.where((w) => w.id != walletId).toList();
    await _repository.saveWallets(updated);
  }
}
