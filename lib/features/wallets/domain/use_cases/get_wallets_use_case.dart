import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/repositories/wallet_repository.dart';

class GetWalletsUseCase {
  const GetWalletsUseCase(this._repository);

  final WalletRepository _repository;

  Future<List<WalletEntity>> call() => _repository.getWallets();
}
