import 'package:mezanya/features/wallets/domain/entities/wallet_entity.dart';
import 'package:mezanya/features/wallets/domain/entities/wallet_transfer_entity.dart';

abstract class WalletLocalDataSource {
  Future<List<WalletEntity>> getWallets();

  Future<void> saveWallets(List<WalletEntity> wallets);

  Future<List<WalletTransferEntity>> getWalletTransfers();

  Future<void> saveWalletTransfers(List<WalletTransferEntity> transfers);
}
