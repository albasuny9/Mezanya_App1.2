import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class AddWalletUseCase {
  const AddWalletUseCase(this._repository);

  final WalletRepository _repository;

  Future<void> call(WalletEntity wallet) async {
    final wallets = await _repository.getWallets();
    await _repository.saveWallets([...wallets, wallet]);
  }
}
