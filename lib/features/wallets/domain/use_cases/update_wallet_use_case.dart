import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class UpdateWalletUseCase {
  const UpdateWalletUseCase(this._repository);

  final WalletRepository _repository;

  Future<void> call(WalletEntity wallet) async {
    final wallets = await _repository.getWallets();
    final updated = wallets.map((w) => w.id == wallet.id ? wallet : w).toList();
    await _repository.saveWallets(updated);
  }
}
