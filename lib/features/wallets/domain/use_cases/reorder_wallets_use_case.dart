import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class ReorderWalletsUseCase {
  const ReorderWalletsUseCase(this._repository);

  final WalletRepository _repository;

  Future<void> call(List<WalletEntity> reorderedWallets) async {
    await _repository.saveWallets(reorderedWallets);
  }
}
